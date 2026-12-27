import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsSolution

/-!
# A triangular system: existence

Archimedean step: T1 exists_triangular
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset

variable {k : ℕ} {E : Fin k → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℂ (E i)]
  [∀ i, CompleteSpace (E i)]

/-- The system `Gᵢ(q z) = Mᵢ Gᵢ(z) + ∑_{l > i} Tᵢₗ(z, Gₗ(z))` for `i < j`, with given holomorphic
`Gᵢ` for `i ≥ j`, has a holomorphic solution: solve for `i = j - 1, j - 2, …` in turn. -/
theorem exists_triangular {q : ℂ} (hq : 1 < ‖q‖) (j : Fin k) (M : ∀ i, (E i →L[ℂ] E i)ˣ)
    (hM : ∀ i, i < j → ∀ n : ℤ, IsUnit (q ^ n • (1 : E i →L[ℂ] E i) - M i))
    (T : ∀ i l, ℂ → E l → E i)
    (hT : ∀ i l, i < l → ∀ g : ℂ → E l, DifferentiableOn ℂ g {0}ᶜ →
      DifferentiableOn ℂ (fun z => T i l z (g z)) {0}ᶜ)
    (G₀ : ∀ i, ℂ → E i) (hG₀ : ∀ i, DifferentiableOn ℂ (G₀ i) {0}ᶜ) :
    ∃ G : ∀ i, ℂ → E i, (∀ i, DifferentiableOn ℂ (G i) {0}ᶜ) ∧ (∀ i, ¬ i < j → G i = G₀ i) ∧
      ∀ i, i < j → ∀ z : ℂ, z ≠ 0 →
        G i (q * z) = (M i : E i →L[ℂ] E i) (G i z) + ∑ l ∈ Ioi i, T i l z (G l z) := by
  have key : ∀ m : ℕ, ∃ G : ∀ i, ℂ → E i, (∀ i, DifferentiableOn ℂ (G i) {0}ᶜ) ∧
      (∀ i, ¬ i < j → G i = G₀ i) ∧ ∀ i, i < j → (j : ℕ) ≤ i + m → ∀ z : ℂ, z ≠ 0 →
        G i (q * z) = (M i : E i →L[ℂ] E i) (G i z) + ∑ l ∈ Ioi i, T i l z (G l z) := by
    intro m
    induction m with
    | zero => exact ⟨G₀, hG₀, fun _ _ => rfl, fun i hi h => absurd hi (by omega)⟩
    | succ m ih =>
      obtain ⟨G, hG, h0, h⟩ := ih
      by_cases hm : m + 1 ≤ (j : ℕ)
      · let i₀ : Fin k := ⟨j - (m + 1), by omega⟩
        have hi₀ : i₀ < j := Fin.lt_def.2 (by change (j : ℕ) - (m + 1) < j; omega)
        obtain ⟨g, hg, hgeq⟩ := exists_solution hq (M i₀) (hM i₀ hi₀)
          (V := fun z => ∑ l ∈ Ioi i₀, T i₀ l z (G l z))
          (DifferentiableOn.fun_sum fun l hl => hT i₀ l (mem_Ioi.1 hl) _ (hG l))
        refine ⟨Function.update G i₀ g, fun i => ?_, fun i hi => ?_, fun i hi him z hz => ?_⟩
        · rcases eq_or_ne i i₀ with rfl | hne
          · rwa [Function.update_self]
          · rw [Function.update_of_ne hne]; exact hG i
        · rw [Function.update_of_ne (by rintro rfl; exact hi hi₀), h0 i hi]
        · have hsum : ∀ i, i₀ ≤ i → ∑ l ∈ Ioi i, T i l z (Function.update G i₀ g l z) =
              ∑ l ∈ Ioi i, T i l z (G l z) := fun i hi => sum_congr rfl fun l hl => by
            rw [Function.update_of_ne (hi.trans_lt (mem_Ioi.1 hl)).ne']
          have hle : i₀ ≤ i := Fin.le_def.2 (by change (j : ℕ) - (m + 1) ≤ i; omega)
          rw [hsum i hle]
          rcases eq_or_ne i i₀ with rfl | hne
          · rw [Function.update_self]; exact hgeq z hz
          · rw [Function.update_of_ne hne]
            have : i₀ < i := lt_of_le_of_ne hle hne.symm
            have h' : (j : ℕ) - (m + 1) < i := this
            exact h i hi (by omega) z hz
      · exact ⟨G, hG, h0, fun i hi _ => h i hi (by omega)⟩
  obtain ⟨G, hG, h0, h⟩ := key j
  exact ⟨G, hG, h0, fun i hi => h i hi (by omega)⟩

end MathlibExt.QDiffSummation
