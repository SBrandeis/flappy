//#region vertex
struct CameraUniform {
    view_projection: mat4x4<f32>,
};

@group(1) @binding(0)
var<uniform> camera: CameraUniform;

struct VertexInput {
    @location(0) position: vec3<f32>,
    @location(1) texture_coordinates: vec2<f32>,
}

struct VertexOutput {
    // Position in clip space
    @builtin(position) clip_position: vec4<f32>,
    @location(0) texture_coordinates: vec2<f32>
};

@vertex
fn vertex_main(model: VertexInput) -> VertexOutput {
    var output: VertexOutput;
    output.texture_coordinates = model.texture_coordinates;
    output.clip_position = camera.view_projection * vec4<f32>(model.position, 1.0);
    return output;
}
//#endregion

//#region fragment
@group(0) @binding(0)
var texture: texture_2d<f32>;
@group(0) @binding(1)
var texture_sampler: sampler;

@fragment
fn fragment_main(input: VertexOutput) -> @location(0) vec4<f32> {
    return textureSample(
        texture,
        texture_sampler,
        input.texture_coordinates
    );
}
//#endregion