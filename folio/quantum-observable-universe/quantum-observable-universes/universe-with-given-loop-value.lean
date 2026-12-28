import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.StrandUniverse
import QOU.Core.StrandModel
import QOU.Core.GroupAlgebraObservableUniverse
import HeckeTemperleyLieb.TLRectStrandSummand

/-!
# A quantum observable universe with the loop value of any unit

LaTeX label: `thm:universe-with-given-loop-value`

The theorem of the page is `model_with_given_loop_value`, about models whose Hopf–Haar object has an invariant integral
(`AchiralQOUModel`: all conditions of a quantum observable universe but the two-strand chirality, which is its item 3), and its
example is `rational_model`. The theorems before them are the same statements for universes of finite rank with a Frobenius form
(`QuantumObservableUniverse`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt MathlibExt.LinTensor
open QOU.HeckeTemperleyLieb.TLRect QOU.StrandUniverse

namespace QOU.QuantumObservableUniverses

universe u v w

variable {R : Type w} [CommRing R]

/-- The quantum observable universe obtained from `Q` and a unit `a`: its category is the tensor product of the Temperley–Lieb
category with loop value `-(a² + a⁻²)` and the category of `Q`, its fundamental object is one strand, and its Hopf–Haar object and
its adjoint object are those of `Q`. -/
noncomputable def universeOfUnit (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    QuantumObservableUniverse.{u, max w v, w} R := extendQ (strandTL a) Q

/-- **A universe with the loop value of any unit.** Let `Q` be a quantum observable universe over a nonzero commutative ring `R`,
let `a` be a unit of `R`, and let `P` be the universe of `a` and `Q`.

1. The loop value of `P` is `-(a² + a⁻²)`, and its twist scalar is `a³`.
2. The module of the fundamental object of `P` has a basis with two elements.
3. The two crossings of the fundamental object of `P` differ exactly if `a² ≠ 1`.
4. For the loop value `δ`, the element `δ² - 4` is not a zero divisor exactly if `a⁴ - 1` is not one. -/
theorem universe_with_given_loop_value [Nontrivial R] (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    let P := universeOfUnit a Q
    (P.loopScalar = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) ∧ P.twistScalar = (a : R) ^ 3) ∧
    (letI := P.catInst; Nonempty (Module.Basis (Fin 2) R (P.fibreFunctor.obj P.fundamentalObj))) ∧
    (P.TwoStrandChiral ↔ (a : R) ^ 2 ≠ 1) ∧
    (P.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R ↔ (a : R) ^ 4 - 1 ∈ nonZeroDivisors R) := by
  have hl := loopScalar_strandTL a Q
  refine ⟨⟨hl, rfl⟩, ?_, chiral_strandTL_iff a Q, ?_⟩
  · letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.fibreMonoidal
    letI := Q.fibreAdditive; letI := Q.fibreLinear
    haveI := Q.fibreFaithful
    haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
    haveI := monoidalLinearOfFaithful (R := R) Q.fibreFunctor
    exact ⟨(strandTL a).strandBasis Q.C Q.fibreFunctor⟩
  · change (extendQ (strandTL a) Q).loopScalar ^ 2 - 4 ∈ _ ↔ _
    rw [hl]
    exact loop_nonZeroDivisor_iff a

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- **The category of `Q` is contained in the new category.** The object `X` goes to the pair of the empty diagram and `X`. This
is a bijection on morphisms, it sends the Hopf–Haar object and the adjoint object of `Q` to those of the new universe, and the
double crossing of every such object with the fundamental object is the identity. -/
theorem old_objects (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    let P := universeOfUnit a Q
    ∃ (J : Q.C → P.C) (m : ∀ X Y : Q.C, (X ⟶ Y) ≃ (J X ⟶ J Y)),
      (∀ X, m X X (𝟙 X) = 𝟙 (J X)) ∧ (∀ (X Y Z : Q.C) (f : X ⟶ Y) (g : Y ⟶ Z), m X Z (f ≫ g) = m X Y f ≫ m Y Z g) ∧
      J Q.frobHopf.obj = P.frobHopf.obj ∧ J Q.adjointObj = P.adjointObj ∧
      ∀ X, (β_ P.fundamentalObj (J X)).hom ≫ (β_ (J X) P.fundamentalObj).hom = 𝟙 _ := by
  letI := (strandTL a).cat; letI := (strandTL a).pre; letI := (strandTL a).lin; letI := (strandTL a).mon
  letI := (strandTL a).monPre; letI := (strandTL a).monLin; letI := (strandTL a).braided
  haveI := Q.fibreFaithful
  letI := Q.fibreMonoidal; letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI := monoidalLinearOfFaithful (R := R) Q.fibreFunctor
  refine ⟨fun X => inr R (strandTL a).C X, fun X Y => Equiv.ofBijective (fun g => second (𝟙_ (strandTL a).C) g)
    ⟨pure_injective (strandTL a).scalarUnit, fun f => ?_⟩, fun X => rfl, fun X Y Z f g => ?_, rfl, rfl,
    fun X => (strandTL a).double_braiding_strand Q.C X⟩
  · obtain ⟨g, hg⟩ := exists_pure (strandTL a).scalarUnit f
    exact ⟨g, hg.symm⟩
  · change second _ (f ≫ g) = second _ f ≫ second _ g
    rw [second, second, second, pure_comp, Category.comp_id]

section Items

attribute [local instance] StrandCategory.cat StrandCategory.mon StrandCategory.pre StrandCategory.lin StrandCategory.monPre
  StrandCategory.monLin

/-- The object `X` goes to the pair of the empty diagram and `X`: a functor that is bijective on morphisms, and the double
crossing of every such object with the fundamental object is the identity. -/
theorem old_objects_functor (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    let P := universeOfUnit a Q
    ∃ J : Q.C ⥤ P.C, (∀ X, J.obj X = (⟨𝟙_ (strandTL a).C, X⟩ : LinTensor R (strandTL a).C Q.C)) ∧
      (∀ X Y, Function.Bijective (J.map : (X ⟶ Y) → _)) ∧
      ∀ X, (β_ P.fundamentalObj (J.obj X)).hom ≫ (β_ (J.obj X) P.fundamentalObj).hom = 𝟙 _ := by
  letI := (strandTL a).cat; letI := (strandTL a).pre; letI := (strandTL a).lin; letI := (strandTL a).mon
  letI := (strandTL a).monPre; letI := (strandTL a).monLin; letI := (strandTL a).braided
  haveI := Q.fibreFaithful
  letI := Q.fibreMonoidal; letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI := monoidalLinearOfFaithful (R := R) Q.fibreFunctor
  refine ⟨{ obj := fun X => inr R (strandTL a).C X, map := fun g => second (𝟙_ (strandTL a).C) g, map_id := fun X => rfl,
            map_comp := fun f g => ?_ }, fun X => rfl, fun X Y => ⟨pure_injective (strandTL a).scalarUnit, fun f => ?_⟩,
    fun X => (strandTL a).double_braiding_strand Q.C X⟩
  · change second _ (f ≫ g) = second _ f ≫ second _ g
    rw [second, second, second, pure_comp, Category.comp_id]
  · obtain ⟨g, hg⟩ := exists_pure (strandTL a).scalarUnit f
    exact ⟨g, hg.symm⟩

/-- **A universe with the loop value of any unit**, every item of `thm:universe-with-given-loop-value`, for the universe `P` of
the unit `a` and the universe `Q`. (1) The functor of `P` to the modules is faithful, its Hopf–Haar object and its adjoint
object are the pairs `(0, A)` and `(0, Ad A)`, its fundamental object is the pair `(1, 𝟙)`, and its volume form and its coform
are the cap and the cup. (2) The fibre of the fundamental object has a basis with two elements, the loop value is `-(a² + a⁻²)`,
and the twist is `a³`. (3) The two crossings differ exactly if `a² ≠ 1`. (4) `δ² - 4 = a⁻⁴ (a⁴ - 1)²`, and the one is a zero
divisor exactly if `a⁴ - 1` is. (5) `X ↦ (0, X)` is a functor that is bijective on morphisms, and the double crossing with the
fundamental object is the identity. -/
theorem universe_with_given_loop_value_items [Nontrivial R] (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    let P := universeOfUnit a Q
    (P.C = LinTensor R (strandTL a).C Q.C ∧ P.fibreFunctor.Faithful ∧
      P.frobHopf.obj = (⟨𝟙_ (strandTL a).C, Q.frobHopf.obj⟩ : LinTensor R (strandTL a).C Q.C) ∧
      P.adjointObj = (⟨𝟙_ (strandTL a).C, Q.adjointObj⟩ : LinTensor R (strandTL a).C Q.C) ∧
      P.fundamentalObj = (⟨(strandTL a).V, 𝟙_ Q.C⟩ : LinTensor R (strandTL a).C Q.C) ∧
      P.exteriorSquareProj ≫ P.volumeIso.hom =
        pure (X := P.fundamentalObj ⊗ P.fundamentalObj) (Y := 𝟙_ P.C) (strandTL a).cap (λ_ (𝟙_ Q.C)).hom ∧
      P.coform = pure (X := 𝟙_ P.C) (Y := P.fundamentalObj ⊗ P.fundamentalObj) (strandTL a).cup (λ_ (𝟙_ Q.C)).inv) ∧
    (Nonempty (Module.Basis (Fin 2) R (P.fibreFunctor.obj P.fundamentalObj)) ∧
      P.loopScalar = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) ∧
      BalancedCategory.twist P.fundamentalObj = (a : R) ^ 3 • 𝟙 P.fundamentalObj) ∧
    ((β_ P.fundamentalObj P.fundamentalObj).hom ≠ (β_ P.fundamentalObj P.fundamentalObj).inv ↔ (a : R) ^ 2 ≠ 1) ∧
    (P.loopScalar ^ 2 - 4 = ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 ∧
      (P.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R ↔ (a : R) ^ 4 - 1 ∈ nonZeroDivisors R)) ∧
    ∃ J : Q.C ⥤ P.C, (∀ X, J.obj X = (⟨𝟙_ (strandTL a).C, X⟩ : LinTensor R (strandTL a).C Q.C)) ∧
      (∀ X Y, Function.Bijective (J.map : (X ⟶ Y) → _)) ∧
      ∀ X, (β_ P.fundamentalObj (J.obj X)).hom ≫ (β_ (J.obj X) P.fundamentalObj).hom = 𝟙 _ := by
  intro P
  obtain ⟨⟨h1, h2⟩, h3, h4, h5⟩ := universe_with_given_loop_value a Q
  letI := P.catInst; letI := P.monInst; letI := P.braidedInst; letI := P.balancedInst
  haveI := P.fibreFaithful
  refine ⟨⟨rfl, P.fibreFaithful, rfl, rfl, rfl, Category.comp_id _, rfl⟩, ⟨h3, h1, ?_⟩, ?_, ⟨?_, h5⟩, ?_⟩
  · exact P.twist_fundamental
  · rw [← h4]
    exact not_congr ⟨fun h => congrArg P.fibreFunctor.map h, fun h => P.fibreFunctor.map_injective h⟩
  · rw [h1]; exact loop_sq_sub_four a
  · exact old_objects_functor a Q

end Items

/-- **Example.** Over the rational numbers there is a quantum observable universe with two different crossings and loop value
`-17/4`, so that `δ² - 4 = 225/16` is not a zero divisor. -/
theorem rational_example : ∃ P : QuantumObservableUniverse.{1, 0, 0} ℚ,
    P.TwoStrandChiral ∧ P.loopScalar = -17 / 4 ∧ P.loopScalar ^ 2 - 4 ∈ nonZeroDivisors ℚ := by
  let Q := QFaithfulWitness.qFaithfulQOU ℚ 2 2⁻¹ (by norm_num) (by norm_num) (by norm_num)
    (fun k hk => (one_lt_pow₀ one_lt_two (by omega)).ne')
  obtain ⟨⟨h1, -⟩, -, h3, h4⟩ := universe_with_given_loop_value (Units.mk0 (2 : ℚ) two_ne_zero) Q
  exact ⟨_, h3.2 (by norm_num), h1.trans (by norm_num), h4.2 (mem_nonZeroDivisors_of_ne_zero (by norm_num))⟩

section Model

open QOU.Core.FunctorialModels QOU.StrandModel QOU.GroupAlgebraQuantumUniverse

universe u' v'

attribute [local instance] StrandCategory.cat StrandCategory.mon StrandCategory.pre StrandCategory.lin StrandCategory.monPre
  StrandCategory.monLin StrandCategory.braided StrandCategory.balanced

/-- The model of a quantum observable universe obtained from the model `Q` and a unit `a`: its ring-free category is the product
of the Temperley–Lieb category with loop value `-(a² + a⁻²)` and that of `Q`, its transcribed category is the tensor product of
the Temperley–Lieb category and that of `Q`, its fundamental object is one strand, and its Hopf–Haar object, with the invariant
integral, and its adjoint object are those of `Q`. -/
noncomputable def modelOfUnit (a : Rˣ) (Q : AchiralQOUModel.{u, v, u', v', w} R) :
    AchiralQOUModel.{u, max w v, u', max w v', w} R := extendA (strandTL a) (unitSummand_strandTL a) Q

/-- **A model with the loop value of any unit**, every item of `thm:universe-with-given-loop-value`, for the model `P` of the
unit `a` and the model `Q`; the conditions of a quantum observable universe hold because `P` is an `AchiralQOUModel`.
(1) The objects of the ring-free and of the transcribed category are the pairs, the transcription acts on the second member, the
functor to the modules is faithful, the Hopf–Haar object `(0, A)` has the
structure maps and the integral of `A`, the adjoint object is `(0, Ad A)`, the fundamental
object is `(1, 𝟙)`, and its volume form and its coform are the cap and the cup. (2) The fibre of the fundamental object has a
basis with two elements, the loop is `-(a² + a⁻²)`, and the twist is `a³`. (3) The transcribed crossings differ exactly if
`a² ≠ 1`. (4) `(a² + a⁻²)² - 4 = a⁻⁴ (a⁴ - 1)²`, and the one is a zero divisor exactly if `a⁴ - 1` is. (5) `X ↦ (0, X)` is a
functor that is bijective on morphisms, and the double crossing with the fundamental object is the identity. (6) If the
fibre of the Hopf–Haar object of `Q` is finitely generated, or if that object has a finite-rank truncation, so has that of `P`, and with the constant vacuum presheaf `P` satisfies
the causal condition on every causal prefix lattice. -/
theorem model_with_given_loop_value [Nontrivial R] (a : Rˣ) (Q : AchiralQOUModel.{u, v, u', v', w} R) :
    let P := modelOfUnit a Q
    let δ : R := -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)
    let V : P.D := P.transcribe.obj P.fundamentalSource
    let V₁ : P.D := (⟨(strandTL a).V, 𝟙_ Q.D⟩ : LinTensor R (strandTL a).C Q.D)
    (P.base.C = ((strandTL a).C × Q.base.C) ∧ P.D = LinTensor R (strandTL a).C Q.D ∧
      (∀ Z : (strandTL a).C × Q.base.C,
        P.transcribe.obj Z = (⟨Z.1, Q.transcribe.obj Z.2⟩ : LinTensor R (strandTL a).C Q.D)) ∧
      P.fibre.Faithful ∧
      P.base.hopfHaar = prodHopf Q.base.hopfHaar ∧ P.transcribedHopfHaar = hopf Q.transcribedHopfHaar ∧
      P.base.hopfHaar.obj = (𝟙_ (strandTL a).C, Q.base.hopfHaar.obj) ∧
      P.transcribedHopfHaar.obj = (⟨𝟙_ (strandTL a).C, Q.transcribedHopfHaar.obj⟩ : LinTensor R (strandTL a).C Q.D) ∧
      P.adjointObj = (⟨𝟙_ (strandTL a).C, Q.adjointObj⟩ : LinTensor R (strandTL a).C Q.D) ∧
      P.fundamentalSource = ((strandTL a).V, 𝟙_ Q.base.C) ∧
      ∃ e : V ≅ V₁,
        P.exteriorSquareProj ≫ P.volumeIso.hom =
          (e.hom ⊗ₘ e.hom) ≫ pure (X := V₁ ⊗ V₁) (Y := 𝟙_ P.D) (strandTL a).cap (λ_ (𝟙_ Q.D)).hom ∧
        P.coform = pure (X := 𝟙_ P.D) (Y := V₁ ⊗ V₁) (strandTL a).cup (λ_ (𝟙_ Q.D)).inv ≫ (e.inv ⊗ₘ e.inv)) ∧
    (Nonempty (Module.Basis (Fin 2) R (P.fibre.obj V)) ∧
      P.coform ≫ P.exteriorSquareProj ≫ P.volumeIso.hom = δ • 𝟙 (𝟙_ P.D) ∧
      BalancedCategory.twist V = (a : R) ^ 3 • 𝟙 V) ∧
    (P.compositeFibre.map (β_ P.fundamentalSource P.fundamentalSource).hom ≠
        P.compositeFibre.map (β_ P.fundamentalSource P.fundamentalSource).inv ↔ (a : R) ^ 2 ≠ 1) ∧
    (δ ^ 2 - 4 = ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 ∧
      (δ ^ 2 - 4 ∈ nonZeroDivisors R ↔ (a : R) ^ 4 - 1 ∈ nonZeroDivisors R)) ∧
    (∃ J : Q.D ⥤ P.D, (∀ X, J.obj X = (⟨𝟙_ (strandTL a).C, X⟩ : LinTensor R (strandTL a).C Q.D)) ∧
      (∀ X Y, Function.Bijective (J.map : (X ⟶ Y) → _)) ∧
      ∀ X, (β_ V (J.obj X)).hom ≫ (β_ (J.obj X) V).hom = 𝟙 _) ∧
    (Module.Finite R (Q.fibre.obj Q.transcribedHopfHaar.obj) → Module.Finite R (P.fibre.obj P.transcribedHopfHaar.obj)) ∧
    (Nonempty (PeterWeylFrobeniusTruncation Q.transcribedHopfHaar) →
      Nonempty (PeterWeylFrobeniusTruncation P.transcribedHopfHaar)) ∧
    ∀ (α : Type) [DistribLattice α] [OrderBot α],
      ∃ X : QUModel.CausalChirality.{u, max w v, u', max w v', w, 0, w} P.toQUModel α, X.vac = constVacuum R α δ := by
  intro P δ V V₁
  haveI : (strandTL a).fibre.Faithful := inferInstanceAs (HeckeTemperleyLieb.TLRectFibre.strandFibre a rfl).Faithful
  refine ⟨⟨rfl, rfl, fun Z => rfl, P.fibreFaithful, rfl, rfl, rfl, rfl, rfl, rfl, (str (strandTL a) (unitIso Q.toQUModel)).symm,
      Category.comp_id _, rfl⟩,
    ⟨⟨basisOfIso P.fibre (str (strandTL a) (unitIso Q.toQUModel)) ((strandTL a).strandBasis Q.D Q.fibre)⟩, loop_extendA _ _ Q (cupH_capH 0), P.twist_fundamental⟩, ?_,
    ⟨loop_sq_sub_four a, loop_nonZeroDivisor_iff a⟩, old_objects_extendA _ _ Q, fun h => ?_, fun ⟨t⟩ => ⟨truncation _ _ Q t⟩,
    fun α _ _ => ⟨.ofRingGluing _ (constVacuum R α δ) fun _ _ _ _ xa _ hab => ⟨xa, ⟨rfl, hab⟩, fun _ hy => hy.1⟩, rfl⟩⟩
  swap
  · haveI := h
    exact inferInstanceAs (Module.Finite R (TensorProduct R ((Fin 0 → Fin 2) → R) (Q.fibre.obj Q.transcribedHopfHaar.obj)))
  refine (chirality_extendA (strandTL a) (unitSummand_strandTL a) Q).trans ⟨fun h ha => h (braiding_eq_inv a rfl ha), fun ha =>
    braiding_ne_inv a rfl ha⟩

/-- **A quantum observable universe with the loop value of a unit `a` with `a² ≠ 1`**: the model of `a` and `Q` has two
different crossings. -/
noncomputable def chiralModelOfUnit [Nontrivial R] (a : Rˣ) (ha : (a : R) ^ 2 ≠ 1) (Q : AchiralQOUModel.{u, v, u', v', w} R) :
    QOUModel.{u, max w v, u', max w v', w} R :=
  { toAchiralQOUModel := modelOfUnit a Q
    two_strand_chirality := (model_with_given_loop_value a Q).2.2.1.2 ha }

/-- **Example.** Over the rational numbers there is a model of a quantum observable universe, with two different crossings,
whose loop value is `-17/4`, so that `δ² - 4 = 225/16`. It is the model of the unit `2` and the model `Q` of the existence
theorem with twist `2`. -/
theorem rational_model : ∃ Q : QOUModel.{1, 0, 1, 0, 0} ℚ, Q.twistScalar = 2 ∧
    ∃ P : QOUModel.{1, 0, 1, 0, 0} ℚ, P.toAchiralQOUModel = modelOfUnit (Units.mk0 (2 : ℚ) two_ne_zero) Q.toAchiralQOUModel ∧
      P.coform ≫ P.exteriorSquareProj ≫ P.volumeIso.hom = (-17 / 4 : ℚ) • 𝟙 (𝟙_ P.D) ∧
      (-17 / 4 : ℚ) ^ 2 - 4 = 225 / 16 ∧
      Module.Finite ℚ (P.fibre.obj P.transcribedHopfHaar.obj) ∧
      Nonempty (PeterWeylFrobeniusTruncation P.transcribedHopfHaar) := by
  let a : ℚˣ := Units.mk0 (2 : ℚ) two_ne_zero
  obtain ⟨Q, hQ, ht, -, hf⟩ := GroupAlgebraObservableUniverse.exists_qouModel ℚ a (by norm_num [a])
  have h := model_with_given_loop_value a Q.toAchiralQOUModel
  refine ⟨Q, hQ, chiralModelOfUnit a (by norm_num [a]) Q.toAchiralQOUModel, rfl, h.2.1.2.1.trans ?_, by norm_num, h.2.2.2.2.2.1 hf,
    h.2.2.2.2.2.2.1 ht⟩
  exact congrArg (fun r : ℚ => r • 𝟙 _) (by norm_num [a])

end Model

end QOU.QuantumObservableUniverses
