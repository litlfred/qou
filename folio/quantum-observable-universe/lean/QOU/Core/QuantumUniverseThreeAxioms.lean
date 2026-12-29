import QOU.Core.GroupAlgebraQuantumUniverse
import MathlibExt.TimeSymmetricPairing

/-!
# The quantum universe, by three axioms

A quantum universe is a pair `(C, A)` with

1. **Time**: a braided monoidal category `C` with a time operator `T`, a natural automorphism of the identity
   satisfying the balancing law;
2. **Frame**: a Hopf object `A` of `C` with a natural coaction `X ⟶ A ⊗ X` on every object;
3. **Haar**: a left-invariant integral `∫ : A ⟶ 𝟙` with invertible value on the unit, such that under `∫ab`
   exchanging `a` and `b` costs one turn of `T`, and `∫ (T a) b = ∫ a (T b)`.

* `toRingFree`: right invariance, the antipode laws and `S ≫ ∫ = ∫` follow, so a quantum universe has all the
  data and laws of `RingFreeQuantumUniverse`.
* `traces_eq`: on every truncation on which `∫ab` is perfect the left and right traces agree.
* `groupAlgebra`: the group algebra `R[G]`, with `T = 𝟙`.
* `exists_three_axioms`: so there is a model over every commutative ring.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj ComonObj HopfObj MathlibExt.TimeSymmetric

namespace QOU.Core.FunctorialModels

universe u v w

/-- **Quantum universe**: the axioms Time, Frame and Haar. -/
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
  /-- **Haar**: the integral. -/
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

/-! ### The group algebra -/

section GroupAlgebra

open QOU.GroupAlgebraQuantumUniverse

variable (R : Type w) [CommRing R] (G : Type) [Group G] [DecidableEq G]

/-- The group algebra is a Hopf object of `R`-modules. -/
noncomputable instance hopfObjGroupAlgebra : HopfObj (Ob R G) where
  one := unitM R G
  mul := mulM R G
  one_mul := (hopfHaar (R := R) (G := G)).one_mul
  mul_one := (hopfHaar (R := R) (G := G)).mul_one
  mul_assoc := (hopfHaar (R := R) (G := G)).mul_assoc
  counit := counitM R G
  comul := comulM R G
  counit_comul := (hopfHaar (R := R) (G := G)).counit_comul
  comul_counit := (hopfHaar (R := R) (G := G)).comul_counit
  comul_assoc := (hopfHaar (R := R) (G := G)).comul_assoc
  mul_comul := mor_ext₂ fun g k => by
    change (comulM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) = _
    rw [mulM_e, comulM_e]
    change _ = (mulM R G ⊗ₘ mulM R G).hom ((tensorμ (Ob R G) (Ob R G) (Ob R G) (Ob R G)).hom
      ((comulM R G).hom (e g) ⊗ₜ[R] (comulM R G).hom (e k)))
    rw [comulM_e, comulM_e]
    change _ = (mulM R G).hom (e g ⊗ₜ[R] e k) ⊗ₜ[R] (mulM R G).hom (e g ⊗ₜ[R] e k)
    rw [mulM_e]
  one_comul := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (comulM R G).hom ((unitM R G).hom (1 : R)) = (unitM R G).hom (1 : R) ⊗ₜ[R] (unitM R G).hom (1 : R)
    rw [unitM_one, comulM_e]
  mul_counit := mor_ext₂ fun g k => by
    change (counitM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k)) =
      (λ_ (𝟙_ (ModuleCat.{w} R))).hom.hom ((counitM R G).hom (e g) ⊗ₜ[R] (counitM R G).hom (e k))
    rw [mulM_e, counitM_e, counitM_e, counitM_e]
    exact (one_smul R (1 : R)).symm
  one_counit := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext_ring
    change (counitM R G).hom ((unitM R G).hom (1 : R)) = (1 : R)
    rw [unitM_one, counitM_e]
  antipode := antipodeM R G
  antipode_left := mor_ext₁ fun g => by
    change (mulM R G).hom ((antipodeM R G ▷ Ob R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((counitM R G).hom (e g))
    rw [comulM_e, counitM_e, unitM_one]
    change (mulM R G).hom ((antipodeM R G).hom (e g) ⊗ₜ[R] e g) = _
    rw [antipodeM_e, mulM_e, inv_mul_cancel]
  antipode_right := mor_ext₁ fun g => by
    change (mulM R G).hom ((Ob R G ◁ antipodeM R G).hom ((comulM R G).hom (e g))) =
      (unitM R G).hom ((counitM R G).hom (e g))
    rw [comulM_e, counitM_e, unitM_one]
    change (mulM R G).hom (e g ⊗ₜ[R] (antipodeM R G).hom (e g)) = _
    rw [antipodeM_e, mulM_e, mul_inv_cancel]

theorem braiding_haar : (β_ (Ob R G) (Ob R G)).hom ≫ mulM R G ≫ haarM R G = mulM R G ≫ haarM R G := by
  refine mor_ext₂ fun g k => ?_
  change (haarM R G).hom ((mulM R G).hom (e k ⊗ₜ[R] e g)) = (haarM R G).hom ((mulM R G).hom (e g ⊗ₜ[R] e k))
  exact haar_comm R G (e k) (e g)

theorem unitCoaction_coassoc (X : ModuleCat.{w} R) :
    (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫
        Ob R G ◁ (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X =
      (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫ comulM R G ▷ X ≫
        (α_ (Ob R G) (Ob R G) X).hom :=
  (base R G).coaction_coassoc X

theorem unitCoaction_counit (X : ModuleCat.{w} R) :
    (RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)).app X ≫ counitM R G ▷ X ≫ (λ_ X).hom = 𝟙 X :=
  (base R G).coaction_counit X

/-- **The group algebra satisfies the three axioms**, with `T = 𝟙`. -/
noncomputable def groupAlgebra : ThreeAxiomUniverse.{w + 1, w} :=
  letI : MathlibExt.BalancedCategory (ModuleCat.{w} R) := MathlibExt.BalancedCategory.ofSymmetric (ModuleCat.{w} R)
  { C := ModuleCat.{w} R
    A := Ob R G
    frame := RingFreeQuantumUniverse.unitCoaction (Ob R G) (unitM R G)
    frame_coassoc := unitCoaction_coassoc R G
    frame_counit := unitCoaction_counit R G
    integral := haarM R G
    integral_left := (hopfHaar (R := R) (G := G)).haar_left_invariant
    integral_unit := (hopfHaar (R := R) (G := G)).haar_normalisable
    exchange := by
      change 𝟙 (Ob R G) ▷ Ob R G ≫ (β_ (Ob R G) (Ob R G)).hom ≫ mulM R G ≫ haarM R G = mulM R G ≫ haarM R G
      rw [id_whiskerRight, Category.id_comp, braiding_haar]
    selfAdjoint := rfl }

/-- **Quantum universes exist, with a model over every commutative ring.** The group algebra `R[G]` of any group
satisfies the three axioms, and the pair `(C, A)` is the one under the model `model R G` over `R`. For a finite
group `G ≠ 1` over a non-zero ring the aether object is not the unit, and the causal conditions on the model hold. -/
theorem exists_three_axioms (G : Type) [Group G] [DecidableEq G] :
    (∃ U : ThreeAxiomUniverse.{w + 1, w}, U.toRingFree = (model R G).base) ∧
      (Nontrivial R → Finite G → Nontrivial G →
        HasAugmentation (model R G).transcribedHopfHaar ∧
        IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
        ∀ (α : Type) [DistribLattice α] [OrderBot α],
          Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α)) :=
  ⟨⟨groupAlgebra R G, rfl⟩, fun _ _ _ => by
    have : Fintype G := Fintype.ofFinite G
    exact ⟨(model_nontrivial R G).1, (model_nontrivial R G).2.1, (model_nontrivial R G).2.2.2⟩⟩

end GroupAlgebra

end QOU.Core.FunctorialModels
