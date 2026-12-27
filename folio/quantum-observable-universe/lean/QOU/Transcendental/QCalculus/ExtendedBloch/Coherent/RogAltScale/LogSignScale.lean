import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAlt

/-!
# A change of the lengths of the four labels: `logSign_scale`

Archimedean step: T3 logSign_scale
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

theorem logSign_scale {A B : Type*} {p c : A → A → ℂ} {p' c' : B → B → ℂ} {i j : A} {i' j' : B} (h : IsLogPair p c i j) {e₁ e₂ n₁ n₂ : ℂ} {χ₁ χ₂ : ℤ}
    (h1 : exp (n₁ - χ₁ * (Real.pi * I)) = e₁) (h2 : exp (n₂ - χ₂ * (Real.pi * I)) = e₂) (hp : p' i' j' = e₁ * e₂ * p i j) (hc : c' i' j' = c i j + n₁ + n₂)
    (h' : IsLogPair p' c' i' j') : ∃ k : ℤ, logSign p' c' i' j' = logSign p c i j + χ₁ + χ₂ + 2 * k := by
  have a := h'.exp_sub
  have b := h.exp_sub
  rw [hp, ← h1, ← h2, ← b, ← Complex.exp_add, ← Complex.exp_add, hc] at a
  obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 a
  refine ⟨-m, ?_⟩
  have h4 : (Real.pi : ℂ) * I ≠ 0 := by simp [Real.pi_ne_zero]
  have : (logSign p' c' i' j' : ℂ) = logSign p c i j + χ₁ + χ₂ + 2 * (-m) := by
    apply mul_right_cancel₀ h4
    linear_combination -hm
  exact_mod_cast this

end ExtendedBloch
