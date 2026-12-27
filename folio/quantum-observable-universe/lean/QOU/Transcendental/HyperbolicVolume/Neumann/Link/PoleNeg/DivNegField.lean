import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart

/-!
# `div_neg_field`

Archimedean step: T1 div_neg_field
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology

theorem div_neg_field (V : (Fin 3 → ℝ) → Fin 3 → ℂ) (y : Fin 3 → ℝ) : div (fun q i => -V q i) y = -div V y := by
  simp only [div, fderiv_fun_neg, ContinuousLinearMap.neg_apply, Finset.sum_neg_distrib]

end QOU.HyperbolicVolume.Neumann
