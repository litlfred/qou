import QOU.Transcendental.HyperbolicVolume.Straightening.RayPtCongr

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_coords_ptOf`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_coords_ptOf`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_coords_ptOf {α : Type*} [TopologicalSpace α] {Y : α → ℝ × ℂ × ℝ}
    (hY : Continuous Y) (hQ : ∀ a, 0 < Q (Y a)) (hc : ∀ a, 0 < (Y a).2.2) :
    Continuous fun a => ptOf (Y a) (hQ a) (hc a) := by
  rw [H3.isOpenEmbedding_coords.isInducing.continuous_iff]
  show Continuous fun a => ((Y a).2.1 / (Y a).2.2, Real.sqrt (Q (Y a)) / (Y a).2.2)
  have hc' : ∀ a, ((Y a).2.2 : ℂ) ≠ 0 := fun a => by exact_mod_cast (hc a).ne'
  have hQc : Continuous fun a => Q (Y a) := by
    simp only [Q_eq_norm]; fun_prop
  refine Continuous.prodMk ?_ ?_
  · exact (by fun_prop : Continuous fun a => (Y a).2.1).div
      (Complex.continuous_ofReal.comp (by fun_prop)) hc'
  · exact (Real.continuous_sqrt.comp hQc).div (by fun_prop) fun a => (hc a).ne'

end QOU.HyperbolicVolume
