import QOU.Core.Basic
import QOU.Core.Glossary
import MathlibExt.VacuumAlgebra
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import BraidKnotOctonion.KeystoneBalancedRibbon
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Basic
import Mathlib.CategoryTheory.NatTrans
import Mathlib.CategoryTheory.Monoidal.NaturalTransformation
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Basic

/-!
# QOU.QuantumObservableUniverse

Content-block co-located formalization for `#def:quantum-observable-universe`, synced with
`folio/quantum-observable-universe/lean/QOU/Core/CategoricalFoundations.lean` and
`folio/quantum-observable-universe/lean/QOU/Core/FunctorialQOUModelsAndNaturality.lean`
(`QOUModel R` and its transcribed target `QuantumObservableUniverse R` over `[CommRing R]`).

-- Ref: [kock2004] J. Kock, Frobenius Algebras and 2D TQFTs, CUP (2004).
-- Ref: [lusztig1993] G. Lusztig, Introduction to Quantum Groups, Birkhäuser (1993).
-/

set_option autoImplicit false

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v w

/-- **Frobenius–Hopf data** in a monoidal category (`QOU/Core/CategoricalFoundations.lean`).
Ref: [kock2004] -/
structure FrobeniusHopfData (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  obj : C
  mul : (obj ⊗ obj) ⟶ obj
  unit : (𝟙_ C) ⟶ obj
  comul : obj ⟶ (obj ⊗ obj)
  counit : obj ⟶ (𝟙_ C)
  antipode : obj ⟶ obj
  frobeniusForm : obj ⟶ (𝟙_ C)
  coevaluation : (𝟙_ C) ⟶ (obj ⊗ obj)
  pairing_snake_left :
    (ρ_ obj).inv ≫ (obj ◁ coevaluation) ≫ (α_ obj obj obj).inv ≫
      ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
  pairing_snake_right :
    (λ_ obj).inv ≫ (coevaluation ▷ obj) ≫ (α_ obj obj obj).hom ≫
      (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom = 𝟙 obj
  frobenius_relation :
    mul ≫ comul = (comul ▷ obj) ≫ (α_ obj obj obj).hom ≫ (obj ◁ mul)
  /-- Left unit law. -/
  one_mul : unit ▷ obj ≫ mul = (λ_ obj).hom
  /-- Right unit law. -/
  mul_one : obj ◁ unit ≫ mul = (ρ_ obj).hom
  /-- Associativity. -/
  mul_assoc : (mul ▷ obj) ≫ mul = (α_ obj obj obj).hom ≫ (obj ◁ mul) ≫ mul
  /-- Left counit law. -/
  counit_comul : comul ≫ counit ▷ obj = (λ_ obj).inv
  /-- Right counit law. -/
  comul_counit : comul ≫ obj ◁ counit = (ρ_ obj).inv
  /-- Coassociativity. -/
  comul_assoc :
    comul ≫ obj ◁ comul = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom
  /-- `S` reverses multiplication, through the braiding. -/
  antipode_anti_mul :
    mul ≫ antipode =
      (antipode ⊗ₘ antipode) ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ mul
  /-- `S` reverses comultiplication, through the braiding. -/
  antipode_anti_comul :
    antipode ≫ comul =
      comul ≫ (CategoryTheory.BraidedCategory.braiding obj obj).hom ≫ (antipode ⊗ₘ antipode)
  /-- `S` fixes the unit. -/
  antipode_unit : unit ≫ antipode = unit
  /-- `S` preserves the counit. -/
  antipode_counit : antipode ≫ counit = counit
  /-- `S` preserves the Frobenius form (unimodular case). -/
  antipode_frobeniusForm : antipode ≫ frobeniusForm = frobeniusForm

namespace FrobeniusHopfData

variable {C : Type u} [CategoryTheory.Category.{v} C]
  [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
  (F : FrobeniusHopfData C)

/-- **Evaluation** `ev = μ ≫ ∫_A : A ⊗ A → 𝟙`. -/
def ev : (F.obj ⊗ F.obj) ⟶ (𝟙_ C) := F.mul ≫ F.frobeniusForm

/-- **Left categorical trace** of `f : A → A`. -/
def leftTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (f ▷ F.obj) ≫ F.ev

/-- **Right categorical trace** of `f : A → A`. -/
def rightTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (F.obj ◁ f) ≫ F.ev

end FrobeniusHopfData

/-- **Transcribed Quantum Universe** over a commutative ring `R`
(`QOU/Core/CategoricalFoundations.lean`). -/
structure QuantumUniverse (R : Type w) [CommRing R] where
  C : Type u
  [catInst : CategoryTheory.Category.{v} C]
  [monInst : CategoryTheory.MonoidalCategory C]
  [preInst : @CategoryTheory.Preadditive C catInst]
  [linInst : @CategoryTheory.Linear R _ C catInst preInst]
  [braidedInst : @CategoryTheory.BraidedCategory C catInst monInst]
  [balancedInst : @QOU.BraidKnot.Balanced.BalancedCategory C catInst monInst braidedInst]
  frobHopf : @FrobeniusHopfData C catInst monInst braidedInst
  fibreFunctor : @CategoryTheory.Functor C catInst (ModuleCat.{w} R) inferInstance
  [fibreMonoidal : @CategoryTheory.Functor.Monoidal C catInst monInst (ModuleCat.{w} R)
    inferInstance inferInstance fibreFunctor]
  [fibreFaithful : @CategoryTheory.Functor.Faithful C catInst (ModuleCat.{w} R) inferInstance
    fibreFunctor]
  [fibreAdditive : @CategoryTheory.Functor.Additive C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance fibreFunctor]
  [fibreLinear : @CategoryTheory.Functor.Linear R _ C (ModuleCat.{w} R) catInst inferInstance
    preInst inferInstance linInst inferInstance fibreFunctor]
  frobenius_symmetric : ∀ f : frobHopf.obj ⟶ frobHopf.obj,
    frobHopf.leftTrace f = frobHopf.rightTrace f
  unitEndEquiv : R ≃+* CategoryTheory.End (𝟙_ C)
  differentialForms : CategoryTheory.Limits.KernelFork frobHopf.mul
  differentialForms_isLimit : CategoryTheory.Limits.IsLimit differentialForms

section SemisimpleBlocks

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- **Finite Wedderburn Semisimple Block Data** (`qou-ig2d`, Owner Ruling `2026-11-19`),
    kept in sync with `QOU/Core/CategoricalFoundations.lean`. -/
structure SemisimpleBlockData {R : Type w} [CommRing R]
    (U : QuantumUniverse.{u, v, w} R) where
  blocks : Type v
  [blocksFintype : Fintype blocks]
  centralIdem : blocks → (U.frobHopf.obj ⟶ U.frobHopf.obj)
  centralIdem_idem : ∀ b, centralIdem b ≫ centralIdem b = centralIdem b
  centralIdem_orthogonal : ∀ b b', b ≠ b' → centralIdem b ≫ centralIdem b' = 0
  centralIdem_complete : ∑ b, centralIdem b = 𝟙 U.frobHopf.obj
  frobWeight : blocks → R
  frobWeight_isUnit : ∀ b, IsUnit (frobWeight b)
  dimQ : blocks → R
  dimQ_isUnit : ∀ b, IsUnit (dimQ b)

end SemisimpleBlocks

/-- **Transcribed Quantum Observable Universe** over a commutative ring `R`
(`QOU/Core/CategoricalFoundations.lean` and `QOUModel.toQuantumObservableUniverse` in
`QOU/Core/FunctorialQOUModelsAndNaturality.lean`).
LaTeX: `\label{def:quantum-observable-universe}` -/
structure QuantumObservableUniverse (R : Type w) [CommRing R]
    extends QuantumUniverse R where
  [rigidInst : @CategoryTheory.RigidCategory C catInst monInst]
  adjointObj : C
  adjointIncl : adjointObj ⟶ frobHopf.obj
  adjoint_mono : CategoryTheory.Mono adjointIncl
  adjoint_augmented : adjointIncl ≫ frobHopf.counit = 0
  adjoint_nontrivial : adjointIncl ≠ 0
  adjoint_vanishing : Subsingleton ((𝟙_ C) ⟶ adjointObj)
  fundamentalObj : C
  exteriorSquare : C
  exteriorSquareProj : (fundamentalObj ⊗ fundamentalObj) ⟶ exteriorSquare
  exteriorSquare_epi : CategoryTheory.Epi exteriorSquareProj
  volumeIso : exteriorSquare ≅ (𝟙_ C)
  twistScalar : R
  twistScalarInv : R
  twistScalar_mul_inv : twistScalar * twistScalarInv = 1
  twist_fundamental :
    _root_.MathlibExt.BalancedCategory.twist fundamentalObj = twistScalar • 𝟙 fundamentalObj
  exteriorSquare_antisym :
    (β_ fundamentalObj fundamentalObj).hom ≫ exteriorSquareProj
      = (-twistScalarInv) • exteriorSquareProj
  /-- **The coform** `η : 𝟙 ⟶ V ⊗ V`, adjoint to the volume form
      `ε = exteriorSquareProj ≫ volumeIso.hom : V ⊗ V ⟶ 𝟙` (`def:fundamental-object`).
      It generates the relation of the vacuum algebra `Vac(V) = T(V)/(η)`. -/
  coform : 𝟙_ C ⟶ fundamentalObj ⊗ fundamentalObj
  /-- Left snake identity for `(ε, η)`. -/
  coform_snake_left :
    (λ_ fundamentalObj).inv ≫ coform ▷ fundamentalObj ≫ (α_ _ _ _).hom ≫
      fundamentalObj ◁ (exteriorSquareProj ≫ volumeIso.hom) ≫ (ρ_ fundamentalObj).hom
      = 𝟙 fundamentalObj
  /-- Right snake identity for `(ε, η)`. -/
  coform_snake_right :
    (ρ_ fundamentalObj).inv ≫ fundamentalObj ◁ coform ≫ (α_ _ _ _).inv ≫
      (exteriorSquareProj ≫ volumeIso.hom) ▷ fundamentalObj ≫ (λ_ fundamentalObj).hom
      = 𝟙 fundamentalObj
  /-- **Observability (b): the transcribed vacuum algebra is Noetherian**
      (owner ruling 2026-12-18; name "vacuum algebra" by owner card 2026-12-18).
      `R⟨τ(V)⟩/(τ(η))`, the tensor algebra of `τ(V)` modulo the two-sided ideal generated by the
      transcribed coform, is left and right Noetherian. Since `R` is its degree-zero quotient,
      this forces `R` Noetherian. -/
  vacuumNoetherian :
    MathlibExt.VacuumAlgebra.IsNoetherianAlg
      (MathlibExt.VacuumAlgebra.Vac R (MathlibExt.VacuumAlgebra.transcribedCoform fibreFunctor coform))

/-- The **quantum gauge group** `Aut⊗(τ)` (`QOU/Core/CategoricalFoundations.lean`).
Ref: [lusztig1993] https://doi.org/10.1007/978-0-8176-4717-9 -/
def QuantumUniverse.gaugeGroup {R : Type w} [CommRing R]
    (QU : QuantumUniverse.{u, v, w} R) :
    letI := QU.catInst
    Subgroup (CategoryTheory.Aut QU.fibreFunctor) :=
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.fibreMonoidal
  { carrier := {e | CategoryTheory.NatTrans.IsMonoidal e.asIso.hom}
    mul_mem' := by
      intro a b ha hb
      simp only [Set.mem_setOf_eq] at ha hb ⊢
      change CategoryTheory.NatTrans.IsMonoidal (b.asIso.hom ≫ a.asIso.hom)
      infer_instance
    one_mem' := by
      change CategoryTheory.NatTrans.IsMonoidal (𝟙 QU.fibreFunctor)
      infer_instance
    inv_mem' := by
      intro a ha
      simp only [Set.mem_setOf_eq] at ha ⊢
      change CategoryTheory.NatTrans.IsMonoidal a.asIso.inv
      infer_instance }

end QOU
