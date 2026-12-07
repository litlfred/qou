// One generator step of a normal-form sweep modulo a prime p < 2^31
// (design note §10.5). The action is a CSR matrix by rows: next[i] =
// sum_j M[i, j] * cur[j] mod p. One invocation per output row, so no atomics.
// WGSL has no 64-bit integers: mul_mod is double-and-add on u32.
// CPU twin: qou_shaders::cpu::sweep_step_mod_p / mul_mod_u32.

struct Params { p: u32, rows: u32, };

@group(0) @binding(0) var<uniform> params: Params;
@group(0) @binding(1) var<storage, read> row_ptr: array<u32>;   // rows + 1
@group(0) @binding(2) var<storage, read> col_idx: array<u32>;
@group(0) @binding(3) var<storage, read> vals: array<u32>;      // residues mod p
@group(0) @binding(4) var<storage, read> cur: array<u32>;
@group(0) @binding(5) var<storage, read_write> next: array<u32>;

fn add_mod(a: u32, b: u32, p: u32) -> u32 {
  let s = a + b;            // a, b < p < 2^31, so no overflow
  return select(s, s - p, s >= p);
}

fn mul_mod(a: u32, b: u32, p: u32) -> u32 {
  var r = 0u;
  for (var k = 31i; k >= 0; k = k - 1) {
    r = add_mod(r, r, p);
    if (((b >> u32(k)) & 1u) == 1u) { r = add_mod(r, a, p); }
  }
  return r;
}

@compute @workgroup_size(64)
fn cs_sweep_step(@builtin(global_invocation_id) id: vec3<u32>) {
  let i = id.x;
  if (i >= params.rows) { return; }
  var acc = 0u;
  for (var e = row_ptr[i]; e < row_ptr[i + 1u]; e = e + 1u) {
    acc = add_mod(acc, mul_mod(vals[e], cur[col_idx[e]], params.p), params.p);
  }
  next[i] = acc;
}
