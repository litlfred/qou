import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.Core.LegendreNodalFibre

set_option autoImplicit false

/-!
# Unit-phase scaling of a period: the algebraic part of `PhiKohnoNormalisation`

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.PhiKohnoNormalisation`**
(archimedean rewrite, owner ruling 2026-12-06, issue #12311). Everything here is about complex
numbers `P`, `G` and a phase `ε` with `ε² = −1`, with no `π` and no integral. The module keeps
one period identity (`∮ dx/y = 2πi/ε`); the norm laws, branch values, total over `g` cycles and
the `ħ = 1/(2πi)` normalisation are these lemmas applied to it.
-/

namespace QOU.Archimedean.PhiKohnoNormalisation

open Complex

theorem norm_of_sq_eq_neg_one (ε : ℂ) (hε : ε ^ 2 = -1) : ‖ε‖ = 1 := by
  have h : ‖ε‖ ^ 2 = 1 := by rw [← norm_pow, hε, norm_neg, norm_one]
  have h0 : 0 ≤ ‖ε‖ := norm_nonneg _
  nlinarith [sq_nonneg (‖ε‖ - 1), sq_nonneg (‖ε‖ + 1)]

/-- The factor is a unit phase: `|ε⁻¹| = 1`. -/
theorem norm_factor (ε : ℂ) (hε : ε ^ 2 = -1) : ‖ε⁻¹‖ = 1 := by
  rw [norm_inv, norm_of_sq_eq_neg_one ε hε, inv_one]

/-- Dividing by a unit phase preserves the norm: `‖c/ε‖ = ‖c‖`. -/
theorem norm_div_phase (c ε : ℂ) (hε : ε ^ 2 = -1) : ‖c / ε‖ = ‖c‖ := by
  rw [norm_div, norm_of_sq_eq_neg_one ε hε, div_one]

/-- Branch `ε = i`: `a·i / i = a`. -/
theorem mul_I_div_I (a : ℂ) : a * I / I = a :=
  mul_div_cancel_right₀ a I_ne_zero

/-- Branch `ε = −i`: `a·i / (−i) = −a`. -/
theorem mul_I_div_neg_I (a : ℂ) : a * I / (-I) = -a := by
  rw [div_neg, mul_div_cancel_right₀ a I_ne_zero]

/-- Two quantities related by a unit phase, `P = ε⁻¹ G`, have the same norm. -/
theorem norm_eq_of_phase (P G ε : ℂ) (hε : ε ^ 2 = -1) (h : P = ε⁻¹ * G) : ‖P‖ = ‖G‖ := by
  rw [h, norm_mul, norm_factor ε hε, one_mul]

/-- The total over `g` cycles of quantities with equal norms has equal norm. -/
theorem norm_sum_const_eq (P G : ℂ) (g : ℕ) (h : ‖P‖ = ‖G‖) :
    ‖∑ _j : Fin g, P‖ = ‖∑ _j : Fin g, G‖ := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
    Complex.norm_natCast, h]

/-- The total over `g` cycles has norm `g · ‖P‖`. -/
theorem norm_sum_const (P : ℂ) (g : ℕ) : ‖∑ _j : Fin g, P‖ = g * ‖P‖ := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
    Complex.norm_natCast]

/-- A nonzero `G` is not equal to its phase multiple `ε⁻¹ G` when `ε² = −1`. -/
theorem ne_of_phase (P G ε : ℂ) (hε : ε ^ 2 = -1) (hG : G ≠ 0) (h : P = ε⁻¹ * G) : P ≠ G := by
  intro hPG
  have h1 : ε⁻¹ = 1 := by
    have := mul_right_cancel₀ hG (h.symm.trans (hPG.trans (one_mul G).symm))
    exact this
  have : ε = 1 := by simpa using congrArg (·⁻¹) h1
  rw [this] at hε; norm_num at hε

/-- The norm of a real multiple of `i` is its absolute value. -/
theorem norm_real_mul_I (c : ℝ) : ‖(c : ℂ) * I‖ = |c| := by
  rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]

/-- The norm of the total over `g` cycles, each a real multiple `c·i`, is `g·|c|`. -/
theorem norm_sum_const_real_mul_I (c : ℝ) (g : ℕ) :
    ‖∑ _j : Fin g, (c : ℂ) * I‖ = g * |c| := by
  rw [norm_sum_const, norm_real_mul_I]

/-- The coupling `1/c` normalises a period equal to `c` to `1`. -/
theorem inv_mul_self_period (c : ℂ) (hc : c ≠ 0) : (1 / c) * c = 1 := by
  rw [one_div, inv_mul_cancel₀ hc]

end QOU.Archimedean.PhiKohnoNormalisation
