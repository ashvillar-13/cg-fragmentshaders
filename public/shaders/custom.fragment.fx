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

    // Calculate distance from the center
    float radius = distance(model_uv, vec2(0.5, 0.5));

    // Calculate brightness - Gradually darken the edges and corners (smoothstep())
    float vignette = 1.0 - smoothstep(0.1, 0.55, radius);

    // Set final pixel color
    FragColor = vec4(color.r * vignette, color.g * vignette, color.b * vignette, color.a);
}
