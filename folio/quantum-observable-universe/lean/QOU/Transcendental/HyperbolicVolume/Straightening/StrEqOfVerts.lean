import QOU.Transcendental.HyperbolicVolume.Straightening.VertsStr

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_eq_of_verts`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_eq_of_verts`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- **(1) `str σ` depends only on the vertices of `σ`.** -/
theorem str_eq_of_verts {σ τ : C(Bary ι, H3)} (h : verts σ = verts τ) : str σ = str τ := by
  ext1 f; simp only [str, ContinuousMap.coe_mk, h]

end Straight
end QOU.HyperbolicVolume
