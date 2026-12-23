import CompactQuantumMetrics.OqSU2Relations
import MathlibExt.QuantumSL2.FusionRule

/-!
# The two-strand endomorphisms have the full quantum symmetry

LaTeX label: `thm:fusion-from-simple-fundamental-object`
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

universe v₁ u₁ u u'

/-- **Full quantum symmetry on two strands.** Let `F` be a monoidal functor from a braided category to the modules over a
commutative ring `R`, let `b` be a basis of `F X` with two elements in which the image of the braiding of `X` is
`r • braiding q` for units `q` and `r`, and let `q⁴ - 1` not be a zero divisor.

1. The matrix of the image of every endomorphism of `X ⊗ X` is `s • 1 + t • cupCap q⁻¹` for exactly one pair `(s, t)`.
2. It commutes with the coaction of every algebra `H` over `O_{q⁻¹}(SU(2))`, in particular of `O_{q⁻¹}(SU(2))` itself.
3. Let the category and `F` be `R`-linear, let `F` be injective on the endomorphisms of `X ⊗ X`, and let
   `ev : X ⊗ X ⟶ 𝟙` and `coev : 𝟙 ⟶ X ⊗ X` have a unit `d` as loop value. Then `End (X ⊗ X)` is isomorphic to `R × R`, and
   `ev ≫ coev` corresponds to `(d, 0)`. -/
theorem fusion_from_simple_fundamental_object {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C]
    [MonoidalCategory C] [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C)
    (b : Module.Basis (Fin 2) R (F.obj X)) (q r : Rˣ)
    (hc : fibreMatrix F X b (β_ X X).hom = (r : R) • braiding q) (h4 : (q : R) ^ 4 - 1 ∈ nonZeroDivisors R) :
    (∀ f : X ⊗ X ⟶ X ⊗ X, ∃! x : R × R, fibreMatrix F X b f = x.1 • 1 + x.2 • cupCap q⁻¹) ∧
    (∀ (f : X ⊗ X ⟶ X ⊗ X) (H : Type u') [Ring H] [Algebra R H] (π : OqSU2 R q⁻¹ →ₐ[R] H),
      IsEnd₂ (mat (π (α q⁻¹)) (π (β q⁻¹)) (π (γ q⁻¹)) (π (δ q⁻¹))) (fibreMatrix F X b f)) ∧
    ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R],
      (∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) →
      ∀ (d : Rˣ) (ev : X ⊗ X ⟶ 𝟙_ C) (coev : 𝟙_ C ⟶ X ⊗ X), coev ≫ ev = (d : R) • 𝟙 (𝟙_ C) →
        ∃ φ : End (X ⊗ X) ≃ₐ[R] R × R, φ (ev ≫ coev : X ⊗ X ⟶ X ⊗ X) = ((d : R), 0) := by
  refine ⟨fun f => ?_, fun f H _ _ π => isEnd₂_fibreMatrix hc h4 f (rel_of_algHom π),
    fun hF d ev coev h => exists_algEquiv_prod hc h4 hF ev coev h⟩
  obtain ⟨s, t, h⟩ := exists_fibreMatrix_eq hc h4 f
  exact ⟨(s, t), h, fun y hy => eq_of_smul_add_smul_cupCap (hy.symm.trans h)⟩

end QOU.QuantumObservableUniverses
