import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.DefectLiftOfLogs

/-!
# A 5-tuple of lifts from logarithms

Logarithms of `± x`, `± (1 - x)`, `± y`, `± (1 - y)`, `± (x - y)` give logarithms for the five arguments of the five-term relation and for
their complements. Neumann's linear relations hold for them.

Archimedean step: T3 overFT_liftOfLogs
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

theorem overFT_liftOfLogs {x y α β γ δ ε : ℂ} (h : Good x y) (hα : exp (2 * α) = x ^ 2) (hβ : exp (2 * β) = (1 - x) ^ 2)
    (hγ : exp (2 * γ) = y ^ 2) (hδ : exp (2 * δ) = (1 - y) ^ 2) (hε : exp (2 * ε) = (x - y) ^ 2) : OverFT (liftOfLogs x y α β γ δ ε) := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := h.ne
  obtain ⟨c2, c3, c4⟩ := one_sub_five h
  have hn := fun i => five_ne h i
  have hn' : ∀ i, 1 - five x y i ≠ 0 := fun i => sub_ne_zero.2 (hn i).2.symm
  refine ⟨fun i => ?_, x, y, h, fun i => by fin_cases i <;> rfl⟩
  fin_cases i
  · exact isLift_of_exp h0 h1 hα (by rw [neg_neg, hβ]; rfl)
  · exact isLift_of_exp h2 h3 hγ (by rw [neg_neg, hδ]; rfl)
  · refine isLift_of_exp (hn 2).1 (hn' 2) ?_ ?_
    · rw [mul_sub, exp_sub, hγ, hα, ← div_pow]; rfl
    · rw [neg_neg, mul_sub, exp_sub, hε, hα, ← div_pow, c2]
  · refine isLift_of_exp (hn 3).1 (hn' 3) ?_ ?_
    · rw [show 2 * (γ + β - α - δ) = 2 * γ + 2 * β - 2 * α - 2 * δ by ring, exp_sub, exp_sub, exp_add, hγ, hα, hβ, hδ, five_three h]
      field_simp
    · rw [neg_neg, show 2 * (ε - α - δ) = 2 * ε - 2 * α - 2 * δ by ring, exp_sub, exp_sub, hε, hα, hδ, c3]
      field_simp
  · refine isLift_of_exp (hn 4).1 (hn' 4) ?_ ?_
    · rw [mul_sub, exp_sub, hβ, hδ, ← div_pow]; rfl
    · rw [neg_neg, mul_sub, exp_sub, hε, hδ, ← div_pow, c4]

end ExtendedBloch
