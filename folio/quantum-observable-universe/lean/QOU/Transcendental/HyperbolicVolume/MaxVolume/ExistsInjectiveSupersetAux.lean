import QOU.Transcendental.HyperbolicVolume.MaxVolume.IdealTetSubsetUpdate

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `exists_injective_superset_aux`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `exists_injective_superset_aux`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

theorem exists_injective_superset_aux (n : ℕ) : ∀ v : Fin 4 → Option ℂ,
    4 - (Finset.univ.image v).card ≤ n →
      ∃ w : Fin 4 → Option ℂ, Function.Injective w ∧ idealTet v ⊆ idealTet w := by
  induction n with
  | zero =>
    intro v hv
    refine ⟨v, ?_, subset_rfl⟩
    have hc : (Finset.univ.image v).card = (Finset.univ : Finset (Fin 4)).card := by
      have := Finset.card_image_le (s := Finset.univ) (f := v)
      simp only [Finset.card_univ, Fintype.card_fin] at this ⊢; omega
    have := Finset.card_image_iff.1 hc
    intro a b hab; exact this (Finset.mem_coe.2 (Finset.mem_univ a))
      (Finset.mem_coe.2 (Finset.mem_univ b)) hab
  | succ n ih =>
    intro v hv
    by_cases hinj : Function.Injective v
    · exact ⟨v, hinj, subset_rfl⟩
    obtain ⟨i, j, hvij, hij⟩ : ∃ i j, v i = v j ∧ i ≠ j := by
      simp only [Function.Injective, not_forall] at hinj
      obtain ⟨i, j, h, hne⟩ := hinj; exact ⟨i, j, h, hne⟩
    obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset (Finset.univ.image v)
    set v' := Function.update v j x
    have hsub : insert x (Finset.univ.image v) ⊆ Finset.univ.image v' := by
      intro y hy
      rcases Finset.mem_insert.1 hy with rfl | hy
      · exact Finset.mem_image.2 ⟨j, Finset.mem_univ _, by simp [v']⟩
      · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hy
        by_cases hkj : k = j
        · subst hkj
          exact Finset.mem_image.2 ⟨i, Finset.mem_univ _, by simp [v', hij, hvij]⟩
        · exact Finset.mem_image.2 ⟨k, Finset.mem_univ _, by simp [v', hkj]⟩
    have hcard := Finset.card_le_card hsub
    rw [Finset.card_insert_of_notMem hx] at hcard
    obtain ⟨w, hw, hsw⟩ := ih v' (by omega)
    exact ⟨w, hw, (idealTet_subset_update v hij hvij x).trans hsw⟩

end QOU.HyperbolicVolume
