import CompactQuantumMetrics.OqSLUniverse
import CompactQuantumMetrics.UniverseModels
import MathlibExt.DualQuasiBialgebra.Split
import MathlibExt.DualQuasiBialgebra.BraidedIntegral

/-!
# The quantum universe of a Hopf algebra with crossing and time

`RibbonHopf R` is a Hopf algebra `H` over a commutative ring with a crossing (`HopfTransmutation.Crossing`), a balancing
`θ` and `θ ∘ S = θ`. Its comodules are a model of a quantum universe (`RibbonHopf.model`), and

* time can be moved across every pairing (`time_moves`);
* **W0**: every comodule with finitely generated projective carrier has a left and a right dual, and a dual keeps the time
  of its object;
* **W1**: if `H` has a functional that is invariant on both sides and detects every element for the product of `H`, the
  aether has an invariant integral that detects every element for its braided product.

`Observability M` states W0 and W1 for a model of a quantum universe, as `def:quantum-observable-universe` does: no strand
and no degree is mentioned. `RibbonHopf.observability` proves it, and `ObservableUniverse.observability` is the bridge from
the structure with a strand of degree two.

`slRibbon q r hr` is `O_q(SL_k)` with its crossing and its time.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra HopfTransmutation QOU.Core.FunctorialModels
open MathlibExt.TimeSymmetric MathlibExt.UniversalFrame

universe u v u' v' w

namespace QOU.Core.FunctorialModels

/-- **The axioms W0 and W1** for a model of a quantum universe. -/
structure Observability {R : Type w} [CommRing R] (M : UniverseModel.{u, v, u', v', w} R) : Prop where
  /-- **W0 (Antiparticles)**: every object with finitely generated projective fibre has duals. -/
  rigid : ∀ W : M.D, Module.Finite R (M.fibre.obj W) → Module.Projective R (M.fibre.obj W) →
    Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W)
  /-- An antiparticle keeps the time of its particle. -/
  time_dual : DualsKeepTime M.base.C
  /-- **W1 (Detectability)**: an integral, invariant on both sides, that detects every element. -/
  integral : ∃ I : M.base.A ⟶ 𝟙_ M.base.C, LeftInvariant I ∧ RightInvariant I ∧
    ∀ a, (∀ b, M.pair I a b = 0) → a = 0

theorem ObservableUniverse.observability {R : Type w} [CommRing R] (M : ObservableUniverse.{u, v, u', v', w} R) :
    Observability M.toUniverseModel :=
  ⟨M.rigid, M.time_dual, M.integral, M.integral_left, M.integral_right, M.detects⟩

end QOU.Core.FunctorialModels

namespace HopfTransmutation

/-- **A Hopf algebra with crossing and time**: a dual quasitriangular form, a balancing, and `θ ∘ S = θ`. -/
structure RibbonHopf (R : Type u) [CommRing R] where
  /-- The Hopf algebra. -/
  H : Type u
  [ring : Ring H]
  [hopf : HopfAlgebra R H]
  /-- The crossing. -/
  crossing : Crossing R H
  /-- The time. -/
  time : Balancing (quasitriangular crossing)
  time_antipode : ∀ a, time.θ.1 (HopfAlgebra.antipode R a) = time.θ.1 a

namespace RibbonHopf

attribute [instance] ring hopf

variable {R : Type u} [CommRing R] (B : RibbonHopf R)

/-- The category of comodules. -/
abbrev Cat := Comod (ofBialgebra R B.H)

/-- The comodules, as a quantum universe. -/
noncomputable def strands : StrandUniverse.{u + 1, u} := strandUniverse B.crossing B.time

theorem mul_section : ((λ_ (aObj B.crossing)).inv ≫ @MonObj.one _ _ _ (aObj B.crossing) _ ▷ aObj B.crossing) ≫
    aetherMul (𝟭 B.Cat) (aObj B.crossing) = 𝟙 (aObj B.crossing) := by
  have h : aetherMul (𝟭 B.Cat) (aObj B.crossing) = @MonObj.mul _ _ _ (aObj B.crossing) _ := Category.id_comp _
  rw [h, Category.assoc]
  exact (congrArg ((λ_ (aObj B.crossing)).inv ≫ ·) (MonObj.one_mul (aObj B.crossing))).trans (Iso.inv_hom_id _)

/-- The scalars are the endomorphisms of the unit object. -/
noncomputable def unitEnd : R ≃+* End (𝟙_ B.Cat) where
  toFun c := End.of (c • 𝟙 (𝟙_ B.Cat))
  invFun f := f.asHom.lin (1 : R)
  left_inv c := _root_.mul_one c
  right_inv f := congrArg End.of (Comod.Hom.ext (LinearMap.ext_ring (_root_.mul_one _)))
  map_mul' a b := by
    refine congrArg End.of (?_ : (a * b) • 𝟙 (𝟙_ B.Cat) = (b • 𝟙 (𝟙_ B.Cat)) ≫ (a • 𝟙 (𝟙_ B.Cat)))
    rw [Linear.smul_comp, Category.id_comp, smul_smul, mul_comm]
  map_add' a b := congrArg End.of (add_smul a b (𝟙 (𝟙_ B.Cat)))

/-- **The comodules are a model of a quantum universe.** The fibre functor forgets the coaction. -/
noncomputable def model : UniverseModel.{u + 1, u, u + 1, u, u} R :=
  letI := B.crossing
  letI := Comod.balanced B.time
  { base := B.strands
    D := B.Cat
    transcribe := 𝟭 B.Cat
    transcribeMonoidal := letI i : (𝟭 B.Cat).Monoidal := inferInstance; i
    fibre := Comod.forget (ofBialgebra R B.H)
    unitEndEquiv := B.unitEnd
    unitEndEquiv_apply := fun _ => rfl
    differentialForms := Comod.kernelFork _ _ B.mul_section
    differentialForms_isLimit := Comod.kernelForkIsLimit _ _ B.mul_section }

/-- Time can be moved across every pairing. -/
theorem time_moves : TimeMoves B.strands.C := fun e =>
  DualQuasiBialgebra.CharacterBalancing.twist_moves B.time B.time_antipode e

/-- **W0, duals**: a comodule with finitely generated projective carrier has a left and a right dual. -/
theorem rigid (W : B.Cat) (hf : Module.Finite R W.carrier) (hp : Module.Projective R W.carrier) :
    Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W) := by
  obtain ⟨h⟩ := Comod.nonempty_hasRightDual B.crossing.isAntipode W
  let := B.crossing
  exact ⟨⟨@BraidedCategory.hasLeftDualOfHasRightDual B.Cat _ _ _ W h⟩, ⟨h⟩⟩

/-- **W0 and W1 for the comodules.** W0 needs nothing more. W1 needs a functional on `H` that is invariant on both sides
and detects every element for the product of `H`. -/
theorem observability {h : B.H →ₗ[R] R} (hh : Integral h) (hd : Detects h) : Observability B.model where
  rigid := B.rigid
  time_dual X Y _ := B.time_moves (ε_ X Y)
  integral := ⟨integralC B.crossing hh, integralC_left B.crossing hh, integralC_right B.crossing hh,
    fun (a : B.H) ha => detects_bmul B.crossing hh hd a fun (b : B.H) => ha b⟩

end RibbonHopf

end HopfTransmutation

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type u} [CommRing R] (q r : Rˣ) {n : ℕ} (hr : (r : R) ^ n * q = 1)

/-- `O_q(SL_k)` with its crossing and its time, for units `q`, `r` with `r ^ k * q = 1`. -/
noncomputable def slRibbon : HopfTransmutation.RibbonHopf R where
  H := OqSL R q n
  crossing := slCrossing q r hr
  time := slBalancing q r hr
  time_antipode := slBalancing_antipode q r hr

theorem slRibbon_strands : (slRibbon q r hr).strands = slUniverse q r hr := rfl

end QOU.AlgebraicSubstrate.OqMat
