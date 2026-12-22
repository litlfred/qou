import QOU.Transcendental.Nuclear.LadderUniformBound.SumBoundOfLadderGe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import QOU.Core.LadderUniformBound

/-!
# `LadderUniformBound`, step 3 of 3: `ladder_lt_of_sum_bound_exp`

Split from `QOU.Transcendental.Nuclear.LadderUniformBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ladder_lt_of_sum_bound_exp
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderUniformBound


/-- **The ladder exclusion via Mathlib's product bound** — an independent route
to `ladder_lt_of_sum_bound`, with no `S < 1` hypothesis and no sign hypothesis
on the rungs. -/
theorem ladder_lt_of_sum_bound_exp (u α F S : ℝ) {ι : Type*} (t : Finset ι)
    (f : ι → ℝ) (hu2 : u ^ 2 < 1)
    (hS : ∑ i ∈ t, |f i| ≤ S) (hF : Real.exp S < F) :
    Real.cos (α - u / 2) * (1 - u ^ 2) * (∏ i ∈ t, (1 + f i)) < F := by
  have hml := Finset.norm_prod_one_add_sub_one_le t f
  simp only [Real.norm_eq_abs] at hml
  set P := ∏ i ∈ t, (1 + f i) with hPdef
  have h1 : |P| - |(1:ℝ)| ≤ |P - 1| := abs_sub_abs_le_abs_sub P 1
  rw [abs_one] at h1
  have hPabs : |P| ≤ Real.exp (∑ x ∈ t, |f x|) := by linarith
  have hmono : Real.exp (∑ x ∈ t, |f x|) ≤ Real.exp S := Real.exp_le_exp.mpr hS
  have hc := Real.abs_cos_le_one (α - u / 2)
  have hq : |1 - u ^ 2| = 1 - u ^ 2 := abs_of_nonneg (by linarith)
  have key : |Real.cos (α - u / 2) * (1 - u ^ 2) * P| ≤ |P| := by
    rw [abs_mul, abs_mul, hq]
    have hcq : |Real.cos (α - u / 2)| * (1 - u ^ 2) ≤ 1 := by
      nlinarith [abs_nonneg (Real.cos (α - u / 2))]
    calc |Real.cos (α - u / 2)| * (1 - u ^ 2) * |P|
        ≤ 1 * |P| := mul_le_mul_of_nonneg_right hcq (abs_nonneg P)
      _ = |P| := one_mul _
  calc Real.cos (α - u / 2) * (1 - u ^ 2) * P
      ≤ |Real.cos (α - u / 2) * (1 - u ^ 2) * P| := le_abs_self _
    _ ≤ |P| := key
    _ ≤ Real.exp (∑ x ∈ t, |f x|) := hPabs
    _ ≤ Real.exp S := hmono
    _ < F := hF


end QOU.QBeta.LadderUniformBound
