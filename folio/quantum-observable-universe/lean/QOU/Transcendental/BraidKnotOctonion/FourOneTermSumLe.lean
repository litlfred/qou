/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneTermErrLe
import QOU.Transcendental.MathlibExt.GaussPoly.SumIccMonomialsShiftedGaussLe

/-!
# The term-error part of the 4₁ window, summed

With `a = √3ε` and `G(a) = √(π/(a/2))(1 + 2e^{−π²/(a/2)}/(1 − e^{−π²/(a/2)}))`,

  `∑_{k=m}^{n} e^{−a(k−c)²} · fourOneTermErr ε (k − c) E_b ≤ ∑_{j<15} κ_j(ε, E_b) · gaussPowBound (a/2) p_j · G(a)`,

where `fourOneTermMaj ε x E_b = ∑_j κ_j x^{p_j}` (`fourOneTermMaj_eq`). The constant monomial carries
`2e·E_b`.

Archimedean step: T3 sum_window_fourOneTermErr_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- Coefficients of `fourOneTermMaj` as a polynomial in `x = |d|`. -/
noncomputable def fourOneTermCf (ε Eb : ℝ) : Fin 15 → ℝ :=
  ![Real.exp 1 * (2 * Eb),
    50 / 9 * (Real.sqrt 3 ^ 3 * ε ^ 3), 50 / 9 * ((4 / 3) ^ 3 * ε ^ 6),
    50 / 9 * ((2 * Real.sqrt 3 / 3) ^ 3 * ε ^ 9), 50 / 9 * (8 * ε ^ 6),
    50 / 9 * ((Real.sqrt 3 / 6) ^ 3 * ε ^ 3),
    Real.sqrt 3 * (2 * Real.sqrt 3 / 3) * ε ^ 4, Real.sqrt 3 * 2 * ε ^ 3,
    Real.sqrt 3 * (Real.sqrt 3 / 6) * ε ^ 2, 4 / 3 * (2 * Real.sqrt 3 / 3) * ε ^ 5,
    4 / 3 * 2 * ε ^ 4, 4 / 3 * (Real.sqrt 3 / 6) * ε ^ 3,
    3 / 2 * ((2 * Real.sqrt 3 / 3) ^ 2 * ε ^ 6), 3 / 2 * (4 * ε ^ 4),
    3 / 2 * ((Real.sqrt 3 / 6) ^ 2 * ε ^ 2)]

/-- Powers of `x` in `fourOneTermMaj`. -/
def fourOneTermPw : Fin 15 → ℕ := ![0, 3, 9, 12, 6, 0, 5, 3, 1, 7, 5, 3, 8, 4, 0]

theorem sum_window_fourOneTermErr_le {ε Eb : ℝ} (hε : 0 < ε) (hEb : 0 ≤ Eb) (c : ℝ) (m n : ℕ) :
    ∑ k ∈ Finset.Icc m n, Real.exp (-(Real.sqrt 3 * ε) * ((k : ℝ) - c) ^ 2)
        * fourOneTermErr ε ((k : ℝ) - c) Eb
      ≤ ∑ j : Fin 15, fourOneTermCf ε Eb j * (gaussPowBound (Real.sqrt 3 * ε / 2) (fourOneTermPw j)
          * (Real.sqrt (π / (Real.sqrt 3 * ε / 2)) * (1 + 2 * Real.exp (-(π ^ 2 / (Real.sqrt 3 * ε / 2)))
            / (1 - Real.exp (-(π ^ 2 / (Real.sqrt 3 * ε / 2))))))) := by
  have h3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have ha : 0 < Real.sqrt 3 * ε := mul_pos h3 hε
  have hmaj : ∀ x : ℝ, fourOneTermMaj ε x Eb
      = ∑ j : Fin 15, fourOneTermCf ε Eb j * x ^ fourOneTermPw j := by
    intro x
    simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, fourOneTermCf, fourOneTermPw,
      Matrix.cons_val_zero, Matrix.cons_val_succ, fourOneTermMaj]
    ring
  have hcf : ∀ j ∈ (Finset.univ : Finset (Fin 15)), 0 ≤ fourOneTermCf ε Eb j := by
    intro j _
    fin_cases j <;> simp [fourOneTermCf] <;> positivity
  refine le_trans (Finset.sum_le_sum fun k _ => ?_)
    (sum_Icc_monomials_mul_shifted_gauss_le ha c m n Finset.univ (fourOneTermCf ε Eb)
      fourOneTermPw hcf)
  rw [mul_comm, ← hmaj]
  exact mul_le_mul_of_nonneg_right (fourOneTermErr_le_monomials hε _ Eb) (Real.exp_pos _).le

end QOU.Knot.FigureEightVolume
