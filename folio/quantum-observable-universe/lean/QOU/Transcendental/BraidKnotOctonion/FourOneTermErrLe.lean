/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowOneOverN
import Mathlib.Algebra.Order.Chebyshev

/-!
# The per-term error bracket of the 4₁ window as monomials in `|d|`

With `x = |d|`, `ε > 0`, and the five monomials `t₁ = √3εx`, `t₂ = (4/3)ε²x³`,
`t₃ = (2√3/3)ε³x⁴`, `t₄ = 2ε²x²`, `t₅ = (√3/6)ε` (so `|R₁| ≤ t₁ + t₂`, `|R₂| ≤ t₃ + t₄ + t₅`):

  `fourOneTermErr ε d E_b ≤ 2e·E_b + (2/9)·25·∑ t_j³ + (t₁ + t₂)(t₃ + t₄ + t₅) + (3/2)(t₃² + t₄² + t₅²)`

(power mean `(∑_{j≤5} t_j)³ ≤ 25 ∑ t_j³`). Every monomial `c ε^p x^i` on the right has
`p − i/2 ≥ 3/2`, so after summing against `e^{−√3ε d²}` each is `O(ε^{3/2})` times the Gaussian
mass: the term-error part of the 4₁ `1/N` cut is `O(N^{−3/2})` relative.

Archimedean step: T3 fourOneTermErr_le_monomials
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- The monomial majorant of `fourOneTermErr`, in `x = |d|`. -/
noncomputable def fourOneTermMaj (ε x Eb : ℝ) : ℝ :=
  Real.exp 1 * (2 * Eb)
    + 2 / 9 * (25 * ((Real.sqrt 3 * ε * x) ^ 3 + (4 / 3 * ε ^ 2 * x ^ 3) ^ 3
        + (2 * Real.sqrt 3 / 3 * ε ^ 3 * x ^ 4) ^ 3 + (2 * ε ^ 2 * x ^ 2) ^ 3
        + (Real.sqrt 3 / 6 * ε) ^ 3))
    + (Real.sqrt 3 * ε * x + 4 / 3 * ε ^ 2 * x ^ 3)
        * (2 * Real.sqrt 3 / 3 * ε ^ 3 * x ^ 4 + 2 * ε ^ 2 * x ^ 2 + Real.sqrt 3 / 6 * ε)
    + 3 / 2 * ((2 * Real.sqrt 3 / 3 * ε ^ 3 * x ^ 4) ^ 2 + (2 * ε ^ 2 * x ^ 2) ^ 2
        + (Real.sqrt 3 / 6 * ε) ^ 2)

theorem fourOneTermErr_le_monomials {ε : ℝ} (hε : 0 < ε) (d Eb : ℝ) :
    fourOneTermErr ε d Eb ≤ fourOneTermMaj ε |d| Eb := by
  have h3 : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  set x := |d| with hx
  have hx0 : 0 ≤ x := abs_nonneg d
  set t₁ := Real.sqrt 3 * ε * x
  set t₂ := 4 / 3 * ε ^ 2 * x ^ 3
  set t₃ := 2 * Real.sqrt 3 / 3 * ε ^ 3 * x ^ 4
  set t₄ := 2 * ε ^ 2 * x ^ 2
  set t₅ := Real.sqrt 3 / 6 * ε
  have p₁ : 0 ≤ t₁ := by positivity
  have p₂ : 0 ≤ t₂ := by positivity
  have p₃ : 0 ≤ t₃ := by positivity
  have p₄ : 0 ≤ t₄ := by positivity
  have p₅ : 0 ≤ t₅ := by positivity
  have hR1 : |fourOneR1 ε d| ≤ t₁ + t₂ := by
    unfold fourOneR1
    refine (abs_sub _ _).trans ?_
    rw [abs_neg]
    simp only [abs_mul, abs_pow, abs_of_pos hε, abs_of_pos h3,
      abs_of_pos (by norm_num : (0:ℝ) < 4 / 3)]
    exact le_of_eq rfl
  have hR2 : |fourOneR2 ε d| ≤ t₃ + t₄ + t₅ := by
    unfold fourOneR2
    refine (abs_sub _ _).trans (add_le_add ((abs_sub _ _).trans (le_of_eq ?_)) (le_of_eq ?_))
    · rw [abs_neg, abs_mul, abs_mul, abs_pow, abs_pow, abs_of_pos hε,
        abs_of_pos (by positivity : (0:ℝ) < 2 * Real.sqrt 3 / 3), abs_mul, abs_mul, abs_pow,
        abs_pow, abs_of_pos hε, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    · rw [abs_mul, abs_of_pos hε, abs_of_pos (by positivity : (0:ℝ) < Real.sqrt 3 / 6)]
  have hS : |fourOneR1 ε d + fourOneR2 ε d| ≤ t₁ + t₂ + t₃ + t₄ + t₅ := by
    refine (abs_add_le _ _).trans ?_; linarith
  have hpm : (t₁ + t₂ + t₃ + t₄ + t₅) ^ 3 ≤ 25 * (t₁ ^ 3 + t₂ ^ 3 + t₃ ^ 3 + t₄ ^ 3 + t₅ ^ 3) := by
    have := pow_sum_le_card_mul_sum_pow (s := (Finset.univ : Finset (Fin 5)))
      (f := ![t₁, t₂, t₃, t₄, t₅]) (fun i _ => by fin_cases i <;> simp [p₁, p₂, p₃, p₄, p₅]) 2
    simp only [Fin.sum_univ_five, Finset.card_univ, Fintype.card_fin] at this
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons] at this
    norm_num at this
    linarith
  have hcube : |fourOneR1 ε d + fourOneR2 ε d| ^ 3 ≤ (t₁ + t₂ + t₃ + t₄ + t₅) ^ 3 :=
    pow_le_pow_left₀ (abs_nonneg _) hS 3
  have hprod : |fourOneR1 ε d| * |fourOneR2 ε d| ≤ (t₁ + t₂) * (t₃ + t₄ + t₅) :=
    mul_le_mul hR1 hR2 (abs_nonneg _) (by positivity)
  have hsq : fourOneR2 ε d ^ 2 / 2 ≤ 3 / 2 * (t₃ ^ 2 + t₄ ^ 2 + t₅ ^ 2) := by
    have h2 : fourOneR2 ε d ^ 2 ≤ (t₃ + t₄ + t₅) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hR2 2
    nlinarith [sq_nonneg (t₃ - t₄), sq_nonneg (t₄ - t₅), sq_nonneg (t₃ - t₅)]
  have key : fourOneTermErr ε d Eb ≤ Real.exp 1 * (2 * Eb)
      + 2 / 9 * (25 * (t₁ ^ 3 + t₂ ^ 3 + t₃ ^ 3 + t₄ ^ 3 + t₅ ^ 3))
      + (t₁ + t₂) * (t₃ + t₄ + t₅) + 3 / 2 * (t₃ ^ 2 + t₄ ^ 2 + t₅ ^ 2) := by
    unfold fourOneTermErr
    nlinarith
  exact key

end QOU.Knot.FigureEightVolume
