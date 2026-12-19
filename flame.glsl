float hash(vec3 p) {
    return fract(sin(dot(p, vec3(12.9898,78.233,45.543)))*43758.5453);
}

float noise3(vec3 p){
    vec3 i=floor(p);
    vec3 f=fract(p);
    f=f*f*(3.0-2.0*f);
    float a=mix(hash(i),hash(i+vec3(1.0,0.0,0.0)),f.x);
    float b=mix(hash(i+vec3(0.0,1.0,0.0)),hash(i+vec3(1.0,1.0,0.0)),f.x);
    float c=mix(hash(i+vec3(0.0,0.0,1.0)),hash(i+vec3(1.0,0.0,1.0)),f.x);
    float d=mix(hash(i+vec3(0.0,1.0,1.0)),hash(i+vec3(1.0,1.0,1.0)),f.x);
    return mix(mix(a,b,f.y),mix(c,d,f.y),f.z);
    }

float field3(vec3 p,int octaves){
    float result=0.0;
    float weight=0.0;
    float a=0.5;
    for(int i=0;i<5;i++){
        if(i>=octaves)break;
        result+=a*noise3(p);
        weight+=a;
        p=p*2.07+vec3(9.1,2.7,5.3);
        a*=0.5;
        }
    return result/max(weight,0.001);
    }
    
vec3 cartoonFlame(vec2 p,float t){
    float h=clamp((p.y+0.80)/1.65,0.0,1.0);
    float distort=0.65;
    float weight=pow(smoothstep(0.14,0.95,h),1.6)*distort;
    vec2 q=p;
    vec2 f=vec2(p.x*3.0,p.y*2.4-t*1.4);
    q.x+=(field3(vec3(f,t*0.06),3)-0.5)*0.28*weight;
    q.x+=(noise3(vec3(h*2.0,t*0.35,7.0))-0.5)*0.18*weight;
    q.y+=(noise3(vec3(f*1.5+9.0,t*0.1))-0.5)*0.09*weight;
    
    float width=0.25;
    vec2 stretched=vec2(q.x/width,(q.y+0.02)/0.82);

    float shape = 1.0 - length(stretched);
    float mask = smoothstep(-0.02, 0.02, shape);
    float darkRoot=exp(-length(vec2(stretched.x*1.8,(stretched.y+0.72)*1.1))*2.6);

    // 底部透明：越靠近底部越透明，h 是高度坐标
    //float heat = smoothstep(-0.6, 0.2, p.y);
    float heat=clamp(0.30+0.60*(stretched.y*0.5+0.5)+0.25*abs(stretched.x)-darkRoot*0.66,0.0,1.0);
    vec3 low=vec3(1.0,0.025,0.24);
    vec3 mid=vec3(0.98,0.17,0.12);
    vec3 high=vec3(1.0,0.84,0.30);
    vec3 ink=mix(mix(low,mid,smoothstep(0.04,0.93,heat)),high,smoothstep(0.48,0.93,heat));
    float darken=smoothstep(0.01,0.32,heat);
    vec3 light=ink*mask*darken;
    float halo=exp(-max(-shape,0.0)*7.5)*(0.12+0.20*heat)*darken;
    return light+ink*halo*0.65;
    }

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;
    uv = uv * 2.0 - 1.0;
    uv.x *= iResolution.x / iResolution.y;

    float scale =2.0;
    uv *= scale;
    uv += vec2(0.0, 0.25);
    
    // Time varying pixel color
    vec3 col =cartoonFlame(uv,iTime);
    // Output to screen
    fragColor = vec4(col,1.0);
}
