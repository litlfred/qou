import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralPartial

/-!
# The simplex of dimension one

Archimedean step: T3 integral_corner_one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- An integral over the segment `corner 1`. -/
theorem integral_corner_one (g : (Fin 1 → ℝ) → ℂ) : ∫ r in corner ℝ 1, g r = ∫ t in (0 : ℝ)..1, g ![t] := by
  let e := MeasurableEquiv.funUnique (Fin 1) ℝ
  have he : MeasurePreserving e.symm := (volume_preserving_funUnique (Fin 1) ℝ).symm e
  have h := he.setIntegral_preimage_emb e.symm.measurableEmbedding g (corner ℝ 1)
  rw [← h, intervalIntegral.integral_of_le zero_le_one, ← integral_Icc_eq_integral_Ioc]
  have hs : e.symm ⁻¹' corner ℝ 1 = Icc 0 1 := by
    ext t
    have : ∀ j, e.symm t j = t := fun j => rfl
    simp [corner, this]
  rw [hs]
  refine setIntegral_congr_fun measurableSet_Icc fun t _ => ?_
  show g (e.symm t) = g ![t]
  congr 1
  funext j; fin_cases j; rfl

end QOU.HyperbolicVolume.Neumann
