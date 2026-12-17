#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    float luminance = (texture(image, model_uv).r + texture(image, model_uv).g + texture(image, model_uv).b) / 3.0;
    FragColor = vec4(vec3(luminance, luminance, luminance), 1.0);
}
