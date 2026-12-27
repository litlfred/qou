import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAlt

/-!
# A change of the lengths of the four labels

If every label is multiplied by a number `e`, and the logarithms change by logarithms of `± e`, the corrected Rogers dilogarithm changes by
`½ π²` times the number of the signs `-1`.

Archimedean step: T3 rogAlt_scale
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

/-- **A change of the lengths of the labels.** -/
theorem rogAlt_scale {A B : Type*} {p c : A → A → ℂ} {p' c' : B → B → ℂ} {a : Fin 4 → A} {b : Fin 4 → B} (h : ∀ s t, s < t → IsLogPair p c (a s) (a t))
    (h' : ∀ s t, s < t → IsLogPair p' c' (b s) (b t)) {e n : Fin 4 → ℂ} {χ : Fin 4 → ℤ} (he : ∀ s, exp (n s - χ s * (Real.pi * I)) = e s)
    (hp : ∀ s t, s < t → p' (b s) (b t) = e s * e t * p (a s) (a t)) (hc : ∀ s t, s < t → c' (b s) (b t) = c (a s) (a t) + n s + n t) :
    rogAlt p' c' (b 0) (b 1) (b 2) (b 3) = rogAlt p c (a 0) (a 1) (a 2) (a 3) + cls ((∑ s, χ s : ℤ) * Real.pi ^ 2 / 2) := by
  have h0 : ∀ s, e s ≠ 0 := fun s => by rw [← he]; exact Complex.exp_ne_zero _
  obtain ⟨k, hk⟩ := logSign_scale (h 0 2 (by decide)) (he 0) (he 2) (hp 0 2 (by decide)) (hc 0 2 (by decide)) (h' 0 2 (by decide))
  obtain ⟨l, hl⟩ := logSign_scale (h 1 3 (by decide)) (he 1) (he 3) (hp 1 3 (by decide)) (hc 1 3 (by decide)) (h' 1 3 (by decide))
  have e1 : quadLift p' c' (b 0) (b 1) (b 2) (b 3) = quadLift p c (a 0) (a 1) (a 2) (a 3) := by
    unfold quadLift
    rw [hp 0 3 (by decide), hp 1 2 (by decide), hp 0 2 (by decide), hp 1 3 (by decide), hc 0 3 (by decide), hc 1 2 (by decide), hc 0 2 (by decide),
      hc 1 3 (by decide), hc 0 1 (by decide), hc 2 3 (by decide)]
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only
    · have := h0 0
      have := h0 1
      have := h0 2
      have := h0 3
      have := (h 0 2 (by decide)).1
      have := (h 1 3 (by decide)).1
      field_simp
    · ring
    · ring
  unfold rogAlt rogQuad
  rw [e1, add_assoc, ← map_add, hk, hl]
  refine congrArg _ (cls_eq (k + l) ?_)
  rw [Fin.sum_univ_four]
  push_cast
  ring

end ExtendedBloch
