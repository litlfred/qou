/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneHalfBound0

/-!
# Half-decay bound for the derivative of the 4₁ model times the Gaussian

With `a = √3ε`, `B_j = gaussPowBound (a/2) j` and `p = ∑_{i<7} c_i X^i`,

  `|(p e^{−a x²})′| ≤ M₁ e^{−a x²/2}`,  `M₁ = ∑ |c_i| (i B_{i−1} + 2a B_{i+1})`,

since `(x^i e^{−a x²})′ = (i x^{i−1} − 2a x^{i+1}) e^{−a x²}`. No coefficient extraction of
`gaussD p` is needed.

Archimedean step: T3 abs_gaussPoly_fourOneModel_D1_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- `M₁` for the 4₁ model. -/
noncomputable def fourOneM1 (ε : ℝ) : ℝ :=
  ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i|
    * ((i : ℝ) * gaussPowBound (Real.sqrt 3 * ε / 2) (i - 1)
      + 2 * (Real.sqrt 3 * ε) * gaussPowBound (Real.sqrt 3 * ε / 2) (i + 1))

theorem abs_gaussPoly_fourOneModel_D1_le {ε : ℝ} (hε : 0 < ε) (x : ℝ) :
    |gaussPoly (Real.sqrt 3 * ε) (gaussDIter (Real.sqrt 3 * ε) (fourOneModelPoly ε) 1) x|
      ≤ fourOneM1 ε * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by
  have ha : 0 < Real.sqrt 3 * ε := by positivity
  have hb : 0 < Real.sqrt 3 * ε / 2 := by positivity
  have hsplit : Real.exp (-(Real.sqrt 3 * ε) * x ^ 2)
      = Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2) * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by
    rw [← Real.exp_add]; ring_nf
  have heval : (gaussDIter (Real.sqrt 3 * ε) (fourOneModelPoly ε) 1).eval x
      = ∑ i ∈ Finset.range 7, fourOneModelCoeff ε i
          * ((i : ℝ) * x ^ (i - 1) - 2 * (Real.sqrt 3 * ε) * x ^ (i + 1)) := by
    simp only [gaussDIter, gaussD, fourOneModelPoly, derivative_sum, derivative_C_mul_X_pow,
      eval_sub, eval_finset_sum, eval_mul, eval_C, eval_pow, eval_X, Finset.mul_sum,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  unfold gaussPoly fourOneM1
  rw [heval, Finset.sum_mul, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  have e1 := abs_pow_mul_exp_le hb (i - 1) x
  have e2 := abs_pow_mul_exp_le hb (i + 1) x
  have hE := Real.exp_pos (-(Real.sqrt 3 * ε) * x ^ 2 / 2)
  have hE' := Real.exp_pos (-(Real.sqrt 3 * ε / 2) * x ^ 2)
  rw [hsplit, abs_mul, abs_mul, abs_of_pos (mul_pos hE' hE)]
  have hin : |(i : ℝ) * x ^ (i - 1) - 2 * (Real.sqrt 3 * ε) * x ^ (i + 1)|
      ≤ (i : ℝ) * |x| ^ (i - 1) + 2 * (Real.sqrt 3 * ε) * |x| ^ (i + 1) := by
    refine (abs_sub _ _).trans (le_of_eq ?_)
    rw [abs_mul, abs_mul, abs_mul, abs_pow, abs_pow, Nat.abs_cast, abs_of_pos ha,
      abs_of_pos (by norm_num : (0:ℝ) < 2)]
  have hc := abs_nonneg (fourOneModelCoeff ε i)
  calc |fourOneModelCoeff ε i| * |(i : ℝ) * x ^ (i - 1) - 2 * (Real.sqrt 3 * ε) * x ^ (i + 1)|
        * (Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2) * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2))
      ≤ |fourOneModelCoeff ε i| * ((i : ℝ) * |x| ^ (i - 1) + 2 * (Real.sqrt 3 * ε) * |x| ^ (i + 1))
        * (Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2) * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2)) := by
        gcongr
    _ = |fourOneModelCoeff ε i| * ((i : ℝ) * (|x| ^ (i - 1) * Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2))
          + 2 * (Real.sqrt 3 * ε) * (|x| ^ (i + 1) * Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2)))
        * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by ring
    _ ≤ _ := by gcongr

end QOU.Knot.FigureEightVolume
