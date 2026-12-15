#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color - Get original pixel color
    vec4 color = texture(image, model_uv);

    // Round each color component to one of five levels (to creat)
    float red = round(color.r * 4.0) / 4.0; // use rounding to reduce smooth shading in colors & create distinct color changes
    float green = round(color.g * 4.0) / 4.0;
    float blue = round(color.b * 4.0) / 4.0;

    // Set final pixel color
    FragColor = vec4(red, green, blue, color.a);
}
