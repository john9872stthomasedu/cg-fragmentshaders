#version 300 es
precision highp float;

// Attributes
in vec3 position;
in vec2 uv;

// Output
out vec2 model_uv;

void main() {
    // Pass UV coordinate onto the fragment shader
    model_uv = uv;

    // Don't transform - expecting a fullscreen quad in 2D screen-space 
    //gl_Position = vec4(position, 1.0);
    //gl_Position = vec4(vec3(position.x/2.0, position.y/2.0, 0), 1.0);

    position = vec3(position.x, position.y, 0);
    float theta = atan(position.y, position.x);
    float radius = pow(sqrt(pow(position.x, 2) + pow(position.y, 2)), 1.5);
    position = vec3(radius * cos(theta), radius * sin(theta), 0);
}
