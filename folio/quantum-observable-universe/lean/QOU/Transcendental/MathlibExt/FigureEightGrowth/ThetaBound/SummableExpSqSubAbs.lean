import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaBound.QPochInfTriple

/-!
# A bound for three infinite products by Poisson summation: `summable_exp_sq_sub_abs`

A step of `ThetaBound`.

Archimedean step: T3 summable_exp_sq_sub_abs
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm tri)
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem summable_exp_sq_sub_abs {κ : ℝ} (hκ : 0 < κ) :
    Summable fun n : ℤ => Real.exp (-κ * ((n : ℝ) ^ 2 - |(n : ℝ)|)) := by
  have h1 : Summable fun n : ℕ => Real.exp (κ + -κ * n) := by
    simp_rw [Real.exp_add]
    refine Summable.mul_left _ ?_
    have := Real.summable_exp_nat_mul_iff.2 (neg_lt_zero.2 hκ)
    refine this.congr fun n => ?_
    rw [mul_comm]
  have hb : ∀ n : ℕ, -κ * ((n : ℝ) ^ 2 - n) ≤ κ + -κ * n := fun n => by
    nlinarith [mul_nonneg hκ.le (sq_nonneg ((n : ℝ) - 1))]
  refine Summable.of_nat_of_neg ?_ ?_
  · refine Summable.of_nonneg_of_le (fun _ => (Real.exp_pos _).le) (fun n => ?_) h1
    rw [Int.cast_natCast, Nat.abs_cast]
    exact Real.exp_le_exp.2 (hb n)
  · refine Summable.of_nonneg_of_le (fun _ => (Real.exp_pos _).le) (fun n => ?_) h1
    rw [Int.cast_neg, Int.cast_natCast, neg_sq, abs_neg, Nat.abs_cast]
    exact Real.exp_le_exp.2 (hb n)

end MathlibExt.FigureEightGrowth
