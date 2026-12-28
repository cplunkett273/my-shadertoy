#circle
vec3 shadeRing(vec2 uv,vec2 resolution){
    vec3 bg = vec3(0.015,0.020,0.045);
    vec2 p =uv - vec2(0.5);
    p.x*=resolution.x/resolution.y;
    float r =length(p);
    float radius =0.280;
    float halfWidth =0.018;
    float sd =abs(r-radius)-halfWidth;
    float softness = 0.020;
    float mask =1.0-smoothstep(0.000,softness,sd);
    vec3 ringColor =mix(vec3(0.18,0.65,0.78),vec3(0.58,0.28,0.78),uv.x);  
    float glowRange=0.080;
    float glowStrength =0.250;
    float glow=1.0-smoothstep(0.0,glowRange,sd);
    vec3 color =mix(bg ,ringColor,mask);
    color += vec3(0.3,0.4,0.6) * glow * 0.15;
    return color;
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    vec3 col =shadeRing(uv,iResolution.xy);
    fragColor = vec4(col,1.0);
}
