import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The outer region: a `q`-Collatz orbit contracts forwards

Write `[2]_q = q + 1` and `[3]_q = q² + q + 1`. Evaluated at a complex number `q`, an even step
divides by `[2]_q` and an odd step multiplies by `[3]_q`, adds a fixed term and divides by `[2]_q`.
If `|[2]_q| > 1` and `|[2]_q| > |[3]_q|`, both steps contract.

Archimedean step: T3 `forward`.
-/

open Complex

namespace QOU.Transcendental.Observations.QCollatz

/-- **Forward contraction.** Where `|[2]_q|` exceeds `1` and `|[3]_q|`, a step multiplies by a
factor of modulus at most `1 - κ` and adds a bounded term, so the whole orbit is bounded. -/
theorem forward (F : ℕ → ℂ) (w : ℕ → Bool) (q S : ℂ) (κ : ℝ) (hκ : 0 < κ) (hκ1 : κ ≤ 1)
    (h1 : 1 ≤ ‖q + 1‖) (hr : 1 ≤ (1 - κ) * ‖q + 1‖)
    (hs : ‖q ^ 2 + q + 1‖ ≤ (1 - κ) * ‖q + 1‖)
    (h : ∀ j, if w j then (q + 1) * F (j + 1) = (q ^ 2 + q + 1) * F j + S
      else (q + 1) * F (j + 1) = F j) (j : ℕ) : κ * ‖F j‖ ≤ κ * ‖F 0‖ + ‖S‖ := by
  induction j with
  | zero => linarith [norm_nonneg S]
  | succ j ih =>
    have key : ‖F (j + 1)‖ ≤ (1 - κ) * ‖F j‖ + ‖S‖ := by
      have h2 : ‖q + 1‖ * ‖F (j + 1)‖ ≤ (1 - κ) * ‖q + 1‖ * ‖F j‖ + ‖S‖ := by
        have := h j
        cases hw : w j <;> simp only [hw, ite_true, ite_false, Bool.false_eq_true] at this
        · rw [← norm_mul, this]; nlinarith [norm_nonneg (F j), norm_nonneg S]
        · rw [← norm_mul, this]
          refine (norm_add_le _ _).trans ?_
          rw [norm_mul]; nlinarith [norm_nonneg (F j)]
      have h3 : ‖q + 1‖ * ‖F (j + 1)‖ ≤ ‖q + 1‖ * ((1 - κ) * ‖F j‖ + ‖S‖) := by
        nlinarith [norm_nonneg S]
      exact le_of_mul_le_mul_left h3 (by linarith)
    have k1 := mul_le_mul_of_nonneg_left key hκ.le
    have k2 := mul_le_mul_of_nonneg_left ih (sub_nonneg.2 hκ1)
    have k3 : 0 ≤ κ * (κ * ‖F 0‖) := by positivity
    linarith

end QOU.Transcendental.Observations.QCollatz
