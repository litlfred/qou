/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CategoryTheory.JetObject
import TwistedFrobeniusHopf.JetGroupLikeNoBialgebra

/-!
# Jet object splitting and the failure of Hopf inheritance

Sibling of `prop:categorical-jet-prolongation`.

* In an abelian braided category with `⊗` additive and right exact in each variable, a commutative
  monoid object `A` is a direct summand of its jet object `J¹(A) = (A ⊗ A)/I²`, through monoid maps.
* Over a commutative ring with `2 ≠ 0`, in particular a field of characteristic zero, neither `J¹(k[t, 1/t])`, `t` group-like, nor `J¹(k[X])`, `X`
  primitive, has a multiplicative comultiplication compatible with both jet sections. The first
  algebra has a normalised two-sided invariant integral, the coefficient of `t⁰`.
-/

set_option autoImplicit false

open CategoryTheory Limits MonoidalCategory MonObj TensorProduct Polynomial LaurentPolynomial

namespace QOU.LiftingDescent.JetProlongation

universe v u w

section Splitting

variable {C : Type u} [Category.{v} C] [Abelian C] [MonoidalCategory C] [MonoidalPreadditive C]
  [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)]
  [BraidedCategory C] (A : C) [MonObj A] [IsCommMonObj A]

/-- The jet section and the jet evaluation are algebra maps, and `j¹ ∘ ℓ = id`. -/
theorem jet_splitting :
    IsMonHom (CategoryTheory.jetSection A) ∧ IsMonHom (jetEval A) ∧
      CategoryTheory.jetSection A ≫ jetEval A = 𝟙 A :=
  ⟨inferInstance, inferInstance, jetSection_jetEval A⟩

end Splitting

section Obstruction

variable (k : Type w) [CommRing k] (S : Type w) [CommRing S] [Algebra k S]

/-- A comultiplication on `J¹(S)` is compatible with `ΔS` when it is multiplicative and both jet
sections `a ↦ [a ⊗ 1]` and `a ↦ [1 ⊗ a]` carry `ΔS` to it. -/
structure IsCompatible (ΔS : S →ₗ[k] S ⊗[k] S)
    (Δ : JetModuleSplitting.jetModule k S →ₗ[k]
      JetModuleSplitting.jetModule k S ⊗[k] JetModuleSplitting.jetModule k S) : Prop where
  map_mul : ∀ a b, Δ (a * b) = Δ a * Δ b
  left : ∀ a, Δ (JetModuleSplitting.jetSection k S a) =
    TensorProduct.map (JetModuleSplitting.jetSection k S).toLinearMap
      (JetModuleSplitting.jetSection k S).toLinearMap (ΔS a)
  right : ∀ a, Δ (jetSectionRight' k S a) =
    TensorProduct.map (jetSectionRight' k S).toLinearMap (jetSectionRight' k S).toLinearMap (ΔS a)

end Obstruction

/-- **Jet object splitting and the failure of Hopf inheritance.** -/
theorem categorical_jet_prolongation
    {C : Type u} [Category.{v} C] [Abelian C] [MonoidalCategory C] [MonoidalPreadditive C]
    [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
    [∀ X : C, PreservesFiniteColimits (tensorRight X)]
    [BraidedCategory C] (A : C) [MonObj A] [IsCommMonObj A]
    (k : Type w) [CommRing k] (h2 : (2 : k) ≠ 0) :
    (IsMonHom (CategoryTheory.jetSection A) ∧ IsMonHom (jetEval A) ∧
      CategoryTheory.jetSection A ≫ jetEval A = 𝟙 A) ∧
    (laurentIntegral k 1 = 1 ∧
      (∀ a : k[T;T⁻¹], TensorProduct.rid k _
        ((laurentIntegral k).lTensor _ (Coalgebra.comul (R := k) a)) =
          algebraMap k _ (laurentIntegral k a)) ∧
      ∀ a : k[T;T⁻¹], TensorProduct.lid k _
        ((laurentIntegral k).rTensor _ (Coalgebra.comul (R := k) a)) =
          algebraMap k _ (laurentIntegral k a)) ∧
    (¬ ∃ Δ, IsCompatible k k[T;T⁻¹] Coalgebra.comul Δ) ∧
    ∀ ΔS : k[X] →ₗ[k] k[X] ⊗[k] k[X], ΔS X = X ⊗ₜ 1 + 1 ⊗ₜ X →
      ¬ ∃ Δ, IsCompatible k k[X] ΔS Δ :=
  ⟨jet_splitting A,
    ⟨laurent_integral_one k, laurent_integral_right_invariant k, laurent_integral_left_invariant k⟩,
    fun ⟨Δ, h⟩ => jet_laurent_no_bialgebra k h2 Δ h.map_mul h.left h.right,
    fun ΔS hX ⟨Δ, h⟩ => jet_polynomial_no_bialgebra_ring k h2 Δ h.map_mul ΔS hX h.left h.right⟩

end QOU.LiftingDescent.JetProlongation
