import HeckeTemperleyLieb.KaroubiTLEquivalence
import HeckeTemperleyLieb.TLRectFibreStrands
import MathlibExt.QuantumSL2.CrossingFromLoop
import MathlibExt.QuantumSL2.StrandBasis
import QOU.MassTheory.BridgeALoopValue

/-!
# The noncrossing diagrams are a basis of the maps between strands

LaTeX label: `thm:maps-between-strands-basis`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2 Polynomial

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- There are `catalan l` noncrossing diagrams that join `n + m = 2l` ends in pairs, and none if `n + m` is odd. -/
theorem card_noncrossing_diagrams (n m : ℕ) :
    (∀ l : ℕ, n + m = 2 * l → Fintype.card (Arc (n + m) 0) = catalan l) ∧ ((n + m) % 2 = 1 → IsEmpty (Arc (n + m) 0)) :=
  ⟨fun l h => h ▸ Arc.card_eq_catalan l, fun h => Arc.isEmpty_of_odd (by omega)⟩

/-- **The noncrossing diagrams are independent.** Let `F` be a monoidal functor from a monoidal category to the modules over a
commutative ring `R`, let `b` be a basis of `F X` with two elements, and let a coform and a form on `X` satisfy one snake
identity. Then the images of the noncrossing diagrams from `n` to `m` factors `X` are linearly independent. -/
theorem noncrossing_diagrams_independent {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) (n m : ℕ) :
    LinearIndependent R fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom :=
  linearIndependent_diagramHom F b coev ev h n m

/-- **The noncrossing diagrams span the maps between strands.** Let also the category be braided, let the image of the form be an
eigenvector of the image of the braiding of `X`, and let `δ² - 4` not be a zero divisor for the loop value `δ`.

1. Let `n + m = 2l`, and let `Sⱼ₊₁(δ)` not be a zero divisor for `j ≥ 0` with `2 (j + 2) ≤ l + 1`. Then the image of every map
   from `n` to `m` factors `X` is a combination of the images of the noncrossing diagrams.
2. If also the category and `F` are `R`-linear and `F` is injective on the maps from `n` to `m` factors `X`, then the noncrossing
   diagrams are a basis of these maps.
3. If `n + m` is odd, and `Sⱼ₊₁(δ) - Sⱼ(δ)` is not a zero divisor for `j ≥ 0` with `3 (2 j + 3) ≤ n + m + 2`, the image of every map
   from `n` to `m` factors `X` is zero. -/
theorem maps_between_strands_basis {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv)
    (δ : R) (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _)
    (l : R) (hl : F.map ((β_ X X).hom ≫ ev) = l • F.map ev) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) (n m : ℕ) :
    (∀ l : ℕ, n + m = 2 * l →
      (∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval δ ∈ nonZeroDivisors R) →
      (∀ f : strands X n ⟶ strands X m, (strandMap F X f).hom ∈
        Submodule.span R (Set.range fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom)) ∧
      ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R],
        (∀ f g : strands X n ⟶ strands X m, F.map f = F.map g → f = g) →
        ∃ B : Module.Basis (Arc (n + m) 0) R (strands X n ⟶ strands X m),
          ∀ D, B D = diagramHom coev ev n m (n + m) rfl D) ∧
    ((n + m) % 2 = 1 →
      (∀ j : ℕ, 3 * (2 * j + 3) ≤ n + m + 2 →
        (Chebyshev.S R (j + 1)).eval δ - (Chebyshev.S R j).eval δ ∈ nonZeroDivisors R) →
      ∀ f : strands X n ⟶ strands X m, strandMap F X f = 0) := by
  have h' : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X := by
    rw [reassoc_of% h]; simp
  have he : fibreForm F X ((β_ X X).hom ≫ ev) = l • fibreForm F X ev := by
    simp only [fibreForm, hl, Linear.smul_comp, Linear.comp_smul]
  have h5 : (δ • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = δ := mul_one δ
  obtain ⟨a, s, -, hc⟩ := exists_fibreEnd_braiding_eq F X b coev ev h' he (by rw [hδ, h5]; exact h4)
  exact ⟨fun l hl hS => ⟨mem_span_diagramHom F b coev ev h hc hδ h4 hl hS,
    fun hF => exists_basis_diagramHom F b coev ev h hc hδ h4 hl hS hF⟩,
    fun hl hS => strandMap_eq_zero_of_odd F b coev ev h hc hδ h4 hl hS⟩

open MassTheory.BridgeALoopValue MassTheory.BridgeAHeckePremise in
/-- **In a quantum observable universe.** Let `Q` be a two-strand chiral quantum observable universe over a commutative ring `R`
whose fundamental object has a free fibre of finite rank, and let `δ² - 4` not be a zero divisor for its loop value `δ`. Under
the conditions on `δ` of `maps_between_strands_basis`, the maps from `n` to `m` fundamental strands have the noncrossing
diagrams as a basis if `n + m = 2l`, so that they are free of rank `catalan l`, and they are zero if `n + m` is odd. -/
theorem maps_between_fundamental_strands {R : Type u} [CommRing R] (Q : QuantumObservableUniverse.{u₁, v₁, u} R)
    (hχ : Q.TwoStrandChiral) {r : ℕ}
    (b : letI := Q.catInst; Module.Basis (Fin r) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) (n m : ℕ) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    (∀ l : ℕ, n + m = 2 * l →
      (∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval Q.loopScalar ∈ nonZeroDivisors R) →
      (∃ B : Module.Basis (Arc (n + m) 0) R (strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m),
        ∀ D, B D = diagramHom Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom) n m (n + m) rfl D) ∧
      Nonempty (Module.Basis (Fin (catalan l)) R (strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m))) ∧
    ((n + m) % 2 = 1 →
      (∀ j : ℕ, 3 * (2 * j + 3) ≤ n + m + 2 →
        (Chebyshev.S R (j + 1)).eval Q.loopScalar - (Chebyshev.S R j).eval Q.loopScalar ∈ nonZeroDivisors R) →
      ∀ f : strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m, f = 0) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  have h : Q.coform ▷ Q.fundamentalObj ≫ (α_ _ _ _).hom ≫ Q.fundamentalObj ◁ (Q.exteriorSquareProj ≫ Q.volumeIso.hom) =
      (λ_ Q.fundamentalObj).hom ≫ (ρ_ Q.fundamentalObj).inv := by
    have h0 := Q.coform_snake_left
    rw [Iso.inv_comp_eq, Category.comp_id] at h0
    rw [← h0]; simp
  have hδ : ε Q.fibreFunctor ≫ Q.fibreFunctor.map (Q.coform ≫ Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ η Q.fibreFunctor =
      Q.loopScalar • 𝟙 _ := by
    apply ModuleCat.hom_ext
    refine LinearMap.ext_ring ?_
    exact (mul_one Q.loopScalar).symm
  obtain ⟨x, y, hxy, hs⟩ := crossingInSpan_of_loopScalar Q hχ b h4
  have hc : fibreEnd Q.fibreFunctor Q.fundamentalObj (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ +
      y • (fibreForm Q.fibreFunctor Q.fundamentalObj (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫
        fibreCoform Q.fibreFunctor Q.fundamentalObj Q.coform) := by
    rw [fibreForm_comp_fibreCoform, hs]
    simp only [fibreEnd, Functor.map_add, Functor.map_smul, CategoryTheory.Functor.map_id, Preadditive.add_comp,
      Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Functor.Monoidal.μ_δ]
  refine ⟨fun l hl hS => ?_, fun hl hS f => ?_⟩
  · obtain ⟨B, hB⟩ := exists_basis_diagramHom Q.fibreFunctor b Q.coform _ h hc hδ h4 hl hS
      fun f g h => Q.fibreFunctor.map_injective h
    exact ⟨⟨B, hB⟩, ⟨B.reindex (Fintype.equivFinOfCardEq ((card_noncrossing_diagrams n m).1 l hl))⟩⟩
  · have h0 := strandMap_eq_zero_of_odd Q.fibreFunctor b Q.coform _ h hc hδ h4 hl hS f
    refine Q.fibreFunctor.map_injective ?_
    have := congrArg (fun t => (strandsIso Q.fibreFunctor Q.fundamentalObj n).hom ≫ t ≫
      (strandsIso Q.fibreFunctor Q.fundamentalObj m).inv) h0
    simpa [strandMap] using this

open HeckeTemperleyLieb.TLRect HeckeTemperleyLieb.TLRectFibre in
/-- **The hypotheses can be met.** Let `A` be a unit with `A⁴ - 1` not a zero divisor, and `δ = -(A² + A⁻²)`. The object with one
strand of the Temperley–Lieb category, with the Kauffman crossing and the functor `strandFibre` to the modules, satisfies all
hypotheses of `maps_between_strands_basis` on the category, the form and `δ² - 4`. -/
theorem maps_between_strands_basis_example {K : Type u} [CommRing K] (A : Kˣ) (hA : (A : K) ^ 4 - 1 ∈ nonZeroDivisors K) {δ : K}
    (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    letI := kaufBraided A hδ
    Nonempty (Module.Basis (Fin 2) K ((strandFibre A hδ).obj (obj δ 1))) ∧
      (η_ (obj δ 1) (obj δ 1)) ▷ obj δ 1 ≫ (α_ _ _ _).hom ≫ obj δ 1 ◁ (ε_ (obj δ 1) (obj δ 1)) =
        (λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv ∧
      ε (strandFibre A hδ) ≫ (strandFibre A hδ).map ((η_ (obj δ 1) (obj δ 1)) ≫ (ε_ (obj δ 1) (obj δ 1))) ≫ η (strandFibre A hδ) =
        δ • 𝟙 _ ∧
      (strandFibre A hδ).map ((β_ (obj δ 1) (obj δ 1)).hom ≫ (ε_ (obj δ 1) (obj δ 1))) =
        (-((A⁻¹ : Kˣ) : K) ^ 3) • (strandFibre A hδ).map (ε_ (obj δ 1) (obj δ 1)) ∧
      δ ^ 2 - 4 ∈ nonZeroDivisors K ∧ (strandFibre A hδ).Additive ∧ (strandFibre A hδ).Linear K ∧ (strandFibre A hδ).Faithful := by
  letI := kaufBraided A hδ
  obtain ⟨h1, h2, h3⟩ := strandFibre_hypotheses A hδ
  have hi : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  refine ⟨⟨strandBasis A hδ⟩, h1, ?_, ?_, ?_, inferInstance, inferInstance, inferInstance⟩
  · rw [h2, Functor.map_smul, CategoryTheory.Functor.map_id, Linear.smul_comp, Category.id_comp, Linear.comp_smul,
      Functor.Monoidal.ε_η]
  · rw [h3, Functor.map_smul]
  · rw [show δ ^ 2 - 4 = ((A⁻¹ : Kˣ) : K) ^ 4 * (((A : K) ^ 4 - 1) * ((A : K) ^ 4 - 1)) by
      rw [hδ]
      have e : (A : K) ^ 4 * ((A⁻¹ : Kˣ) : K) ^ 4 = 1 := by rw [← mul_pow, hi, one_pow]
      linear_combination (2 * ((A : K) * ((A⁻¹ : Kˣ) : K)) + 2) * hi - ((A : K) ^ 4 - 2) * e]
    exact mul_mem ((A⁻¹).isUnit.pow 4).mem_nonZeroDivisors (mul_mem hA hA)

open MassTheory.BridgeALoopValue MassTheory.BridgeAHeckePremise in
/-- **Maps between strands**, every item of `prop:maps-between-strands-basis`: the number of noncrossing
diagrams, their independence (item 1), the basis for an even and the vanishing for an odd number of ends (items 2 and 3),
and the same in a quantum observable universe (item 4). -/
theorem maps_between_strands_items :
    (∀ (n m : ℕ),
    (∀ l : ℕ, n + m = 2 * l → Fintype.card (Arc (n + m) 0) = catalan l) ∧ ((n + m) % 2 = 1 → IsEmpty (Arc (n + m) 0))) ∧
    (∀ {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) (n m : ℕ),
    LinearIndependent R fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom) ∧
    (∀ {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv)
    (δ : R) (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _)
    (l : R) (hl : F.map ((β_ X X).hom ≫ ev) = l • F.map ev) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) (n m : ℕ),
    (∀ l : ℕ, n + m = 2 * l →
      (∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval δ ∈ nonZeroDivisors R) →
      (∀ f : strands X n ⟶ strands X m, (strandMap F X f).hom ∈
        Submodule.span R (Set.range fun D => (strandMap F X (diagramHom coev ev n m (n + m) rfl D)).hom)) ∧
      ∀ [Preadditive C] [Linear R C] [F.Additive] [F.Linear R],
        (∀ f g : strands X n ⟶ strands X m, F.map f = F.map g → f = g) →
        ∃ B : Module.Basis (Arc (n + m) 0) R (strands X n ⟶ strands X m),
          ∀ D, B D = diagramHom coev ev n m (n + m) rfl D) ∧
    ((n + m) % 2 = 1 →
      (∀ j : ℕ, 3 * (2 * j + 3) ≤ n + m + 2 →
        (Chebyshev.S R (j + 1)).eval δ - (Chebyshev.S R j).eval δ ∈ nonZeroDivisors R) →
      ∀ f : strands X n ⟶ strands X m, strandMap F X f = 0)) ∧
    (∀ {R : Type u} [CommRing R] (Q : QuantumObservableUniverse.{u₁, v₁, u} R)
    (hχ : Q.TwoStrandChiral) {r : ℕ}
    (b : letI := Q.catInst; Module.Basis (Fin r) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) (n m : ℕ),
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    (∀ l : ℕ, n + m = 2 * l →
      (∀ j : ℕ, 2 * (j + 2) ≤ l + 1 → (Chebyshev.S R (j + 1)).eval Q.loopScalar ∈ nonZeroDivisors R) →
      (∃ B : Module.Basis (Arc (n + m) 0) R (strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m),
        ∀ D, B D = diagramHom Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom) n m (n + m) rfl D) ∧
      Nonempty (Module.Basis (Fin (catalan l)) R (strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m))) ∧
    ((n + m) % 2 = 1 →
      (∀ j : ℕ, 3 * (2 * j + 3) ≤ n + m + 2 →
        (Chebyshev.S R (j + 1)).eval Q.loopScalar - (Chebyshev.S R j).eval Q.loopScalar ∈ nonZeroDivisors R) →
      ∀ f : strands Q.fundamentalObj n ⟶ strands Q.fundamentalObj m, f = 0)) :=
  ⟨@card_noncrossing_diagrams, @noncrossing_diagrams_independent, @maps_between_strands_basis, @maps_between_fundamental_strands⟩

end QOU.QuantumObservableUniverses
