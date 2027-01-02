import QOU.Transcendental.Observations.SurrealBirthdayStrata
import QOU.Observations.StandardPart
import MathlibExt.CategoryTheory.StructureConstantFunctor

/-!
# Rings of coefficients for linear categories over the surreal numbers

`ε = ω⁻¹` in Conway's surreal numbers.

* `coefficient_rings_every_item`: the morphisms with coefficients that are born by day `ω` are not closed under sums. For each
  subring that contains the structure constants, the morphisms with coefficients in the subring form a sub-category. If the
  subring is `ℝ` then it is the category over `ℝ` with the same structure constants.

Archimedean step: the embedding of `ℝ` (T3, `MathlibExt.SurrealNumbers.ofReal`).

-- Ref: [conway1976] Ch. 1 to 3.
-/

set_option autoImplicit false

open Ordinal hiding omega
open CategoryTheory MathlibExt.StructureConstants

universe u v w w'

namespace QOU.AppendixSurreals

open MathlibExt.SurrealNumbers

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
