import QOU.Transcendental.MassTheory.LatticeLocalCLT.ZdLimit

/-!
# `LatticeLocalCLT`, step 11 of 11: `t · K_{ℤ²}(t; 0, 0) → 1/(4π)`

The overview is in `LatticeLocalCLT.lean`.

The case `d = 2` of step 6, with `(√t)² = t` and `((√(4π))⁻¹)² = 1/(4π)`: the number
`HeatKernelLeadingCoeff` asks for.

Archimedean step: T3 tendsto_lattice_local_clt_two
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real Filter Topology

/-- **Local CLT on `ℤ²`.** `t · K_{ℤ²}(t; 0, 0) → 1/(4π)`. -/
theorem tendsto_lattice_local_clt_two :
    Tendsto (fun t => t * latticeReturnZd 2 t) atTop (𝓝 (1 / (4 * π))) := by
  have h := tendsto_lattice_local_clt 2
  rw [inv_pow, sq_sqrt (by positivity), ← one_div] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 0] with t ht
  rw [sq_sqrt ht]
end LatticeLocalCLT
end QOU.Archimedean
