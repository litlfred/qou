import QOU.Transcendental.MathlibExt.PlaceCoordinates.ExistsGramMap

/-!
# The derivatives of Gram–Schmidt coordinates, step 3 of 4: `exists_norm_iteratedFDeriv_gram_le`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinates`.

Archimedean step: T3 `GramCoordinates.exists_norm_iteratedFDeriv_gram_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms
open scoped InnerProductSpace ContDiff Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] {𝕜 : Type*} [RCLike 𝕜]
  {N : ℕ} (π : A →+* Op 𝕜 N) (hπ : ∀ a, ‖π a‖ ≤ ‖a‖)
include hπ

omit [CompleteSpace A] in
/-- **The derivatives of the Gram–Schmidt data along an orthonormal family are bounded uniformly in
the family**, at a point where the operator is `1`. -/
theorem exists_norm_iteratedFDeriv_gram_le {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {κ : E → A} {o : E} (hκ : ContDiffAt ℝ ∞ κ o)
    (hκo : κ o = 1) (g : (ℕ → ℕ → 𝕜) → W)
    (hg : ContDiffAt ℝ ∞ (fun z : Fin N → Fin N → 𝕜 => g (extend z)) fun k l => if k = l then 1 else
        0)
    (hg' : ∀ y y' : ℕ → ℕ → 𝕜, (∀ k < N, ∀ l < N, y k l = y' k l) → g y = g y') :
    (∀ u : Frames 𝕜 N, ContDiffAt ℝ ∞ (fun y : E => g (gram u.1 (π (κ y)))) o) ∧
      ∀ j, ∃ C, 0 ≤ C ∧ ∀ u : Frames 𝕜 N,
        ‖iteratedFDeriv ℝ j (fun y : E => g (gram u.1 (π (κ y)))) o‖ ≤ C := by
  choose M hM hM' using exists_gramMap π hπ
  have h₁ (u : Frames 𝕜 N) : (fun y : E => g (gram u.1 (π (κ y)))) =
      fun y => g (extend (M u (κ y))) := funext fun y => hg' _ _ fun k hk l hl => by
    rw [extend, dif_pos ⟨hk, hl⟩, hM']
  have h₂ (u : Frames 𝕜 N) : M u (κ o) = fun k l => if k = l then 1 else 0 := by
    funext k l
    rw [hM', hκo, map_one]
    refine (u.2 k k.2 l l.2).trans ?_
    simp only [Fin.ext_iff]
  have h₃ (u : Frames 𝕜 N) : ContDiffAt ℝ ∞ (fun y : E => M u (κ y)) o :=
    (M u).contDiff.contDiffAt.comp o hκ
  have h₄ (u : Frames 𝕜 N) : ContDiffAt ℝ ∞ (fun z : Fin N → Fin N → 𝕜 => g (extend z))
      (M u (κ o)) := by rw [h₂]; exact hg
  refine ⟨fun u => ?_, fun j => ?_⟩
  · rw [h₁]
    exact ContDiffAt.comp (g := fun z : Fin N → Fin N → 𝕜 => g (extend z))
      (f := fun y : E => M u (κ y)) o (h₄ u) (h₃ u)
  · have h₅ (j : ℕ) : ∃ C, ∀ u : Frames 𝕜 N, ‖iteratedFDeriv ℝ (j + 1)
        (fun y : E => M u (κ y)) o‖ ≤ C * (1 : ℝ) ^ (j + 1) := by
      refine ⟨‖iteratedFDeriv ℝ (j + 1) κ o‖, fun u => ?_⟩
      have h₆ := (M u).iteratedFDeriv_comp_left (i := j + 1)
        (hκ.of_le (by exact_mod_cast le_top) : ContDiffAt ℝ (j + 1 : ℕ) κ o) le_rfl
      rw [one_pow, mul_one]
      change ‖iteratedFDeriv ℝ (j + 1) (M u ∘ κ) o‖ ≤ _
      rw [h₆]
      refine (ContinuousLinearMap.norm_compContinuousMultilinearMap_le _ _).trans ?_
      exact mul_le_of_le_one_left (norm_nonneg _) (hM u)
    have h₆ (j : ℕ) : ∃ C, ∀ u : Frames 𝕜 N, ‖iteratedFDeriv ℝ j
        (fun z : Fin N → Fin N → 𝕜 => g (extend z)) (M u (κ o))‖ ≤ C :=
      ⟨_, fun u => by rw [h₂]⟩
    obtain ⟨C, hC, h⟩ := exists_norm_iteratedFDeriv_comp_le (H := fun _ : Frames 𝕜 N => (1 : ℝ))
      (fun _ => le_rfl) h₃ h₄ h₅ h₆ j
    refine ⟨C, hC, fun u => ?_⟩
    rw [h₁]
    simpa using h u

end MathlibExt.GramCoordinates
