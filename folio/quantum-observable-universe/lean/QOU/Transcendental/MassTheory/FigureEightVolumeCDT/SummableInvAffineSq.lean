import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements

/-!
# `FigureEightVolumeCDT`, step 1 of 5: `summable_inv_affine_sq`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_inv_affine_sq
-/

namespace QOU.Transcendental.Volumes
open Real

/-! ## Summability of `1/(a m + b)²` -/

/-- `1/(a m + b)²` is summable for naturals `a, b ≥ 1`. -/
lemma summable_inv_affine_sq (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    Summable (fun m : ℕ => 1 / (((a : ℝ) * m + b) ^ 2)) := by
  refine Summable.of_nonneg_of_le (fun m => by positivity) (fun m => ?_)
    summable_inv_succ_sq
  have ha' : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hb' : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hle : (m : ℝ) + 1 ≤ a * m + b := by nlinarith
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  apply one_div_le_one_div_of_le (by positivity)
  exact pow_le_pow_left₀ hpos.le hle 2
end QOU.Transcendental.Volumes
