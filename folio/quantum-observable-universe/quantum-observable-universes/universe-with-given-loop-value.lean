import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.StrandUniverse

/-!
# A quantum observable universe with the loop value of any unit

LaTeX label: `thm:universe-with-given-loop-value`
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MathlibExt MathlibExt.LinTensor
open QOU.HeckeTemperleyLieb.TLRect QOU.StrandCategory

namespace QOU.QuantumObservableUniverses

universe u v w

variable {R : Type w} [CommRing R]

/-- The quantum observable universe obtained from `Q` and a unit `a`: its category is the tensor product of the Temperley–Lieb
category with loop value `-(a² + a⁻²)` and the category of `Q`, its fundamental object is one strand, and its Hopf–Haar object and
its adjoint object are those of `Q`. -/
noncomputable def universeOfUnit (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    QuantumObservableUniverse.{u, max w v, w} R := (strandTL a).extendQ Q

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
  · change ((strandTL a).extendQ Q).loopScalar ^ 2 - 4 ∈ _ ↔ _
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

/-- **Example.** Over the rational numbers there is a quantum observable universe with two different crossings and loop value
`-17/4`, so that `δ² - 4 = 225/16` is not a zero divisor. -/
theorem rational_example : ∃ P : QuantumObservableUniverse.{1, 0, 0} ℚ,
    P.TwoStrandChiral ∧ P.loopScalar = -17 / 4 ∧ P.loopScalar ^ 2 - 4 ∈ nonZeroDivisors ℚ := by
  let Q := QFaithfulWitness.qFaithfulQOU ℚ 2 2⁻¹ (by norm_num) (by norm_num) (by norm_num)
    (fun k hk => (one_lt_pow₀ one_lt_two (by omega)).ne')
  obtain ⟨⟨h1, -⟩, -, h3, h4⟩ := universe_with_given_loop_value (Units.mk0 (2 : ℚ) two_ne_zero) Q
  exact ⟨_, h3.2 (by norm_num), h1.trans (by norm_num), h4.2 (mem_nonZeroDivisors_of_ne_zero (by norm_num))⟩

end QOU.QuantumObservableUniverses
