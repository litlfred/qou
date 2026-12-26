import QOU.Core.Basic
import QOU.Core.Glossary
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import BraidKnotOctonion.KeystoneBalancedRibbon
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
# QOU.QuantumUniverse

Content-block co-located formalization for `#def:quantum-universe`, synced with
`folio/quantum-observable-universe/lean/QOU/Core/CategoricalFoundations.lean` and
`folio/quantum-observable-universe/lean/QOU/Core/FunctorialQOUModelsAndNaturality.lean`:
- `HopfHaarData` & `RingFreeQuantumUniverse`: ring-free pair `(C, A)` with invariant Haar integral,
  natural frame coaction `δ_X : X ⟶ A ⊗ X`, and derived convolution action `▷_X : A ⊗ X ⟶ X`.
- `QUModel R` & `QuantumUniverse R`: clean, light transcribed `R`-linear models over `[CommRing R]`
  carrying unit simplicity `R ≃+* End(𝟙_ D)` and universal differentials `Ω¹(τ A) = ker τ(μ)`.

-- Ref: [lawvere1963] F. W. Lawvere, Proc. Natl. Acad. Sci. USA 50 (1963), 869–872.
-- Ref: [pareigis1971] B. Pareigis, J. Algebra 18 (1971), 588–596.
-- Ref: [vandaele1998] A. Van Daele, Adv. Math. 140 (1998), 323–366.
-- Ref: [kock2004] J. Kock, Frobenius Algebras and 2D TQFTs, CUP (2004).
-- Ref: [lusztig1993] G. Lusztig, Introduction to Quantum Groups, Birkhäuser (1993).
-/

set_option autoImplicit false

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v u' v' w

/-- **Pre-Archimedean Hopf–Haar Data** in a braided monoidal category (`#def:quantum-universe`).
Carries `haarIntegral : A ⟶ 𝟙_ C` with zero global `coevaluation` and zero `Δ_Hopf = Δ_Frob`.
Ref: [pareigis1971], [vandaele1998] -/
structure HopfHaarData (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  obj : C
  mul : (obj ⊗ obj) ⟶ obj
  unit : (𝟙_ C) ⟶ obj
  comul : obj ⟶ (obj ⊗ obj)
  counit : obj ⟶ (𝟙_ C)
  antipode : obj ⟶ obj
  haarIntegral : obj ⟶ (𝟙_ C)
  haar_left_invariant :
    comul ≫ (obj ◁ haarIntegral) ≫ (ρ_ obj).hom = haarIntegral ≫ unit
  haar_right_invariant :
    comul ≫ (haarIntegral ▷ obj) ≫ (λ_ obj).hom = haarIntegral ≫ unit
  /-- Normalisability: the Haar integral of the unit, `c = ∫_A ∘ η ∈ End(𝟙)`, is invertible.
  Rescaling by `c⁻¹` then gives a normalised integral (owner card 2026-12-13). -/
  haar_normalisable : CategoryTheory.IsIso (unit ≫ haarIntegral)

namespace HopfHaarData

variable {C : Type u} [CategoryTheory.Category.{v} C]
  [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] (H : HopfHaarData C)

/-- Haar bilinear pairing `ev := μ ≫ ∫_A : A ⊗ A ⟶ 𝟙_ C`. -/
def ev : (H.obj ⊗ H.obj) ⟶ (𝟙_ C) := H.mul ≫ H.haarIntegral

end HopfHaarData

/-- **Frobenius–Hopf data** on finite-rank Peter–Weyl truncations `A_{≤ J}`
(`#def:frobenius-hopf-aether`). Ref: [kock2004] -/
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

def ev : (F.obj ⊗ F.obj) ⟶ (𝟙_ C) := F.mul ≫ F.frobeniusForm

def leftTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (f ▷ F.obj) ≫ F.ev

def rightTrace (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coevaluation ≫ (F.obj ◁ f) ≫ F.ev

end FrobeniusHopfData

/-- **Ring-Free Quantum Universe `(C, A)`** (`#def:quantum-universe`):
`C` is a balanced braided monoidal category with zero ring, preadditive, or kernel assumptions,
equipped with a `HopfHaarData` object `A` and a natural **frame coaction**
`δ : 𝟭 C ⟶ A ⊗ -` (`δ_X : X ⟶ A ⊗ X`). -/
structure RingFreeQuantumUniverse where
  C : Type u
  [catInst : CategoryTheory.Category.{v} C]
  [monInst : CategoryTheory.MonoidalCategory C]
  [braidedInst : @CategoryTheory.BraidedCategory C catInst monInst]
  [balancedInst : @QOU.BraidKnot.Balanced.BalancedCategory C catInst monInst braidedInst]
  hopfHaar : @HopfHaarData C catInst monInst braidedInst
  aetherCoaction :
    @CategoryTheory.NatTrans C catInst C catInst (𝟭 C)
      (@CategoryTheory.MonoidalCategory.tensorLeft C catInst monInst hopfHaar.obj)
  /-- Coassociativity of the frame coaction, `(Δ ⊗ X) ∘ δ_X = (A ⊗ δ_X) ∘ δ_X`. -/
  coaction_coassoc : ∀ X : C, aetherCoaction.app X ≫ (hopfHaar.obj ◁ aetherCoaction.app X) =
    aetherCoaction.app X ≫ (hopfHaar.comul ▷ X) ≫ (α_ hopfHaar.obj hopfHaar.obj X).hom
  /-- Counit law of the frame coaction, `λ_X ∘ (ε ⊗ X) ∘ δ_X = 𝟙`. -/
  coaction_counit : ∀ X : C,
    aetherCoaction.app X ≫ (hopfHaar.counit ▷ X) ≫ (λ_ X).hom = 𝟙 X
  /-- Universality of the frame coaction: every natural family `φ_X : X ⟶ B ⊗ X` factors through
  `δ` by a unique morphism `A ⟶ B`. -/
  coaction_universal : ∀ (B : C)
    (φ : @CategoryTheory.NatTrans C catInst C catInst (𝟭 C) (@CategoryTheory.MonoidalCategory.tensorLeft C catInst monInst B)),
    ∃! f : hopfHaar.obj ⟶ B, ∀ X : C, φ.app X = aetherCoaction.app X ≫ (f ▷ X)

namespace RingFreeQuantumUniverse

attribute [instance] RingFreeQuantumUniverse.catInst RingFreeQuantumUniverse.monInst
  RingFreeQuantumUniverse.braidedInst RingFreeQuantumUniverse.balancedInst

variable (U : RingFreeQuantumUniverse.{u, v})

/-- Frame coaction component `δ_X : X ⟶ A ⊗ X`. -/
def coactionApp (X : U.C) : X ⟶ (U.hopfHaar.obj ⊗ X) :=
  U.aetherCoaction.app X

/-- Derived Haar-dual **convolution action** `▷_X : A ⊗ X ⟶ X`. -/
def convActionApp (X : U.C) : (U.hopfHaar.obj ⊗ X) ⟶ X :=
  (U.hopfHaar.obj ◁ U.coactionApp X) ≫
    (α_ U.hopfHaar.obj U.hopfHaar.obj X).inv ≫
    (U.hopfHaar.ev ▷ X) ≫
    (λ_ X).hom

/-- Naturality `(A ◁ f) ≫ ▷_Y = ▷_X ≫ f` proved from `aetherCoaction.naturality`. -/
theorem convActionApp_naturality {X Y : U.C} (f : X ⟶ Y) :
    (U.hopfHaar.obj ◁ f) ≫ U.convActionApp Y = U.convActionApp X ≫ f := by
  unfold convActionApp coactionApp
  let A := U.hopfHaar.obj
  have hnat : f ≫ U.aetherCoaction.app Y = U.aetherCoaction.app X ≫ (A ◁ f) :=
    U.aetherCoaction.naturality f
  have h1 : (A ◁ f) ≫ (A ◁ U.aetherCoaction.app Y) =
      (A ◁ U.aetherCoaction.app X) ≫ (A ◁ (A ◁ f)) := by
    rw [← CategoryTheory.MonoidalCategory.whiskerLeft_comp, hnat,
      CategoryTheory.MonoidalCategory.whiskerLeft_comp]
  have h2 : (A ◁ (A ◁ f)) ≫ (α_ A A Y).inv = (α_ A A X).inv ≫ ((A ⊗ A) ◁ f) :=
    CategoryTheory.MonoidalCategory.associator_inv_naturality_right A A f
  have h3 : ((A ⊗ A) ◁ f) ≫ (U.hopfHaar.ev ▷ Y) = (U.hopfHaar.ev ▷ X) ≫ ((𝟙_ U.C) ◁ f) :=
    CategoryTheory.MonoidalCategory.whisker_exchange U.hopfHaar.ev f
  have h4 : ((𝟙_ U.C) ◁ f) ≫ (λ_ Y).hom = (λ_ X).hom ≫ f :=
    CategoryTheory.MonoidalCategory.leftUnitor_naturality f
  calc (A ◁ f) ≫ (A ◁ U.aetherCoaction.app Y) ≫ (α_ A A Y).inv ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom
      = ((A ◁ f) ≫ (A ◁ U.aetherCoaction.app Y)) ≫ (α_ A A Y).inv ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom := by
          simp only [CategoryTheory.Category.assoc]
    _ = (A ◁ U.aetherCoaction.app X) ≫ ((A ◁ (A ◁ f)) ≫ (α_ A A Y).inv) ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom := by
          rw [h1]; simp only [CategoryTheory.Category.assoc]
    _ = (A ◁ U.aetherCoaction.app X) ≫ (α_ A A X).inv ≫ (((A ⊗ A) ◁ f) ≫ (U.hopfHaar.ev ▷ Y)) ≫ (λ_ Y).hom := by
          rw [h2]; simp only [CategoryTheory.Category.assoc]
    _ = (A ◁ U.aetherCoaction.app X) ≫ (α_ A A X).inv ≫ (U.hopfHaar.ev ▷ X) ≫ (((𝟙_ U.C) ◁ f) ≫ (λ_ Y).hom) := by
          rw [h3]; simp only [CategoryTheory.Category.assoc]
    _ = ((A ◁ U.aetherCoaction.app X) ≫ (α_ A A X).inv ≫ (U.hopfHaar.ev ▷ X) ≫ (λ_ X).hom) ≫ f := by
          rw [h4]; simp only [CategoryTheory.Category.assoc]

end RingFreeQuantumUniverse

/-- **Transcribed Quantum Universe** over a commutative counting ring `R`
(`QOU.QuantumUniverse` in `QOU/Core/CategoricalFoundations.lean`). -/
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

/-- **Clean, Light Model `(C, A, τ)` of a Quantum Universe** over `[CommRing R]`. -/
structure QUModel (R : Type w) [CommRing R] where
  base : RingFreeQuantumUniverse.{u, v}
  D : Type u'
  [dCatInst : CategoryTheory.Category.{v'} D]
  [dMonInst : CategoryTheory.MonoidalCategory D]
  [dPreInst : @CategoryTheory.Preadditive D dCatInst]
  [dLinInst : @CategoryTheory.Linear R _ D dCatInst dPreInst]
  [dBraidedInst : @CategoryTheory.BraidedCategory D dCatInst dMonInst]
  [dBalancedInst : @QOU.BraidKnot.Balanced.BalancedCategory D dCatInst dMonInst dBraidedInst]
  transcribe : @CategoryTheory.Functor base.C base.catInst D dCatInst
  [transcribeMonoidal : @CategoryTheory.Functor.Monoidal base.C base.catInst base.monInst D dCatInst dMonInst transcribe]
  fibre : @CategoryTheory.Functor D dCatInst (ModuleCat.{w} R) inferInstance
  [fibreMonoidal : @CategoryTheory.Functor.Monoidal D dCatInst dMonInst (ModuleCat.{w} R) inferInstance inferInstance fibre]
  [fibreFaithful : @CategoryTheory.Functor.Faithful D dCatInst (ModuleCat.{w} R) inferInstance fibre]
  [fibreAdditive : @CategoryTheory.Functor.Additive D (ModuleCat.{w} R) dCatInst inferInstance dPreInst inferInstance fibre]
  [fibreLinear : @CategoryTheory.Functor.Linear R _ D (ModuleCat.{w} R) dCatInst inferInstance dPreInst inferInstance dLinInst inferInstance fibre]
  transcribedHopfHaar : @HopfHaarData D dCatInst dMonInst dBraidedInst
  transcribedObjIso : transcribedHopfHaar.obj ≅ transcribe.obj base.hopfHaar.obj
  unitEndEquiv : R ≃+* CategoryTheory.End (𝟙_ D)
  differentialForms : CategoryTheory.Limits.KernelFork transcribedHopfHaar.mul
  differentialForms_isLimit : CategoryTheory.Limits.IsLimit differentialForms

section SemisimpleBlocks

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- **Finite Wedderburn Semisimple Block Data** (`qou-ig2d`, Owner Ruling `2026-11-19`),
    factored out of `QuantumUniverse` in sync with `QOU/Core/CategoricalFoundations.lean`. -/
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

end QOU
