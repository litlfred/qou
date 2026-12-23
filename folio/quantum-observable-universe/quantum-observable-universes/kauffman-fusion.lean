import MathlibExt.QuantumSL2.KauffmanSquare

/-!
# The endomorphisms of two strands for a crossing spanned by the identity and the cup-cap

LaTeX label: `thm:kauffman-fusion`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **Two strands.** Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `b`
be a basis of `F X` with two elements, and let `X` have a coform and a form that satisfy one snake identity. Let `δ` be the
image of the loop `coev ≫ ev`, let the image of the braiding of `X` be `a + s (form ≫ coform)`, and let `δ (δ² - 4)` not be a
zero divisor.

1. The image of every endomorphism of `X ⊗ X` is a combination of the identity and the image of `ev ≫ coev`, in exactly one
   way.
2. If the category and `F` are `R`-linear and `F` is injective on the endomorphisms of `X ⊗ X`, then every endomorphism of
   `X ⊗ X` is a combination of the identity and `ev ≫ coev`, in exactly one way.
3. If also `coev ≫ ev = δ • 𝟙` and `δ` is a unit, then `End (X ⊗ X)` is isomorphic to `R × R`, and `ev ≫ coev` corresponds to
   `(δ, 0)`. -/
theorem kauffman_fusion {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv)
    (δ : R) (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (a s : R)
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev))
    (h4 : δ * (δ ^ 2 - 4) ∈ nonZeroDivisors R) :
    (∀ f : X ⊗ X ⟶ X ⊗ X, ∃! p : R × R, fibreEnd F X f = p.1 • 𝟙 _ + p.2 • fibreEnd F X (ev ≫ coev)) ∧
    ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R],
      (∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) →
      (∀ f : X ⊗ X ⟶ X ⊗ X, ∃! p : R × R, f = p.1 • 𝟙 _ + p.2 • (ev ≫ coev)) ∧
      (IsUnit δ → coev ≫ ev = δ • 𝟙 (𝟙_ C) →
        ∃ φ : End (X ⊗ X) ≃ₐ[R] R × R, φ (ev ≫ coev : X ⊗ X ⟶ X ⊗ X) = (δ, 0)) := by
  refine ⟨existsUnique_fibreEnd_eq F X b coev ev h hc hδ h4, fun hF =>
    ⟨existsUnique_eq_smul_add_cupCap F X b coev ev h hc hδ h4 hF, ?_⟩⟩
  rintro ⟨d, rfl⟩ hd
  exact exists_algEquiv_prod_of_braiding F X b coev ev h hc hd (mul_mem_nonZeroDivisors.1 h4).2 hF

end QOU.QuantumObservableUniverses
