#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Scale texture coordinates to range [-1.0, 1.0] (so center becomes (0,0))
    vec2 coord = model_uv * 2.0 - 1.0;

    // Calculate angle and radius
    float theta = atan(coord.y, coord.x);
    float radius = pow(length(coord), 1.5);

    // Calculate new fish eye texture coordinates 
    vec2 fishEye = vec2(radius * cos(theta), radius * sin(theta));

    // Scale texture coordinates back to [0.0, 1.0]
    vec2 finalCoord = 0.5 * (fishEye + 1.0);

    // Set final pixel color
    FragColor = texture(image, finalCoord);
}
