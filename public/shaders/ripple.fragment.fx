#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time; // Receives time from JavaScript

// Output
out vec4 FragColor;

void main() {
    // Scale texture coordinates to [-1.0, 1.0]
    vec2 coord = model_uv * 2.0 - 1.0;

    // Calculate radius (distance from the center)
    float radius = length(coord);

    // Calculate texture coordinate offset - given equation
    vec2 offset = coord * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0; // sin() creates the repeating wave pattern

    // Calculate final texture coordinates
    vec2 finalCoord = model_uv + offset;

    // Set final pixel color
    FragColor = texture(image, finalCoord);
}
