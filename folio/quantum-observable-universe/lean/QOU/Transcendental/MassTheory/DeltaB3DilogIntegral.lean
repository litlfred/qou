import QOU.Transcendental.MassTheory.DeltaB3DilogIntegral.LiTwoDivEqTsum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

The earlier steps of this file are a chain of modules under `DeltaB3DilogIntegral/`, one
archimedean step each (issue #12834).

Archimedean step: T3 deltaB3_eq_integral_LiTwo
-/
/-!
# The Form C defect is a scale-invariant integral of the dilogarithm (bean `qou-aemx`)

Form C reads its two-loop term from the weight-3 defect
`Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²)`, written in the corpus as one series
(`AlphaEmFormCConditionalContent.deltaB3`). This file proves, termwise and then for the
whole series, that

  `Δ_{B₃}(q) = ∫_{q⁻²}^{1} Li₂(t) dt/t`     (`deltaB3_eq_integral_LiTwo`, `1 ≤ q`),

with `Li₂` the corpus dilogarithm `QPochhammer.LiTwo`. So the defect is the
scale-invariant (`dt/t`) integral of the weight-2 dilogarithm over the window
`[q⁻², 1]`, and it is `0` at `q = 1` because the window is empty.

What this does **not** do: derive that the two-loop coefficient of `1/α` *is* this
integral, or fix its normalisation `H/(8π)` or the arm. Those remain the open content of
`FormCPinned` (`qou-aemx`). The identity is a fact about the series; it says which
corpus object (`LiTwo`, against the measure `dt/t`) the defect is built from.

-- Ref: [leitner2026] prop:em-coupling-fixed-point (Form C reading)
-- Ref: [lewin1981] L. Lewin, Polylogarithms and associated functions (1981), eq. (6.2)
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace DeltaB3DilogIntegral

open _root_.QPochhammer (LiTwo)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open MeasureTheory intervalIntegral

/-- **The defect as an integral of the dilogarithm.** For `1 ≤ q`,
`Δ_{B₃}(q) = ∫_{q⁻²}^{1} Li₂(t)/t dt`. -/
theorem deltaB3_eq_integral_LiTwo {q : ℝ} (hq : 1 ≤ q) :
    deltaB3 q = ∫ t in (q ^ 2)⁻¹..1, LiTwo t / t := by
  set x : ℝ := (q ^ 2)⁻¹ with hx
  have hx0 : 0 < x := by positivity
  have hx1 : x ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ hq)
  -- dominated convergence for the series of integrals on `[x, 1]`
  have hsum : HasSum (fun k : ℕ => ∫ t in x..1, t ^ k / ((k : ℝ) + 1) ^ 2)
      (∫ t in x..1, ∑' k : ℕ, t ^ k / ((k : ℝ) + 1) ^ 2) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence
      (fun k _ => 1 / ((k : ℝ) + 1) ^ 2) (fun k => ?_) (fun k => ?_) ?_ ?_ ?_
    · exact (Continuous.aestronglyMeasurable (by fun_prop))
    · refine Filter.Eventually.of_forall (fun t ht => ?_)
      rw [Set.uIoc_of_le hx1] at ht
      have ht0 : 0 ≤ t := le_trans hx0.le ht.1.le
      rw [Real.norm_eq_abs, abs_div, abs_of_nonneg (pow_nonneg ht0 k),
        abs_of_nonneg (by positivity)]
      exact div_le_div_of_nonneg_right (pow_le_one₀ ht0 ht.2) (by positivity)
    · refine Filter.Eventually.of_forall (fun t _ => ?_)
      have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
      simpa [Nat.cast_add, Nat.cast_one] using this
    · exact intervalIntegrable_const
    · refine Filter.Eventually.of_forall (fun t ht => ?_)
      rw [Set.uIoc_of_le hx1] at ht
      have ht0 : 0 ≤ t := le_trans hx0.le ht.1.le
      have hs : Summable (fun k : ℕ => t ^ k / ((k : ℝ) + 1) ^ 2) := by
        refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_)
          ((summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2)))
        simp only [Nat.cast_add, Nat.cast_one]
        exact div_le_div_of_nonneg_right (pow_le_one₀ ht0 ht.2) (by positivity)
      exact hs.hasSum
  have hint : (∫ t in x..1, LiTwo t / t) =
      ∫ t in x..1, ∑' k : ℕ, t ^ k / ((k : ℝ) + 1) ^ 2 := by
    refine intervalIntegral.integral_congr (fun t ht => ?_)
    rw [Set.uIcc_of_le hx1] at ht
    exact LiTwo_div_eq_tsum (ne_of_gt (lt_of_lt_of_le hx0 ht.1))
  rw [hint, ← hsum.tsum_eq]
  unfold deltaB3
  congr 1
  funext k
  rw [← hx]
  exact term_eq_integral x k

end DeltaB3DilogIntegral
end QOU.Archimedean
