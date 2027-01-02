import QOU.Core.FunctorialQOUModelsAndNaturality
import MathlibExt.TimeSymmetricPairing

/-!
# The quantum universe with a chosen frame

A quantum universe with a chosen frame is a pair `(C, A)` with

1. **Time**: a braided monoidal category `C` with a time operator `T`, a natural automorphism of the identity
   satisfying the balancing law;
2. **Frame**: a Hopf object `A` of `C` with a natural coaction `X ⟶ A ⊗ X` on every object;
3. **Invariance**: a left-invariant integral `∫ : A ⟶ 𝟙` with invertible value on the unit, such that under `∫ab`
   exchanging `a` and `b` costs one turn of `T`, and `∫ (T a) b = ∫ a (T b)`.

* `toRingFree`: right invariance, the antipode laws and `S ≫ ∫ = ∫` follow, so a quantum universe has all the
  data and laws of `RingFreeQuantumUniverse`.
* `traces_eq`: on every truncation on which `∫ab` is perfect the left and right traces agree.

If the frame is universal, the two rules of the integral with time are theorems: see `StrandUniverse` in
`QOU/Core/UniverseFromStrands.lean`, the quantum universe of the paper.

The group algebra is an example (`GroupAlgebraQuantumUniverse.lean`), and so are the comodules of `O_q(SU(2))`
(`CompactQuantumMetrics/OqSU2TimeSymmetricHaar.lean`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj ComonObj HopfObj MathlibExt.TimeSymmetric

namespace QOU.Core.FunctorialModels

universe u v

/-- **Quantum universe with a chosen frame**: time, a natural coaction, and an invariant integral that keeps time. -/
structure ThreeAxiomUniverse where
  /-- The category of systems and processes. -/
  C : Type u
  [cat : Category.{v} C]
  [mon : MonoidalCategory C]
  [braided : BraidedCategory C]
  /-- **Time**: the time operator is the twist of a balanced category. -/
  [time : MathlibExt.BalancedCategory C]
  /-- The aether. -/
  A : C
  [hopf : HopfObj A]
  /-- **Frame**: the coaction of the aether on every object, natural in the object. -/
  frame : 𝟭 C ⟶ tensorLeft A
  frame_coassoc : ∀ X : C, frame.app X ≫ A ◁ frame.app X = frame.app X ≫ Δ[A] ▷ X ≫ (α_ A A X).hom
  frame_counit : ∀ X : C, frame.app X ≫ ε[A] ▷ X ≫ (λ_ X).hom = 𝟙 X
  /-- **Invariance**: the integral. -/
  integral : A ⟶ 𝟙_ C
  integral_left : LeftInvariant integral
  integral_unit : IsIso (η[A] ≫ integral)
  /-- Exchanging the two factors of `∫ab` costs one turn. -/
  exchange : Exchange (μ[A] ≫ integral)
  /-- `∫ (T a) b = ∫ a (T b)`. -/
  selfAdjoint : SelfAdjoint (μ[A] ≫ integral)

namespace ThreeAxiomUniverse

attribute [instance] cat mon braided time hopf integral_unit

variable (U : ThreeAxiomUniverse.{u, v})

/-- The Hopf object with its integral: every law beyond the three axioms is a theorem. -/
def hopfHaar : HopfHaarData U.C where
  obj := U.A
  mul := μ
  unit := η
  comul := Δ
  counit := ε
  antipode := 𝒮
  haarIntegral := U.integral
  one_mul := MonObj.one_mul _
  mul_one := MonObj.mul_one _
  mul_assoc := MonObj.mul_assoc _
  counit_comul := ComonObj.counit_comul _
  comul_counit := ComonObj.comul_counit _
  comul_assoc := ComonObj.comul_assoc _
  antipode_anti_mul := HopfObj.mul_antipode _
  antipode_anti_comul := HopfObj.antipode_comul _
  antipode_unit := HopfObj.one_antipode _
  antipode_counit := HopfObj.antipode_counit _
  antipode_haarIntegral := antipode_integral U.integral_left
  haar_left_invariant := U.integral_left
  haar_right_invariant := right_invariant U.integral_left
  haar_normalisable := U.integral_unit

/-- The three axioms give all the data and laws of `RingFreeQuantumUniverse`. -/
def toRingFree : RingFreeQuantumUniverse.{u, v} where
  C := U.C
  hopfHaar := U.hopfHaar
  aetherCoaction := U.frame
  coaction_coassoc := U.frame_coassoc
  coaction_counit := U.frame_counit

/-- **The two closures of a loop have the same value.** On an object `B ⟶ A` on which the pairing `∫ab` has a
coevaluation, the left and right traces of every endomorphism agree. -/
theorem traces_eq {B : U.C} (j : B ⟶ U.A) (c : 𝟙_ U.C ⟶ B ⊗ B)
    (hl : B ◁ c ≫ (α_ B B B).inv ≫ ((j ⊗ₘ j) ≫ μ ≫ U.integral) ▷ B = (ρ_ B).hom ≫ (λ_ B).inv)
    (hr : c ▷ B ≫ (α_ B B B).hom ≫ B ◁ ((j ⊗ₘ j) ≫ μ ≫ U.integral) = (λ_ B).hom ≫ (ρ_ B).inv) (f : B ⟶ B) :
    c ≫ f ▷ B ≫ (j ⊗ₘ j) ≫ μ ≫ U.integral = c ≫ B ◁ f ≫ (j ⊗ₘ j) ≫ μ ≫ U.integral :=
  MathlibExt.TimeSymmetric.traces_eq hl hr (exchange_restrict U.exchange j) (selfAdjoint_restrict U.selfAdjoint j) f

/-- The integral of the Hopf object is unique once its value on the unit is fixed. -/
theorem integral_unique {J : U.A ⟶ 𝟙_ U.C} (hJ : LeftInvariant J) (hu : η[U.A] ≫ J = η[U.A] ≫ U.integral) :
    J = U.integral :=
  MathlibExt.TimeSymmetric.integral_unique U.integral_left hJ hu

end ThreeAxiomUniverse

end QOU.Core.FunctorialModels
