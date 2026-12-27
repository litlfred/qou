/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import QOU.Transcendental.MathlibExt.TrigSumPower.SecondOrder

/-!
# Powers of a centred trigonometric sum

Let `v_b` take finitely many real values with weights `p_b` of sum one and mean zero. Then
`(∑ p_b e^{i v_b / √n})ⁿ → e^{-V/2}` with `V = ∑ p_b v_b²`: the central limit theorem for
characteristic functions, for independent letters from a finite alphabet.

Each term satisfies `n (e^{i v / √n} - 1 - i v / √n) → -v² / 2`, and `(1 + zₙ)ⁿ → e^z` when
`n zₙ → z`.

Archimedean step: T3 `tendsto_trigSum_pow`

-- Ref: [billingsley1995] §27
-/

set_option autoImplicit false

open Finset Filter Topology

namespace Complex

/-- **Powers of a centred trigonometric sum.** -/
theorem tendsto_trigSum_pow {ι : Type*} (s : Finset ι) (p v : ι → ℝ) (hp : ∑ b ∈ s, p b = 1)
    (hv : ∑ b ∈ s, p b * v b = 0) :
    Tendsto (fun n : ℕ => (∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) ^ n) atTop
      (𝓝 (exp (-((∑ b ∈ s, p b * v b ^ 2) / 2 : ℝ)))) := by
  have h := tendsto_finset_sum s fun b _ => (tendsto_mul_exp_sub (v b)).const_mul (p b : ℂ)
  have hz : Tendsto (fun n : ℕ => (n : ℂ) * ((∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) - 1))
      atTop (𝓝 (-((∑ b ∈ s, p b * v b ^ 2) / 2 : ℝ))) := by
    refine (h.congr fun n => ?_).trans (le_of_eq ?_)
    · have h1 : ∑ b ∈ s, (p b : ℂ) = 1 := by exact_mod_cast hp
      have h2 : ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I) = 0 := by
        have : ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I) =
            ((∑ b ∈ s, p b * v b) / √n : ℝ) * I := by
          push_cast; rw [sum_div, sum_mul]; exact sum_congr rfl fun b _ => by ring
        rw [this, hv]; simp
      calc _ = (n : ℂ) * ((∑ b ∈ s, (p b : ℂ) * exp ((v b / √n : ℝ) * I)) - ∑ b ∈ s, (p b : ℂ) -
            ∑ b ∈ s, (p b : ℂ) * ((v b / √n : ℝ) * I)) := by
            rw [← sum_sub_distrib, ← sum_sub_distrib, mul_sum]
            exact sum_congr rfl fun b _ => by ring
        _ = _ := by rw [h1, h2, sub_zero]
    · congr 1
      push_cast
      rw [sum_div, ← sum_neg_distrib]
      exact sum_congr rfl fun b _ => by ring
  refine (tendsto_one_add_pow_exp_of_tendsto hz).congr fun n => ?_
  rw [add_sub_cancel]

end Complex
