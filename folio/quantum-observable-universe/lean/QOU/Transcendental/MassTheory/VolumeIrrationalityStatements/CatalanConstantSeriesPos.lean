import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.CatalanSummable
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `catalanConstant_pos`: Catalan's constant is positive

`QOU.Transcendental.Volumes.catalanConstant = ∑' n, (-1)^n / (2n+1)^2` is the one definition of
Catalan's constant `G`; every other copy in the tree is a definitional alias of it or is proved
equal to it (`QOU.Transcendental.MassTheory.CatalanConstantFold`). Modules outside
`QOU/Transcendental/` that alias it (e.g. `QOU.Interactions.catalan_G`) take its positivity
from here, so no analytic argument sits outside the boundary.

Proof: the terms `f n = 1/(2n+1)^2` decrease to `0`, so every even partial sum of the
alternating series is a lower bound for its sum (`Antitone.alternating_series_le_tendsto`);
the second one is `1 - 1/9 = 8/9 > 0`.

Archimedean step: T3 catalanConstant_pos
-/

namespace QOU.Transcendental.Volumes

open Real

/-- Catalan's constant is positive: `G ≥ 1 - 1/9 > 0`. -/
theorem catalanConstant_pos : 0 < catalanConstant := by
  set f : ℕ → ℝ := fun k => ((2 * (k : ℝ) + 1) ^ 2)⁻¹ with hf_def
  have hfs : Summable f := by
    refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) summable_inv_succ_sq
    have hk : (0 : ℝ) ≤ (k : ℝ) := k.cast_nonneg
    simp only [hf_def]
    rw [one_div]
    gcongr
    nlinarith
  have hfl := hfs.tendsto_alternating_series_tsum
  have hG : (∑' k : ℕ, (-1 : ℝ) ^ k * f k) = catalanConstant := by
    unfold catalanConstant
    exact tsum_congr (fun k => by simp only [hf_def, div_eq_mul_inv])
  rw [hG] at hfl
  have hf_anti : Antitone f := by
    intro a b hab
    have hab' : (a : ℝ) ≤ (b : ℝ) := Nat.cast_le.mpr hab
    simp only [hf_def]
    gcongr
  have hlow := hf_anti.alternating_series_le_tendsto hfl 1
  have hnum : (0 : ℝ) < ∑ i ∈ Finset.range (2 * 1), (-1 : ℝ) ^ i * f i := by
    norm_num [hf_def, Finset.sum_range_succ]
  exact lt_of_lt_of_le hnum hlow

end QOU.Transcendental.Volumes
