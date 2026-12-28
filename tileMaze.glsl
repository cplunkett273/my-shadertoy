#tileMaze
const vec3 paper=vec3(0.86,0.84,0.77);
const vec3 ink=vec3(0.075,0.24,0.27);
const vec3 brass=vec3(0.72,0.53,0.29);


vec3 tileMaze(vec2 p){
    float density =6.0;
    vec2 q=p*density+0.5 ;
    vec2 cell=floor(q);
    vec2 f=fract(q);
    if (mod(cell.x+2.0*cell.y,3.0)>1.5)
    f.x=1.0-f.x;
    float d=min(abs(length(f)-0.5),abs(length(f-1.0)-0.5));
    float edge0=0.046;
    float edge1=0.062;
    float line=1.0-smoothstep(edge0,edge1,d);
    float trim=1.0-smoothstep(0.0025,0.0085,abs(d-0.076));
    vec3 c=mix(paper,ink,line);
    c=mix(c,brass,trim*0.75);
    return c;
    }

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord/iResolution.xy;
    uv-=0.5;
    uv.x*=iResolution.x/iResolution.y;
    uv+=0.5;
    vec3 col = tileMaze(uv);
    fragColor = vec4(col,1.0);
}
