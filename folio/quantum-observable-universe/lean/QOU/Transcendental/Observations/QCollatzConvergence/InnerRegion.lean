import Mathlib.Analysis.Convex.Star
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The inner region

The region `U` is given by `|[2]_q| < 1` and `|[2]_q| < |[3]_q|`. There the steps of the `q`-Collatz
map contract when they are read backwards. It is open and star-shaped about `q = -1`, the zero of
`[2]_q`, and `[3]_q` does not vanish on it.

Archimedean step: T3 `inner_region`.
-/

open Complex

namespace QOU.Transcendental.Observations.QCollatz

/-- The inner region: `|[2]_q| < 1` and `|[2]_q| < |[3]_q|`. -/
def U : Set ℂ := {q | ‖q + 1‖ < 1 ∧ ‖q + 1‖ < ‖q ^ 2 + q + 1‖}

/-- **The inner region** is open, contains `q = -1`, is star-shaped about it, and `[3]_q` does not
vanish there. -/
theorem inner_region : IsOpen U ∧ (-1 : ℂ) ∈ U ∧ StarConvex ℝ (-1 : ℂ) U ∧
    ∀ q ∈ U, q ^ 2 + q + 1 ≠ 0 := by
  have nsq_lt : ∀ {a b : ℂ}, ‖a‖ < ‖b‖ ↔ normSq a < normSq b := by
    intro a b
    rw [normSq_eq_norm_sq, normSq_eq_norm_sq]
    exact (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).symm
  refine ⟨?_, by simp [U], ?_, ?_⟩
  · exact (isOpen_lt (f := fun q : ℂ => ‖q + 1‖) (g := fun _ => (1 : ℝ)) (by fun_prop)
      (by fun_prop)).inter (isOpen_lt (f := fun q : ℂ => ‖q + 1‖) (g := fun q => ‖q ^ 2 + q + 1‖)
        (by fun_prop) (by fun_prop))
  · intro z hz a l ha hl hal
    obtain ⟨h1, h2⟩ := hz
    have h1' : normSq (z + 1) < 1 := by
      have := (nsq_lt (a := z + 1) (b := 1)).1 (by simpa using h1); simpa using this
    have h2' := nsq_lt.1 h2
    have ha' : a = 1 - l := by linarith
    have hl1 : l ≤ 1 := by linarith
    obtain ⟨x, hx⟩ : ∃ x, x = z.re + 1 := ⟨_, rfl⟩
    have hzr : z.re = x - 1 := by linarith
    have hy : ∀ n : ℝ, n = x ^ 2 + z.im ^ 2 → n < 1 →
        0 < (1 - n) ^ 2 - 2 * (n + 1) * x + 4 * x ^ 2 →
        0 < (1 - l ^ 2 * n) ^ 2 - 2 * (l ^ 2 * n + 1) * (l * x) + 4 * (l * x) ^ 2 := by
      intro n hn hn1 hD
      have hn0 : 0 ≤ n := by rw [hn]; positivity
      have e : (1 - l ^ 2 * n) ^ 2 - 2 * (l ^ 2 * n + 1) * (l * x) + 4 * (l * x) ^ 2
          = l ^ 2 * ((1 - n) ^ 2 - 2 * (n + 1) * x + 4 * x ^ 2)
            + ((1 - l) * (1 - l * n)) * ((1 + l ^ 2 * n) + l * (1 + n - 2 * x)) := by ring
      have hx2 : 0 ≤ 1 + n - 2 * x := by rw [hn]; nlinarith [sq_nonneg (x - 1), sq_nonneg z.im]
      have h3 : 0 ≤ (1 - l) * (1 - l * n) :=
        mul_nonneg (by linarith) (by nlinarith)
      rw [e]
      rcases hl.eq_or_lt with h0 | h0
      · subst h0; norm_num
      · have := mul_pos (pow_pos h0 2) hD
        have h4 : 0 ≤ (1 + l ^ 2 * n) + l * (1 + n - 2 * x) := by positivity
        have := mul_nonneg h3 h4
        linarith
    have hD := hy _ rfl (by
      have := h1'; rw [normSq_apply] at this; simp at this; rw [hzr] at this; nlinarith) (by
      have := h2'; simp only [normSq_apply, pow_two] at this
      simp at this; rw [hzr] at this; nlinarith)
    constructor
    · have e : a • (-1 : ℂ) + l • z + 1 = l * (z + 1) := by
        rw [ha']; simp; ring
      show ‖_‖ < _
      rw [e, norm_mul, norm_real, Real.norm_of_nonneg hl]
      nlinarith [norm_nonneg (z + 1)]
    · show ‖_‖ < ‖_‖
      rw [nsq_lt]
      simp only [normSq_apply, pow_two, ha']
      simp
      rw [hzr]
      nlinarith
  · intro q h h0
    have := h.2
    rw [h0, norm_zero] at this
    exact absurd this (not_lt.2 (norm_nonneg _))

end QOU.Transcendental.Observations.QCollatz
