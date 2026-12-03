// One level of 1 -> 3 facet subdivision at a weighted centre (drawing only).
// The weights come exact from the CPU (q-barycentric shares evaluated to f32 for
// drawing; see qou-mesh). Each invocation handles one parent triangle and writes
// three children. CPU twin: qou_shaders::cpu::subdivide_expand.

struct Tri { a: vec4<f32>, b: vec4<f32>, c: vec4<f32>, };

@group(0) @binding(0) var<storage, read> parents: array<Tri>;
@group(0) @binding(1) var<storage, read_write> children: array<Tri>;
@group(0) @binding(2) var<uniform> weights: vec4<f32>; // (wa, wb, wc, unused), sum 1

@compute @workgroup_size(64)
fn cs_expand(@builtin(global_invocation_id) id: vec3<u32>) {
  let i = id.x;
  if (i >= arrayLength(&parents)) { return; }
  let t = parents[i];
  let m = weights.x * t.a + weights.y * t.b + weights.z * t.c;
  children[3u * i + 0u] = Tri(t.a, t.b, m);
  children[3u * i + 1u] = Tri(t.b, t.c, m);
  children[3u * i + 2u] = Tri(t.c, t.a, m);
}
