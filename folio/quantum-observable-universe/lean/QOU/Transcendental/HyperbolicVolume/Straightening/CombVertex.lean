import QOU.Transcendental.HyperbolicVolume.Straightening.StrApply

set_option autoImplicit false

/-!
# Straightening of singular simplices: `comb_vertex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `comb_vertex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

theorem comb_vertex (v : ι → H3) (i : ι) : comb v (vertex i) = hypVec (v i) := by
  simp only [comb, vertex]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [Pi.single_apply, hj]
  · simp

end Straight
end QOU.HyperbolicVolume
