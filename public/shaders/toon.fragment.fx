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
    float red = round(texture(image, model_uv).r * 4.0)/4.0;
    float green = round(texture(image, model_uv).g * 4.0)/4.0;
    float blue = round(texture(image, model_uv).b * 4.0)/4.0;
    FragColor = vec4(vec3(red, green, blue), 1.0);
}
