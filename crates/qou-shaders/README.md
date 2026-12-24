# qou-shaders

WGSL written once, read by WebGPU in the browser and by `wgpu` natively (design
note §3.3, §3.6, §10, PR #11101; issue #11112). Bean: `qou-89ez`, epic `qou-2swo`.

| Shader | Kind | Entry | CPU reference |
|---|---|---|---|
| `wgsl/status_style.wgsl` | render (fragment) | `fs_status` | — (drawing only) |
| `wgsl/subdivide_expand.wgsl` | compute | `cs_expand` | `cpu::subdivide_expand` |
| `wgsl/sweep_mod_p.wgsl` | compute | `cs_sweep_step` | `cpu::mul_mod_u32`, `cpu::sweep_step_mod_p` |

Rules carried into the shaders:

- WebGPU has **no f64**. The exact GPU route is `u32` arithmetic modulo a prime
  below 2^31; WGSL has no 64-bit integers either, so `mul_mod` is a
  double-and-add loop on `u32`. Its CPU twin here runs the same loop and is
  tested against `u64` arithmetic.
- GPU results are **candidates** for exact values (checked by `qou-modular` +
  the exact CPU path) or **drawing only** (geometry, mesh dynamics).
- Status is drawn by **pattern**, not colour alone: solid = Proved, dashed =
  Conditional, dotted = DrawnOnly. Status codes match `qou_scene::status_code`.

This crate has no GPU dependency. Its tests validate every shader with `naga`.
[`qou-shaders-native`](../qou-shaders-native/README.md) runs the compute shaders
through `wgpu`, on a software GPU if there is no other, and checks each against
its CPU reference.
