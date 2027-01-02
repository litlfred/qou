import QOU.Transcendental.Observations.SurrealBirthdayStrata
import QOU.Observations.StandardPart
import MathlibExt.CategoryTheory.StructureConstantFunctor

/-!
# Rings of coefficients for linear categories over the surreal numbers

`ε = ω⁻¹` in Conway's surreal numbers.

* `standard_part_functor_every_item`: for an ordered field `K` that contains `ℝ` and an infinite element, and a category over `K`
  with bases for which the structure constants and the coefficients of the identities are finite, the standard part of
  the coefficients is a functor to the category over `ℝ` whose structure constants are the standard parts.
* `coefficient_rings_every_item`: the morphisms with coefficients that are born by day `ω` are not closed under sums. For each
  subring that contains the structure constants, the morphisms with coefficients in the subring form a sub-category. If the
  subring is `ℝ` then it is the category over `ℝ` with the same structure constants.

Archimedean step: the embedding of `ℝ` (T3, `MathlibExt.SurrealNumbers.ofReal`) and the standard part.

-- Ref: [conway1976] Ch. 1 to 3; [robinson1966] §3.2.
-/

set_option autoImplicit false

open Ordinal hiding omega
open CategoryTheory MonoidalCategory MathlibExt.StructureConstants

universe u v w w'

namespace QOU.AppendixSurreals

open MathlibExt.SurrealNumbers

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

/-- **Rings of coefficients, every item.** -/
theorem coefficient_rings_every_item :
    -- the numbers born before day `ω`, and by day `ω`
    (∀ x : Surreal.{u}, birthday x < ω ↔ ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k) ∧
    (∀ x : Surreal.{u}, birthday x ≤ ω ↔ (∃ r : ℝ, x = ofReal r) ∨ x = omega ∨ x = -omega ∨
      ∃ (m : ℤ) (k : ℕ), x = (m : Surreal.{u}) / 2 ^ k + omega⁻¹ ∨ x = (m : Surreal.{u}) / 2 ^ k - omega⁻¹) ∧
    (birthday (2 * omega.{u}⁻¹) = ω + 1 ∧ birthday (omega.{u}⁻¹ ^ 2) = ω * 2 ∧ birthday (omega.{u} ^ 2) = ω ^ 2 ∧
      ∀ x : Surreal.{u}, (∀ n : ℕ, (n : Surreal.{u}) < x) → x ^ 2 ≤ omega → ∀ n : ℕ, ω + n < birthday x) ∧
    -- the coefficients born by day `ω` are not closed under sums
    (birthday (omega.{u}⁻¹) ≤ ω ∧ ¬ birthday (omega.{u}⁻¹ + omega⁻¹) ≤ ω) ∧
    -- two subrings: the real numbers, in the finite numbers, which contain all infinitesimals
    ((ofReal.{u}).range ≤ SurrealField.finiteSubring ∧
      (∀ x : Surreal.{u}, SurrealField.IsInfinitesimal x → x ∈ SurrealField.finiteSubring (K := Surreal.{u})) ∧
      Function.Surjective (standardPartRingHom (K := Surreal.{u}))) ∧
    -- the morphisms with coefficients in a subring that contains the structure constants form a sub-category
    (∀ (S : Subring Surreal.{u}) {C : Type w} [Category.{v} C] [Preadditive C] [Linear Surreal.{u} C] (D : IntegralBases S C),
      (∀ X, 𝟙 X ∈ integral S (D.b X X)) ∧
      ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), f ∈ integral S (D.b X Y) → g ∈ integral S (D.b Y Z) → f ≫ g ∈ integral S (D.b X Z)) ∧
    -- for the real numbers this is the category over `ℝ` with the same structure constants
    ∃ e : (ofReal.{u}).range ≃+* ℝ, (∀ r, (e.symm r).1 = ofReal r) ∧
      ∀ {C : Type w} [Category.{v} C] [Preadditive C] [Linear Surreal.{u} C] (D : IntegralBases (ofReal.{u}).range C),
        (stFunctor (e : (ofReal.{u}).range →+* ℝ) D).IsEquivalence := by
  obtain ⟨a1, -, -, -, ⟨a2, -, -, a3, -, a4, a5⟩, ⟨-, -, -, a6⟩, ⟨⟨-, a7⟩, -⟩, ⟨a8, -⟩, -⟩ := birthday_strata_every_item.{u}
  let e0 : ℝ ≃+* (ofReal.{u}).range := RingEquiv.ofBijective (ofReal.{u}).rangeRestrict
    ⟨fun _ _ h => ofReal_strictMono.injective (congrArg Subtype.val h), (ofReal.{u}).rangeRestrict_surjective⟩
  refine ⟨a8, a1, ⟨a3, a4, a5, a6⟩, ⟨a2.le, a7⟩,
    ⟨?_, fun x hx => hx.isFinite, fun r => ⟨⟨ofReal r, ofReal_isFinite r⟩, standardPart_ofReal r⟩⟩,
    fun S C _ _ _ D => ⟨D.id_mem, fun f g hf hg => bilin_mem (D.comp_mem _ _ _) hf hg⟩, e0.symm, fun _ => rfl, fun {C} _ _ _ D => ?_⟩
  · rintro _ ⟨r, rfl⟩; exact ofReal_isFinite r
  · exact stFunctor_isEquivalence _ D e0.symm.bijective

end QOU.AppendixSurreals
