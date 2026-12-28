#pond
vec2 pond(vec2 p){
    vec2 delta=p+vec2(0.5);
    float radius=length(delta);
    vec2 direction=delta/max(radius,0.02);
    float u_shift=0.022;
    float clock=iTime*1.5;
    float phase=radius*7.0-clock; 
    float wave=sin(phase);
    vec2 coord=p+direction*u_shift*wave;
    return coord;
    }

void mainImage(out vec4 fragColor,in vec2 fragCoord){
    vec2 uv=fragCoord/iResolution.xy;
    vec2 coord=pond(uv);
    
    vec4 tex=texture(iChannel1,coord);
    vec3 col=vec3(0.2,tex.r,tex.r);
    fragColor=vec4(col,1.0);
    }
