import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.HasDerivAtReLi
import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ContinuousOnReLi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The inverse of the q-factorial for real q

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 poch_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory

open MathlibExt.FigureEightGrowth in
/-- **The inverse of `(1 − ρ)⋯(1 − ρᵐ)` for `ρ = e^{−ε}`** is at most `exp((Li₂(1) − Li₂(e^{−εm}))/ε)`: compare a sum with an
integral. -/
theorem poch_le {ε : ℝ} (hε : 0 < ε) (m : ℕ) : (∏ i ∈ Finset.range m, (1 - Real.exp (-ε) ^ (i + 1)))⁻¹ ≤
    Real.exp ((reLi 0 - reLi (-(ε * m))) / ε) := by
  induction m with
  | zero => simp
  | succ n ih =>
    have n0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have k : Real.exp (-ε) ^ (n + 1) = Real.exp (-(ε * (n + 1))) := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    have le : -(ε * ((n : ℝ) + 1)) ≤ -(ε * n) := by nlinarith
    have p : 0 < 1 - Real.exp (-(ε * ((n : ℝ) + 1))) := by rw [sub_pos, Real.exp_lt_one_iff]; nlinarith
    have h := (convex_Icc (-(ε * ((n : ℝ) + 1))) (-(ε * n))).mul_sub_le_image_sub_of_le_deriv (f := reLi)
      (C := -Real.log (1 - Real.exp (-(ε * ((n : ℝ) + 1)))))
      (continuousOn_reLi.mono fun x hx => hx.2.trans (by nlinarith)) (fun x hx => by
        rw [interior_Icc] at hx
        exact (hasDerivAt_reLi (hx.2.trans_le (by nlinarith))).differentiableAt.differentiableWithinAt) (fun x hx => by
        rw [interior_Icc] at hx
        have x0 : x < 0 := hx.2.trans_le (by nlinarith)
        rw [(hasDerivAt_reLi x0).deriv]
        refine neg_le_neg (Real.log_le_log (sub_pos.2 (Real.exp_lt_one_iff.2 x0)) ?_)
        have := Real.exp_le_exp.2 hx.1.le
        linarith) _ (left_mem_Icc.2 le) _ (right_mem_Icc.2 le) le
    rw [Finset.prod_range_succ, mul_inv, k]
    have e : (1 - Real.exp (-(ε * ((n : ℝ) + 1))))⁻¹ = Real.exp (-Real.log (1 - Real.exp (-(ε * ((n : ℝ) + 1))))) := by
      rw [Real.exp_neg (Real.log _), Real.exp_log p]
    rw [e]
    refine (mul_le_mul ih le_rfl (Real.exp_pos _).le (Real.exp_pos _).le).trans ?_
    rw [← Real.exp_add]
    refine Real.exp_le_exp.2 ?_
    rw [← le_sub_iff_add_le', ← sub_div, le_div_iff₀ hε]
    push_cast
    linarith

end QOU.QCalculus.FiveTwoResurgence
