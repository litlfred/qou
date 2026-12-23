import QOU.Transcendental.MathlibExt.RationalPlus.KHurewiczPiTensor

/-!
# RationalPlus: `exists_unique_cover`

* `exists_unique_cover`: the Hurewicz map of the covering, with values in the homology of `E(R)`,
  is a bijection to the primitive classes.

Archimedean step: T3 `exists_unique_cover`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

include hk in
/-- The Hurewicz map of the covering, with values in the homology of `E(R)`, is a bijection to the
primitive classes. -/
theorem exists_unique_cover (e : bglCover R) (n : ℕ) :
    (∀ t, ∃ z, nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) ∧
      Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) ∧
    (∀ z, nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) →
      ∃ t, Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) ∧
    Function.Injective (hurewiczPi k (bglCover R) e n) := by
  obtain ⟨h₁, h₂⟩ := hurewicz_cover R k hk e n
  let E : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) (bglCover R) e) ≃ₗ[k]
      k ⊗[ℤ] Additive (KanPi (singVertex e) (n + 1)) :=
    AlgebraTensorModule.congr (LinearEquiv.refl k k)
      (MulEquiv.toAdditive (piIso (n + 1) (bglCover R) e)).toIntLinearEquiv
  have hE : ∀ t, hurewiczPi k _ e n t = hurewiczTensor k (singVertex e) n (E t) := fun _ => rfl
  have hP : ∀ z, Hmap k (toCover R) (n + 2) z ∈ primH k (singVertex e) (n + 2) ↔
      nerveEquiv (elementaryGL R) k (n + 2) z ∈ primitiveHomology k (elementaryGL R) (n + 2) :=
    fun z => (mem_primH_map _ (Hmap_toCover_bijective R k) (Hmap_toCover_point R k e) _ z).trans
      (mem_primH_iff k _ _ z)
  refine ⟨fun t => ?_, fun z hz => ?_, h₁.comp E.injective⟩
  · obtain ⟨z, hz⟩ := (Hmap_toCover_bijective R k (n + 2)).2 (hurewiczPi k _ e n t)
    refine ⟨z, (hP z).1 ?_, hz⟩
    rw [hz, ← h₂]
    exact ⟨_, rfl⟩
  · have h := (hP z).2 hz
    rw [← h₂] at h
    obtain ⟨s, hs⟩ := h
    exact ⟨E.symm s, by rw [hE, LinearEquiv.apply_symm_apply, hs]⟩

end KTheory
