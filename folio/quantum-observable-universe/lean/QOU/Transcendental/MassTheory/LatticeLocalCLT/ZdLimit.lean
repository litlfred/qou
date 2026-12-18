import QOU.Transcendental.MassTheory.LatticeLocalCLT.SqrtLimit
import QOU.Transcendental.MassTheory.LatticeLocalCLT.FlatKernelIdentification

/-!
# `LatticeLocalCLT`, step 10 of 11: the local CLT on `ℤᵈ`

The overview is in `LatticeLocalCLT.lean`.

The nearest-neighbour walk on `ℤᵈ` moves its `d` coordinates as independent copies of the walk
on `ℤ` (the generator is a sum of commuting one-coordinate generators), so its return kernel is
`K_{ℤᵈ}(t; 0, 0) = (e^{−2t} I₀(2t))^d = flatKernel t 0 ^ d`. That product form is taken here as
the definition of the `ℤᵈ` kernel.
Then `t^{d/2} K_{ℤᵈ}(t; 0, 0) = (√t · latticeReturn t)^d → (4π)^{−d/2}`.

Archimedean step: T3 tendsto_lattice_local_clt
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real Filter Topology
open QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- The `ℤᵈ` return kernel `(e^{−2t} I₀(2t))^d`. -/
noncomputable def latticeReturnZd (d : ℕ) (t : ℝ) : ℝ := flatKernel t 0 ^ d

/-- **Local CLT on `ℤᵈ`.** `(√t)^d · K_{ℤᵈ}(t; 0, 0) → (4π)^{−d/2}`, written as `(√(4π))⁻¹ ^ d`. -/
theorem tendsto_lattice_local_clt (d : ℕ) :
    Tendsto (fun t => √t ^ d * latticeReturnZd d t) atTop (𝓝 ((√(4 * π))⁻¹ ^ d)) := by
  have := tendsto_sqrt_mul_latticeReturn.pow d
  simpa [latticeReturnZd, mul_pow, ← latticeReturn_eq_flatKernel] using this

end LatticeLocalCLT
end QOU.Archimedean
