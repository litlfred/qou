import MathlibExt.QuantumSL2.StrandTower

/-!
# Every map between fundamental strands is planar

LaTeX label: `thm:strands-are-planar`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **Every map between fundamental strands is planar.** Let `F` be a monoidal functor from a braided category to the modules
over a commutative ring `R`, let `b` be a basis of `F X` with two elements for which the image of the braiding of `X` is
`r • braidingEnd b q` for units `q` and `r`, and let `q² - 1` not be a zero divisor.

1. Let `m + n = 2l`, and let `q²ʲ - 1` not be a zero divisor for `j ≥ 2` with `2j ≤ l + 1`. Then the image of every map from `m` to `n` factors
   `X` is a planar map: a linear combination of composites of `1 ⊗ cup ⊗ 1` and `1 ⊗ cap ⊗ 1`.
2. If also the category and `F` are `R`-linear, `F` is injective on the maps from `m` to `n` factors `X`, and `coev`, `ev` satisfy
   a snake identity, then every map from `m` to `n` factors `X` is a linear combination of composites of `1 ⊗ coev ⊗ 1` and
   `1 ⊗ ev ⊗ 1`.
3. If `m + n` is odd and `qʲ - 1` is not a zero divisor for every odd `j ≥ 3` with `3j ≤ m + n + 2`, the image of every map from `m` to `n` factors
   `X` is zero. -/
theorem strands_are_planar {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X)) (q r : Rˣ)
    (hc : (fibreEnd F X (β_ X X).hom).hom = (r : R) • braidingEnd b q) (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (m n : ℕ) :
    (∀ l : ℕ, m + n = 2 * l → (∀ j : ℕ, 2 ≤ j → 2 * j ≤ l + 1 → (q : R) ^ (2 * j) - 1 ∈ nonZeroDivisors R) →
      (∀ f : strands X m ⟶ strands X n, (strandTower b).Planar q (strandMap F X f).hom) ∧
      ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R],
        (∀ f g : strands X m ⟶ strands X n, F.map f = F.map g → f = g) →
        ∀ (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C),
          coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv →
          ∀ f : strands X m ⟶ strands X n, PlanarHom R coev ev f) ∧
    ((m + n) % 2 = 1 → (∀ j : ℕ, j % 2 = 1 → 3 ≤ j → 3 * j ≤ m + n + 2 → (q : R) ^ j - 1 ∈ nonZeroDivisors R) →
      ∀ f : strands X m ⟶ strands X n, strandMap F X f = 0) := by
  have hc' : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q := by
    rw [← endCoeff_braidingEnd b, ← endCoeff_smul, ← hc]
    funext x y
    rw [endCoeff, ← Module.Basis.tensorProduct_apply]
    rfl
  exact ⟨fun l hl hq => ⟨planar_strandMap F X b hc' h2 hl hq, fun hF coev ev h =>
    planarHom_of_braiding F b hc' h2 coev ev h hl hq hF⟩, strandMap_eq_zero F X b hc' h2⟩

end QOU.QuantumObservableUniverses
