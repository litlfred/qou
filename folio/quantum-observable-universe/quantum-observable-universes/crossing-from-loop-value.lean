import MathlibExt.QuantumSL2.CrossingFromLoop
import MathlibExt.QuantumSL2.KauffmanSquare
import QOU.Core.WeightCategoryTwistedForm
import QOU.MassTheory.BridgeALoopValue

/-!
# The loop value forces the crossing

LaTeX label: `thm:crossing-from-loop-value`
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **The loop value forces the crossing.** Let `F` be a monoidal functor from a braided category to the modules over a
commutative ring `R`, let `b` be a basis of `F X` with two elements, and let `X` have a coform and a form that satisfy one snake
identity. Let `δ` be the image of the loop `coev ≫ ev`, let the image of the form be an eigenvector of the image of the
braiding, with eigenvalue `l`, and let `δ² - 4` not be a zero divisor. Then the image of the braiding is `a + s (form ≫ coform)`
for exactly one pair `(a, s)`, and `a s = 1`, `δ = -(a² + s²)` and `l = -s³`. -/
theorem crossing_from_loop_value {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
    [BraidedCategory C] (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))
    (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv)
    (δ : R) (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _)
    (l : R) (hl : F.map ((β_ X X).hom ≫ ev) = l • F.map ev) (h4 : δ ^ 2 - 4 ∈ nonZeroDivisors R) :
    (∃! p : R × R, fibreEnd F X (β_ X X).hom = p.1 • 𝟙 _ + p.2 • fibreEnd F X (ev ≫ coev)) ∧
      ∀ a s : R, fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev) →
        a * s = 1 ∧ δ = -(a ^ 2 + s ^ 2) ∧ l = -s ^ 3 := by
  have h' : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X := by
    rw [reassoc_of% h]; simp
  have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
  have he : fibreForm F X ((β_ X X).hom ≫ ev) = l • fibreForm F X ev := by
    simp only [fibreForm, hl, Linear.smul_comp, Linear.comp_smul]
  obtain ⟨a, s, -, hc⟩ := exists_fibreEnd_braiding_eq F X b coev ev h' he (by rw [hδ, h5]; exact h4)
  refine ⟨existsUnique_fibreEnd_eq F X b coev ev h (fibreForm_comp_fibreCoform F X coev ev ▸ hc) hδ h4 (β_ X X).hom, fun a s hc => ?_⟩
  rw [← fibreForm_comp_fibreCoform] at hc
  obtain ⟨h1, h3⟩ := mul_eq_one_of_braiding F X b coev ev h hc
  have hd : δ = -(a ^ 2 + s ^ 2) := by rw [← h5 δ, ← hδ, h3, h5]
  refine ⟨h1, hd, ?_⟩
  have h6 : fibreForm F X ((β_ X X).hom ≫ ev) = fibreEnd F X (β_ X X).hom ≫ fibreForm F X ev := by
    simp [fibreForm, fibreEnd]
  have h7 : fibreCoform F X coev ≫ fibreForm F X ev = δ • 𝟙 _ := by
    rw [← hδ]; simp [fibreCoform, fibreForm]
  have h8 : l • fibreForm F X ev = (a + s * δ) • fibreForm F X ev := by
    rw [← he, h6, hc, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp, Category.assoc, h7,
      Linear.comp_smul, Category.comp_id, smul_smul, add_smul]
  rw [eq_of_smul_fibreForm_eq F X b coev ev h' h8, hd]
  linear_combination -a * h1

open MassTheory.BridgeALoopValue MassTheory.BridgeAHeckePremise in
/-- **In a quantum observable universe.** Let `Q` be a two-strand chiral quantum observable universe over a commutative ring `R`
whose fundamental object has a free fibre of finite rank, let `δ` be its loop value and `s` its twist, and let `δ² - 4` not be a
zero divisor. Then there is exactly one `a` with `a a' = 1` and `β = a + a' (ev ≫ coev)` for some `a'`, and `s = a³`. Every
endomorphism of the fundamental object is a scalar, and every endomorphism of its square is a combination of the identity and the
cup-cap, in exactly one way. -/
theorem crossing_of_quantumObservableUniverse {R : Type u} [CommRing R] (Q : QuantumObservableUniverse.{u₁, v₁, u} R)
    (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Module.Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.braidedInst
    let e : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj :=
      (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform
    (∃! p : R × R, (β_ Q.fundamentalObj Q.fundamentalObj).hom = p.1 • 𝟙 _ + p.2 • e) ∧
      (∀ x y : R, (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • e →
        x * y = 1 ∧ Q.loopScalar = -(x ^ 2 + y ^ 2) ∧ Q.twistScalar = x ^ 3) ∧
      (∀ f : Q.fundamentalObj ⟶ Q.fundamentalObj, ∃! t : R, f = t • 𝟙 _) ∧
      ∀ f : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj,
        ∃! p : R × R, f = p.1 • 𝟙 _ + p.2 • e := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  intro e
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
  have hE : ∀ x y : R, (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • e →
      fibreEnd Q.fibreFunctor Q.fundamentalObj (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ +
        y • fibreEnd Q.fibreFunctor Q.fundamentalObj ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform) := by
    intro x y hc
    rw [hc]
    simp only [e, fibreEnd, Functor.map_add, Functor.map_smul, CategoryTheory.Functor.map_id, Preadditive.add_comp,
      Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Functor.Monoidal.μ_δ]
  obtain ⟨x, y, hxy, hs⟩ := crossingInSpan_of_loopScalar Q hχ b h4
  have hinj : ∀ f g : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj,
      Q.fibreFunctor.map f = Q.fibreFunctor.map g → f = g := fun f g => Q.fibreFunctor.map_injective.eq_iff.1 ∘ id
  have hsq := existsUnique_eq_smul_add_cupCap Q.fibreFunctor Q.fundamentalObj b Q.coform _ h (hE x y hs) hδ h4 hinj
  refine ⟨hsq _, fun x y hc => ?_, ?_, hsq⟩
  · have hc' := hE x y hc
    rw [← fibreForm_comp_fibreCoform] at hc'
    obtain ⟨h1, h2⟩ := mul_eq_one_of_braiding Q.fibreFunctor Q.fundamentalObj b Q.coform _ h hc'
    have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
    exact ⟨h1, by rw [← h5 Q.loopScalar, ← hδ, h2, h5], Q.twistScalar_eq_cube hχ b (heckeCrossing_of_span Q hc)⟩
  · have hc' := hE x y hs
    rw [← fibreForm_comp_fibreCoform] at hc'
    exact fun f => existsUnique_eq_smul_id_of_map Q.fibreFunctor Q.fundamentalObj
      (fun f g h => Q.fibreFunctor.map_injective h)
      (existsUnique_map_eq_smul_of_braiding Q.fibreFunctor Q.fundamentalObj b Q.coform _ h hc' hδ h4 f)

/-- **The two hypotheses are needed.** Let `q` and `t` be units of `R` with `q⁴ ≠ 1`. In the category of weight modules, with the
braiding `q ^ (weight pairing)`, the object `objVf q` of fibre rank two has a coform and a form with a snake identity and the loop
value `-(t + t⁻¹)`, and the image of the braiding is not a combination of the identity and the image of the cup-cap. The image of
the form is an eigenvector of the image of the braiding iff `t² = 1`. -/
theorem crossing_from_loop_value_needed {R : Type u} [CommRing R] (q t : Rˣ) (h4 : (q : R) ^ 4 ≠ 1) :
    letI X : QFaithfulWitness.CartanCat R q := QFaithfulWitness.objVf q
    letI F := QFaithfulWitness.CartanCat.fibreFunctorC R q
    ∃ (coev : 𝟙_ _ ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ _),
      coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv ∧
      ε F ≫ F.map (coev ≫ ev) ≫ η F = (-((t : R) + ↑t⁻¹)) • 𝟙 _ ∧
      ((∃ l : R, F.map ((β_ X X).hom ≫ ev) = l • F.map ev) ↔ (t : R) ^ 2 = 1) ∧
      ∀ a s : R, fibreEnd F X (β_ X X).hom ≠ a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev) :=
  ⟨QFaithfulWitness.twistedCoform q t, QFaithfulWitness.twistedForm q t, QFaithfulWitness.twisted_snake_left q t,
    QFaithfulWitness.twisted_loop q t, QFaithfulWitness.twistedForm_eigen_iff q t, QFaithfulWitness.braiding_not_span q h4 t⟩

end QOU.QuantumObservableUniverses
