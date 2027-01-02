import QOU.Observations.StandardPart
import MathlibExt.CategoryTheory.StructureConstantFunctor

/-!
# The standard part of the coefficients is a functor

* `standard_part_functor_every_item`: for an ordered field `K` that contains `ℝ` and an infinite element, and a category over `K`
  with bases for which the structure constants and the coefficients of the identities are finite, the standard part of
  the coefficients is a functor to the category over `ℝ` whose structure constants are the standard parts.

-- Ref: [robinson1966] §3.2.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.StructureConstants

universe u v w

namespace QOU.AppendixSurreals

/-- **The standard-part functor, every item.** -/
theorem standard_part_functor_every_item {K : Type w} [SurrealBase K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
    (D : IntegralBases (SurrealField.finiteSubring (K := K)) C) :
    (Function.Surjective (standardPartRingHom (K := K)) ∧
      ∀ x : SurrealField.finiteSubring (K := K), standardPartRingHom x = 0 ↔ SurrealField.IsInfinitesimal x.1) ∧
    -- the morphisms with finite coefficients form a sub-category
    (∀ X, 𝟙 X ∈ integral SurrealField.finiteSubring (D.b X X)) ∧
    (∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), f ∈ integral SurrealField.finiteSubring (D.b X Y) →
      g ∈ integral SurrealField.finiteSubring (D.b Y Z) → f ≫ g ∈ integral SurrealField.finiteSubring (D.b X Z)) ∧
    -- the functor takes the standard part of every coefficient
    (∀ (X Y : C) (f : integral SurrealField.finiteSubring (D.b X Y)) (i : D.ι X Y),
      let m : D.ι X Y →₀ ℝ := (stFunctor standardPartRingHom D).map (Sub.of D f)
      m i = standardPart ((D.b X Y).repr f.1 i)) ∧
    (∀ (X Y : Sub D) (r s : SurrealField.finiteSubring (K := K)) (f g : X ⟶ Y),
      (stFunctor standardPartRingHom D).map (r • f + s • g) =
        standardPart r.1 • (stFunctor standardPartRingHom D).map f + standardPart s.1 • (stFunctor standardPartRingHom D).map g) ∧
    -- it is a left inverse of the inclusion of the real coefficients
    (∃ s : ℝ →+* SurrealField.finiteSubring (K := K), (∀ r, (s r).1 = SurrealField.ofReal (K := K) r) ∧
      ∀ (X Y : C) (t : D.ι X Y →₀ ℝ), St standardPartRingHom (D.b X Y) (incl s (D.b X Y) t) = t) ∧
    -- it is compatible with the tensor product, if the structure constants of the tensor product are finite
    ∀ [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
      (hT : ∀ X Y X' Y' : C, BilinIntegral SurrealField.finiteSubring (D.b X Y) (D.b X' Y') (D.b (X ⊗ X') (Y ⊗ Y')) (tens X Y X' Y'))
      {X Y X' Y' : C} (f : integral SurrealField.finiteSubring (D.b X Y)) (g : integral SurrealField.finiteSubring (D.b X' Y')),
        ∃ h : f.1 ⊗ₘ g.1 ∈ integral SurrealField.finiteSubring (D.b (X ⊗ X') (Y ⊗ Y')),
          St standardPartRingHom _ ⟨f.1 ⊗ₘ g.1, h⟩ =
            bilin standardPartRingHom (hT X Y X' Y') (St standardPartRingHom _ f) (St standardPartRingHom _ g) := by
  obtain ⟨h1, h2, h3, h4, h5, -, h6⟩ := structure_constant_functor_every_item (standardPartRingHom (K := K)) D
  let s : ℝ →+* SurrealField.finiteSubring (K := K) := (SurrealField.ofReal (K := K)).codRestrict _ ofReal_isFinite
  have hs : (standardPartRingHom (K := K)).comp s = RingHom.id ℝ := RingHom.ext fun r => standardPart_ofReal r
  refine ⟨⟨fun r => ⟨s r, RingHom.congr_fun hs r⟩, fun x => ?_⟩, h1, h2, h3, h4, ⟨s, fun _ => rfl, h5 s hs⟩, fun hT => (h6 hT).1⟩
  refine ⟨fun h => ?_, standardPart_of_infinitesimal⟩
  have h7 := standardPart_spec x.2
  rw [show standardPart x.1 = 0 from h, map_zero] at h7
  convert h7 using 1
  exact (sub_zero x.1).symm

end QOU.AppendixSurreals
