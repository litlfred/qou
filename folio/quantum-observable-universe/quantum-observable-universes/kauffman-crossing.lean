import MathlibExt.QuantumSL2.KauffmanCrossing

/-!
# A crossing spanned by the identity and the cup-cap

LaTeX label: `thm:kauffman-crossing`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **The Kauffman crossing.** Let `F` be a monoidal functor from a braided category to the modules over a commutative ring
`R`, let `b` be a basis of `F X` with two elements, and let `X` have a coform and a form that satisfy one snake identity. Let
`δ` be the image of the loop `coev ≫ ev`.

1. If the image of the braiding of `X` is `a + s (form ≫ coform)`, then `a s = 1` and `δ = -(a² + s²)`, so `a²` is a root
   of `x² + δ x + 1`.
2. If also `δ² - 4` is not a zero divisor, then the image of every endomorphism of `X` is a scalar, for exactly one scalar.
   If the category and `F` are `R`-linear and `F` is injective on the endomorphisms of `X`, then every endomorphism of `X`
   is a scalar, for exactly one scalar.
3. If the image of the braiding of `X` is `r • braidingEnd b q` for units `q` and `r`, and `q² - 1` is not a zero divisor,
   then it is `r q + r (form ≫ coform)`. -/
theorem kauffman_crossing {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv)
    (δ : R) (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) :
    (∀ a s : R, fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev) →
      (a * s = 1 ∧ δ = -(a ^ 2 + s ^ 2) ∧ (a ^ 2) ^ 2 + δ * a ^ 2 + 1 = 0) ∧
      (δ ^ 2 - 4 ∈ nonZeroDivisors R →
        (∀ f : X ⟶ X, ∃! t : R, (F.map f).hom = t • (1 : Module.End R (F.obj X))) ∧
        ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R], (∀ f g : X ⟶ X, F.map f = F.map g → f = g) →
          ∀ f : X ⟶ X, ∃! t : R, f = t • 𝟙 X)) ∧
    ∀ q r : Rˣ, (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q → (q : R) ^ 2 - 1 ∈ nonZeroDivisors R →
      fibreEnd F X (β_ X X).hom = ((r : R) * q) • 𝟙 _ + (r : R) • fibreEnd F X (ev ≫ coev) := by
  rw [← fibreForm_comp_fibreCoform]
  refine ⟨fun a s hc => ?_, fun q r hc h2 => ?_⟩
  · obtain ⟨h1, h3⟩ := mul_eq_one_of_braiding F X b coev ev h hc
    have hd : δ = -(a ^ 2 + s ^ 2) := by
      have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
      rw [← h5 δ, ← hδ, h3, h5]
    refine ⟨⟨h1, hd, by rw [hd]; linear_combination -(a * s + 1) * h1⟩, fun h4 => ?_⟩
    have key := existsUnique_map_eq_smul_of_braiding F X b coev ev h hc hδ h4
    exact ⟨key, fun hF f => existsUnique_eq_smul_id_of_map F X hF (key f)⟩
  · refine fibreEnd_braiding_eq F X coev ev h (b := b) ?_ h2
    rw [← endCoeff_braidingEnd b, ← endCoeff_smul, ← hc]
    funext x y
    rw [endCoeff, ← Module.Basis.tensorProduct_apply]
    rfl

end QOU.QuantumObservableUniverses
