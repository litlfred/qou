import CompactQuantumMetrics.OqSU2FrameCoaction
import MathlibExt.DualQuasiBialgebra.Split
import QOU.Core.FunctorialQOUModelsAndNaturality

/-!
# The quantum universe of `O_q(SU(2))`

The comodules of `O_q(SU(2))`, `q = s²`, with the braided Hopf algebra on `O_q(SU(2))` itself and a normalised
bi-invariant functional, are a model of the axioms of a quantum universe over any commutative ring (`quModel`).
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra CategoryTheory MonoidalCategory QOU.Core.FunctorialModels

namespace QOU.AlgebraicSubstrate.OqSU2.Transmutation

universe u
variable {R : Type u} [CommRing R] {s : Rˣ} {h : OqSU2 R (s ^ 2) →ₗ[R] R}

/-- The Hopf object with its Haar functional. -/
noncomputable def hopfHaar (hh : IsHaar s h) : HopfHaarData (Cat s) where
  obj := aObj s
  mul := MonObj.mul
  unit := MonObj.one
  comul := ComonObj.comul
  counit := ComonObj.counit
  antipode := HopfObj.antipode
  haarIntegral := haarC hh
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
  antipode_haarIntegral := haarC_antipode hh
  haar_left_invariant := haarC_left hh
  haar_right_invariant := haarC_right hh
  haar_normalisable := by rw [haarC_one hh]; infer_instance

/-- The ring-free quantum universe. -/
noncomputable def ringFree (hh : IsHaar s h) : RingFreeQuantumUniverse.{u + 1, u} where
  C := Cat s
  hopfHaar := hopfHaar hh
  aetherCoaction := frame s
  coaction_coassoc X := MathlibExt.BraidedComodule.flipCoaction_coassoc _ (rightCoaction_coassoc s X)
  coaction_counit X := MathlibExt.BraidedComodule.flipCoaction_counit _ (rightCoaction_counit s X)

/-- The product of the Hopf object has the section `a ↦ 1 ⊗ a`. -/
theorem mul_section : ((λ_ (aObj s)).inv ≫ MonObj.one ▷ aObj s) ≫ MonObj.mul = 𝟙 (aObj s) := by
  rw [Category.assoc, MonObj.one_mul, Iso.inv_hom_id]

/-- The scalars are the endomorphisms of the unit object. -/
noncomputable def unitEnd : R ≃+* End (𝟙_ (Cat s)) where
  toFun c := End.of (c • 𝟙 (𝟙_ (Cat s)))
  invFun f := f.asHom.lin (1 : R)
  left_inv c := mul_one c
  right_inv f := congrArg End.of (Comod.Hom.ext (LinearMap.ext_ring (mul_one _)))
  map_mul' a b := by
    refine congrArg End.of (?_ : (a * b) • 𝟙 (𝟙_ (Cat s)) = (b • 𝟙 (𝟙_ (Cat s))) ≫ (a • 𝟙 (𝟙_ (Cat s))))
    rw [Linear.smul_comp, Category.id_comp, smul_smul, mul_comm]
  map_add' a b := congrArg End.of (add_smul a b (𝟙 (𝟙_ (Cat s))))

/-- **The comodules of `O_q(SU(2))` are a quantum universe.** -/
noncomputable def quModel (hh : IsHaar s h) : QUModel.{u + 1, u, u + 1, u, u} R where
  base := ringFree hh
  D := Cat s
  transcribe := 𝟭 (Cat s)
  transcribeMonoidal := letI i : (𝟭 (Cat s)).Monoidal := inferInstance; i
  fibre := Comod.forget (ofBialgebra R (SU2 s))
  transcribedHopfHaar := hopfHaar hh
  transcribedObjIso := Iso.refl _
  unitEndEquiv := unitEnd
  differentialForms := Comod.kernelFork _ _ mul_section
  differentialForms_isLimit := Comod.kernelForkIsLimit _ _ mul_section

end QOU.AlgebraicSubstrate.OqSU2.Transmutation
