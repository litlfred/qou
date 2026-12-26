/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneModelWindow
import QOU.Transcendental.MathlibExt.GaussPoly.AbsPowMulExpLe

/-!
# Half-decay bound for the 4₁ model, term by term

With `a = √3ε`, `B_i = gaussPowBound (a/2) i` and the model `p = ∑_{i<7} c_i X^i`:
`|p(x) e^{−a x²}| ≤ M₀ e^{−a x²/2}` with `M₀ = ∑ |c_i| B_i`, since `|x|^i e^{−(a/2)x²} ≤ B_i`.
The derivative's bound `M₁` is in `FourOneHalfBound1`.

Archimedean step: T3 abs_gaussPoly_fourOneModel_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- `M₀` for the 4₁ model. -/
noncomputable def fourOneM0 (ε : ℝ) : ℝ :=
  ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i| * gaussPowBound (Real.sqrt 3 * ε / 2) i

theorem abs_gaussPoly_fourOneModel_le {ε : ℝ} (hε : 0 < ε) (x : ℝ) :
    |gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) x|
      ≤ fourOneM0 ε * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by
  have hb : 0 < Real.sqrt 3 * ε / 2 := by positivity
  have hsplit : Real.exp (-(Real.sqrt 3 * ε) * x ^ 2)
      = Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2) * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by
    rw [← Real.exp_add]; ring_nf
  unfold gaussPoly fourOneModelPoly fourOneM0
  rw [eval_finset_sum, Finset.sum_mul, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  simp only [eval_mul, eval_C, eval_pow, eval_X]
  rw [hsplit, abs_mul, abs_mul, abs_mul, abs_pow, abs_of_pos (Real.exp_pos _),
    abs_of_pos (Real.exp_pos _)]
  have := abs_pow_mul_exp_le hb i x
  calc |fourOneModelCoeff ε i| * |x| ^ i * (Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2)
        * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2))
      = |fourOneModelCoeff ε i| * (|x| ^ i * Real.exp (-(Real.sqrt 3 * ε / 2) * x ^ 2))
        * Real.exp (-(Real.sqrt 3 * ε) * x ^ 2 / 2) := by ring
    _ ≤ _ := by gcongr

end QOU.Knot.FigureEightVolume
