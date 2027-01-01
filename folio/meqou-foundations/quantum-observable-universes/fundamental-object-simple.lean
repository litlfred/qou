import MathlibExt.QuantumSL2.SimpleEnd

/-!
# The fundamental object is simple

LaTeX label: `thm:fundamental-object-simple`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **The fundamental object is simple.** Let `F` be a monoidal functor from a braided category to the modules over a
commutative ring `R`, let `b` be a basis of `F X` with two elements for which the image of the braiding of `X` is
`r • braidingEnd b q` for units `q` and `r`, and let `q² - 1` not be a zero divisor.

1. The image of every endomorphism of `X` is a scalar, for exactly one scalar.
2. If the category and `F` are `R`-linear and `F` is injective on the endomorphisms of `X`, then every endomorphism of `X`
   is a scalar, for exactly one scalar. -/
theorem fundamental_object_simple {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) (q r : Rˣ)
    (hc : (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) :
    (∀ f : X ⟶ X, ∃! s : R, (F.map f).hom = s • (1 : Module.End R (F.obj X))) ∧
    ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R], (∀ f g : X ⟶ X, F.map f = F.map g → f = g) →
      ∀ f : X ⟶ X, ∃! s : R, f = s • 𝟙 X :=
  ⟨exists_map_eq_smul F X b hc h2, fun hF => existsUnique_eq_smul_id F X b hc h2 hF⟩

end QOU.QuantumObservableUniverses
