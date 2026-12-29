import QOU.Transcendental.MathlibExt.QDiffSummation.SolutionUnique

/-!
# A triangular system: uniqueness

Archimedean step: T1 triangular_unique
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset

variable {k : ℕ} {E : Fin k → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℂ (E i)]
  [∀ i, CompleteSpace (E i)]

/-- Two holomorphic solutions of the system `Gᵢ(q z) = Mᵢ Gᵢ(z) + ∑_{l > i} Tᵢₗ(z, Gₗ(z))`,
`i < j`, which agree for `i ≥ j`, are equal. -/
theorem triangular_unique {q : ℂ} (hq : q ≠ 0) (j : Fin k) (M : ∀ i, E i →L[ℂ] E i)
    (hM : ∀ i, i < j → ∀ n : ℤ, IsUnit (q ^ n • (1 : E i →L[ℂ] E i) - M i))
    (T : ∀ i l, ℂ → E l → E i) {G H : ∀ i, ℂ → E i}
    (hG : ∀ i, DifferentiableOn ℂ (G i) {0}ᶜ) (hH : ∀ i, DifferentiableOn ℂ (H i) {0}ᶜ)
    (h0 : ∀ i, ¬ i < j → ∀ z, z ≠ 0 → G i z = H i z)
    (hGe : ∀ i, i < j → ∀ z : ℂ, z ≠ 0 →
      G i (q * z) = M i (G i z) + ∑ l ∈ Ioi i, T i l z (G l z))
    (hHe : ∀ i, i < j → ∀ z : ℂ, z ≠ 0 →
      H i (q * z) = M i (H i z) + ∑ l ∈ Ioi i, T i l z (H l z)) (i : Fin k) :
    ∀ z, z ≠ 0 → G i z = H i z := by
  induction i using WellFoundedGT.induction with
  | ind i ih =>
    by_cases hi : i < j
    · intro z hz
      refine sub_eq_zero.1 (eq_zero_of_solution hq (M i) (hM i hi) ((hG i).sub (hH i))
        (fun w hw => ?_) hz)
      simp only [Pi.sub_apply]
      rw [hGe i hi w hw, hHe i hi w hw, map_sub,
        sum_congr rfl fun l hl => by rw [ih l (mem_Ioi.1 hl) w hw]]
      abel
    · exact h0 i hi

end MathlibExt.QDiffSummation
