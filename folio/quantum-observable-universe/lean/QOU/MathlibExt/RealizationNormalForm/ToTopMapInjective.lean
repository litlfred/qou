import QOU.Transcendental.MathlibExt.RealizationNormalForm.NormalFormUnique

/-!
# RealizationNormalForm: `toTop_map_injective`

* `toTop_map_injective`: the realization of an injective map is injective.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The realization of an injective map is injective. -/
theorem toTop_map_injective (f : K ⟶ L) [Mono f] : Function.Injective (toTop.map f) := by
  intro p q h
  obtain ⟨n, y₁, s₁, h₁, i₁, rfl⟩ := exists_normalForm p
  obtain ⟨m, y₂, s₂, h₂, i₂, rfl⟩ := exists_normalForm q
  rw [toTop_map_pointOf, toTop_map_pointOf] at h
  have e := normalForm_unique ((nonDegenerate_iff_of_mono f _).mpr h₁) i₁
    ((nonDegenerate_iff_of_mono f _).mpr h₂) i₂ h
  obtain rfl := congrArg Sigma.fst e
  have e' := eq_of_heq (Sigma.mk.inj e).2
  obtain rfl := congrArg Prod.snd e'
  have inj : Function.Injective (f.app (op ⦋n⦌)) :=
    (mono_iff_injective _).mp ((NatTrans.mono_iff_mono_app f).mp inferInstance _)
  rw [inj (congrArg Prod.fst e')]

end SSet
