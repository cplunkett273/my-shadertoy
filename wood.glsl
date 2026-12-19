const float TAU=6.2831853;

float random(vec2 st) {
    return fract(sin(dot(st, vec2(12.9898,78.233))) * 43758.5453123);
}


float valueNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f); 

    float a = random(i);
    float b = random(i + vec2(1.0, 0.0));
    float c = random(i + vec2(0.0, 1.0));
    float d = random(i + vec2(1.0, 1.0));

    float ab = mix(a, b, f.x);
    float cd = mix(c, d, f.x);
    return mix(ab, cd, f.y);
}

vec3 woodGrain(vec2 p,float t){
    float density=7.0;
    vec2 noiseCoord=p*vec2(2.6,0.58)+vec2(4.2,t*0.05);
    float n=valueNoise(noiseCoord);
    float warp=1.31;
    float shift=(n-0.5)*warp;
    float warpedX=p.x+shift;
    float rings=0.5+0.5*sin(warpedX*density*TAU);
    vec3 darkWood=vec3(0.21,0.108,0.056);
    vec3 lightWood=vec3(0.62,0.405,0.215);
    vec3 col=mix(darkWood,lightWood,0.30+0.48*n+0.22*rings);
    float groove=pow(max(1.0-rings,0.0),8.0);
    col*=1.0-groove*0.12;
    float fiber=valueNoise(vec2(warpedX*82.0,p.y*3.0));
    col+=vec3(0.13,0.085,0.044)*(fiber-0.5);
    return col;
    }



void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = fragCoord/iResolution.xy;
    uv-=0.5;
    uv.x*=iResolution.x/iResolution.y;
    uv+=0.5;
    // Time varying pixel color
    vec3 col =woodGrain(uv,iTime);
    // Output to screen
    fragColor = vec4(col,1.0);
}
