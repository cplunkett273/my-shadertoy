#sunset
const float horizon=0.28;
const vec3 lowColor=vec3(1.0,0.57,0.32);
const vec3 middle = vec3(0.71,0.36,0.47);
const vec3 high=vec3(0.16,0.17,0.33);

vec3 shadesky(vec2 uv){
float h=(uv.y-horizon)/(1.0-horizon);
h=clamp(h,0.0,1.0);
float wlow=smoothstep(0.0,0.38,h);
vec3 c=mix(lowColor,middle,wlow);
float wHigh=smoothstep(0.18,1.0,h);
c=mix(c,high,wHigh);

vec2 sunCenter =vec2(1.2,0.35);
float sunRadius=0.045;
float sunDist=distance(uv,sunCenter);
float sun=smoothstep(sunRadius,sunRadius-0.001,sunDist);
c=mix(c,vec3(1.0,0.9,0.6),sun);

float mountainFar =0.20+0.04*sin(uv.x*4.0+0.6)+0.02*sin(uv.x*10.0);
float hillFar=1.0-smoothstep(mountainFar-0.008,mountainFar,uv.y);
c=mix(c,vec3(0.18,0.19,0.24),hillFar);

float mountain=0.21+0.06*sin(uv.x*6.0)+0.03*sin(uv.x*13.0);
float hill=smoothstep(mountain,mountain-0.01,uv.y);
c=mix(c,vec3(0.05,0.05,0.08),hill);

return c;

}

void mainImage(out vec4 fragColor,in vec2 fragCoord){
vec2 uv=fragCoord/iResolution.y;
vec3 color=shadesky(uv);
fragColor=vec4(color,1.0);
}
