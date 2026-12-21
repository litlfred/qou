import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf
import QOU.Transcendental.MathlibExt.DilogPartARiemannSum
import QOU.Transcendental.MathlibExt.DilogPartARiemannSum.TendstoPowMulNhdsZero
import Mathlib.Analysis.Convex.Slope
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-!
# `DilogPartAConvergence`, step 1 of 14: `integral_zero_one_eq_LiTwo`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 integral_zero_one_eq_LiTwo
-/

namespace DilogPartAConvergence
open _root_.DilogReflection

open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **B3.1 — the target integral.**  `∫₀¹ −log(1 - x u)/u du = Li₂(x)` for
    `0 < x < 1`, via the change of variables `t = x u` in `LiTwo_eq_integral`. -/
theorem integral_zero_one_eq_LiTwo {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    (∫ u in (0 : ℝ)..1, -Real.log (1 - x * u) / u) = LiTwo x := by
  have key : x • ∫ u in (0 : ℝ)..1, -Real.log (1 - x * u) / (x * u)
      = ∫ t in (0 : ℝ)..x, -Real.log (1 - t) / t := by
    have h := smul_integral_comp_mul_left
      (f := fun t => -Real.log (1 - t) / t) (a := (0 : ℝ)) (b := 1) x
    simpa using h
  rw [LiTwo_eq_integral hx0 hx1, ← key, ← intervalIntegral.integral_smul]
  refine intervalIntegral.integral_congr (fun u _ => ?_)
  simp only [smul_eq_mul]
  rw [← mul_div_assoc, mul_div_mul_left _ _ (ne_of_gt hx0)]

end DilogPartAConvergence
