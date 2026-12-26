/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ExpNegTaylorOne
import Mathlib.Analysis.Complex.Norm
import Mathlib.Algebra.BigOperators.Intervals

/-!
# A product recursion against a Gaussian

Archimedean step: T3 `norm_sub_exp_le`

Let `Φ_{q+1} = (1 − x_q) Φ_q` up to an error `A x_q`, with `0 ≤ x_q ≤ 1` and `x_q ≤ 2B`. Then `Φ_q`
differs from `e^{−x_0 − ⋯ − x_{q−1}}` by at most `(A + B)(1 − ∏ (1 − x_j)) ≤ A + B`. The errors do
not add up, because each one is damped by the later factors.
-/

set_option autoImplicit false

namespace MathlibExt

open Finset

/-- **The damped recursion.** -/
theorem norm_sub_exp_le (Φ : ℕ → ℂ) (x : ℕ → ℝ) {n : ℕ} {A B : ℝ} (hA : 0 ≤ A) (hB : 0 ≤ B)
    (h0 : Φ 0 = 1) (hx0 : ∀ q < n, 0 ≤ x q) (hx1 : ∀ q < n, x q ≤ 1) (hxB : ∀ q < n, x q ≤ 2 * B)
    (hs : ∀ q < n, ‖Φ (q + 1) - ((1 - x q : ℝ) : ℂ) * Φ q‖ ≤ A * x q) :
    ‖Φ n - (Real.exp (-∑ j ∈ range n, x j) : ℂ)‖ ≤ A + B := by
  have key : ∀ q ≤ n, 0 ≤ ∏ j ∈ range q, (1 - x j) ∧
      ‖Φ q - (Real.exp (-∑ j ∈ range q, x j) : ℂ)‖ ≤
        (A + B) * (1 - ∏ j ∈ range q, (1 - x j)) := by
    intro q
    induction q with
    | zero => intro _; simp [h0]
    | succ q ih =>
      intro hq
      obtain ⟨hP, hE⟩ := ih (by omega)
      have hq' : q < n := by omega
      have a0 := hx0 q hq'
      have a1 := hx1 q hq'
      have aB := hxB q hq'
      rw [prod_range_succ, sum_range_succ]
      refine ⟨mul_nonneg hP (by linarith), ?_⟩
      set E := Real.exp (-∑ j ∈ range q, x j) with hEdef
      have hE0 : 0 ≤ E := (Real.exp_pos _).le
      have hE1 : E ≤ 1 := by
        rw [hEdef, Real.exp_le_one_iff]
        exact neg_nonpos.2 (sum_nonneg fun j hj => hx0 j (by rw [mem_range] at hj; omega))
      have e1 : Real.exp (-(∑ j ∈ range q, x j + x q)) = E * Real.exp (-x q) := by
        rw [hEdef, ← Real.exp_add]; congr 1; ring
      have e2 : Φ (q + 1) - ((E * Real.exp (-x q) : ℝ) : ℂ) =
          (Φ (q + 1) - ((1 - x q : ℝ) : ℂ) * Φ q) + ((1 - x q : ℝ) : ℂ) * (Φ q - (E : ℂ)) +
            ((E * (1 - x q - Real.exp (-x q)) : ℝ) : ℂ) := by push_cast; ring
      rw [e1, e2]
      have b1 := hs q hq'
      have b2 : ‖((1 - x q : ℝ) : ℂ) * (Φ q - (E : ℂ))‖ ≤
          (1 - x q) * ((A + B) * (1 - ∏ j ∈ range q, (1 - x j))) := by
        rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
        exact mul_le_mul_of_nonneg_left hE (by linarith)
      have b3 : ‖((E * (1 - x q - Real.exp (-x q)) : ℝ) : ℂ)‖ ≤ B * x q := by
        rw [Complex.norm_real, norm_mul, Real.norm_of_nonneg hE0, Real.norm_eq_abs]
        have h1 := abs_one_sub_sub_exp_neg_le a0
        calc _ ≤ 1 * (x q ^ 2 / 2) := mul_le_mul hE1 h1 (abs_nonneg _) zero_le_one
          _ ≤ B * x q := by nlinarith
      refine ((norm_add_le _ _).trans (add_le_add_right (norm_add_le _ _) _)).trans ?_
      refine (add_le_add (add_le_add b1 b2) b3).trans (le_of_eq ?_)
      ring
  obtain ⟨h1, h2⟩ := key n le_rfl
  refine h2.trans ?_
  nlinarith [mul_nonneg (add_nonneg hA hB) h1]

end MathlibExt
