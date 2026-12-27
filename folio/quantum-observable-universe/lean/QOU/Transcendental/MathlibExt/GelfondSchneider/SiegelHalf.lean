import Mathlib.NumberTheory.NumberField.House

/-!
# Siegel's lemma with twice as many unknowns as equations

Archimedean step: T1 exists_siegel
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

open NumberField Finset

/-- **Siegel's lemma** in a number field, for `p` equations in `2 p` unknowns. -/
theorem exists_siegel (K : Type*) [Field K] [NumberField K] : ∃ c : ℝ, 1 ≤ c ∧ ∀ {α β : Type} [Fintype α] [Fintype β] [Nonempty α],
    Fintype.card β = 2 * Fintype.card α → ∀ (a : α → β → 𝓞 K) {A : ℝ}, 1 ≤ A → (∀ i j, house (a i j : K) ≤ A) →
      ∃ ξ : β → 𝓞 K, ξ ≠ 0 ∧ (∀ i, ∑ j, a i j * ξ j = 0) ∧ ∀ j, house (ξ j : K) ≤ c * (Fintype.card β * A) := by
  have key : ∃ c : ℝ, ∀ {α β : Type} [Fintype α] [Fintype β] [Nonempty α],
      Fintype.card β = 2 * Fintype.card α → ∀ (a : α → β → 𝓞 K) {A : ℝ}, a ≠ 0 → 1 ≤ A → (∀ i j, house (a i j : K) ≤ A) →
      ∃ ξ : β → 𝓞 K, ξ ≠ 0 ∧ (∀ i, ∑ j, a i j * ξ j = 0) ∧ ∀ j, house (ξ j : K) ≤ c * (c * Fintype.card β * A) ^
        ((Fintype.card α : ℝ) / (Fintype.card β - Fintype.card α)) := by
    obtain ⟨_d⟩ : Nonempty (DecidableEq (K →+* ℂ)) := by
      haveI : ∀ a b : K →+* ℂ, Nonempty (Decidable (a = b)) := fun a b => by
        by_cases h : a = b
        exacts [⟨isTrue h⟩, ⟨isFalse h⟩]
      unfold DecidableEq
      infer_instance
    exact ⟨_, fun {α β} _ _ _ hc a A ha hA h => by
      have hp : 0 < Fintype.card α := Fintype.card_pos
      obtain ⟨ξ, h1, h2, h3⟩ := house.exists_ne_zero_int_vec_house_le K a ha hp (by omega) rfl h rfl
      exact ⟨ξ, h1, fun i => congrFun h2 i, h3⟩⟩
  obtain ⟨c, hc⟩ := key
  refine ⟨max 1 (|c| * |c|), le_max_left _ _, fun {α β} _ _ _ hcard a A hA h => ?_⟩
  have hp : 0 < Fintype.card α := Fintype.card_pos
  have hq : (1 : ℝ) ≤ Fintype.card β := by exact_mod_cast (show 1 ≤ Fintype.card β by omega)
  have hqA : 1 ≤ Fintype.card β * A := one_le_mul_of_one_le_of_one_le hq hA
  by_cases ha : a = 0
  · haveI : Nonempty β := Fintype.card_pos_iff.1 (by omega)
    obtain ⟨j₀⟩ := ‹Nonempty β›
    refine ⟨fun _ => 1, fun e => one_ne_zero (congrFun e j₀), fun i => by simp [ha], fun j => ?_⟩
    have : house ((1 : 𝓞 K) : K) = 1 := by
      have := house_intCast (K := K) 1
      simpa using this
    rw [this]
    exact one_le_mul_of_one_le_of_one_le (le_max_left _ _) hqA
  · obtain ⟨ξ, h1, h2, h3⟩ := hc hcard a ha hA h
    refine ⟨ξ, h1, h2, fun j => (h3 j).trans ?_⟩
    have e : (Fintype.card α : ℝ) / (Fintype.card β - Fintype.card α) = 1 := by
      rw [hcard]; push_cast
      rw [show (2 * (Fintype.card α : ℝ) - Fintype.card α) = Fintype.card α by ring]
      exact div_self (by exact_mod_cast hp.ne')
    rw [e, Real.rpow_one]
    calc c * (c * Fintype.card β * A) = (c * c) * (Fintype.card β * A) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (by rw [← abs_mul_abs_self c]; exact le_max_right _ _) (by linarith)

end MathlibExt.GelfondSchneider
