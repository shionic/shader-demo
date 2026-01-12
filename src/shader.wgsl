// This struct defines the output of our vertex shader
// and the input of our fragment shader.
struct VertexOutput {
    @builtin(position) clip_position: vec4<f32>,
    @location(0) tex_coords: vec2<f32>,
};

// Vertex Shader
// This function runs for every vertex.
// It takes the vertex's position and texture coordinates as input,
// transforms the position into clip space, and passes the texture
// coordinates to the fragment shader.
@vertex
fn vs_main(
    @location(0) position: vec3<f32>,
    @location(1) tex_coords: vec2<f32>,
) -> VertexOutput {
    var out: VertexOutput;
    out.clip_position = vec4<f32>(position, 1.0);
    out.tex_coords = tex_coords;
    return out;
}

// These are the resources bound to our shader.
// The texture and sampler are in a bind group at index 0.
@group(0) @binding(0)
var t_diffuse: texture_2d<f32>;
@group(0) @binding(1)
var s_diffuse: sampler;

// Fragment Shader
// This function runs for every pixel on the screen.
// It receives the interpolated texture coordinates from the vertex shader.
@fragment
fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {
    // 1. Sample the texture color at the given coordinates.
    let original_color: vec3<f32> = textureSample(t_diffuse, s_diffuse, in.tex_coords).rgb;
    
    // 2. CUSTOM SHADER LOGIC: Convert the color to grayscale.
    // This is done using the standard luminance calculation (dot product with a weighted vector).
    let gray: f32 = dot(original_color, vec3<f32>(0.299, 0.587, 0.114));
    
    // 3. Return the new color. We create a vec4 with the grayscale value for R, G, and B,
    // and an alpha of 1.0 (fully opaque).
    // return vec4<f32>(gray, gray, gray, 1.0);

    // --- EXPERIMENT! ---
    // Try uncommenting one of these lines to see different shader effects.

    // Return the original color:
    return vec4<f32>(original_color, 1.0);

    // Invert the colors:
    // return vec4<f32>(1.0 - original_color, 1.0);

    // Only show the red channel:
    // return vec4<f32>(original_color.r, 0.0, 0.0, 1.0);
}
