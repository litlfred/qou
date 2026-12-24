// One level of 1 -> 3 facet subdivision at a weighted centre (drawing only).
// Coordinates and weights are fixed point: one is 2^16, and the weights sum to 2^16
// (q-barycentric shares from qou-mesh, rounded to the grid). Each invocation handles one parent triangle and writes
// three children. CPU twin: qou_shaders::cpu::subdivide_expand.

struct Tri { a: vec4<i32>, b: vec4<i32>, c: vec4<i32>, };

@group(0) @binding(0) var<storage, read> parents: array<Tri>;
@group(0) @binding(1) var<storage, read_write> children: array<Tri>;
@group(0) @binding(2) var<uniform> weights: vec4<u32>; // (wa, wb, wc, unused)

// floor((wa a + wb b + wc c) / 2^16) without 64-bit integers: the high and the low
// halves are summed apart, and neither sum overflows.
fn mix3(a: vec4<i32>, b: vec4<i32>, c: vec4<i32>) -> vec4<i32> {
  let w = weights;
  let mask = vec4<u32>(0xffffu);
  let sh = vec4<u32>(16u);
  let high = (a >> sh) * i32(w.x) + (b >> sh) * i32(w.y) + (c >> sh) * i32(w.z);
  let low = (bitcast<vec4<u32>>(a) & mask) * w.x + (bitcast<vec4<u32>>(b) & mask) * w.y
    + (bitcast<vec4<u32>>(c) & mask) * w.z;
  return high + bitcast<vec4<i32>>(low >> sh);
}

@compute @workgroup_size(64)
fn cs_expand(@builtin(global_invocation_id) id: vec3<u32>) {
  let i = id.x;
  if (i >= arrayLength(&parents)) { return; }
  let t = parents[i];
  let m = mix3(t.a, t.b, t.c);
  children[3u * i + 0u] = Tri(t.a, t.b, m);
  children[3u * i + 1u] = Tri(t.b, t.c, m);
  children[3u * i + 2u] = Tri(t.c, t.a, m);
}
