import QOU.Transcendental.MassTheory.IdealGluingQuotient.VolPreimageVecHomeo
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsHyperbolicCoverOfQuotient

/-!
# The space of an ideal gluing: `isHyperbolicOfFiniteVolume_of_quotient`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `isHyperbolicOfFiniteVolume_of_quotient`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.UnitSphereInversion

namespace QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **Quotients of `H³` are hyperbolic.** Let `Γ ⊆ SL₂(ℂ)` move a neighbourhood of each point off itself, and let `Γ` have a
fundamental domain of finite volume. A space `X` with a quotient map from `H³` whose fibres are the orbits of `Γ` has a
complete hyperbolic structure of finite volume. -/
theorem isHyperbolicOfFiniteVolume_of_quotient (Γ : Subgroup SL2C)
    (hw : ∀ x ∈ (upperHalf : Set (Fin 3 → ℝ)), ∃ U : Set (Fin 3 → ℝ), IsOpen U ∧ x ∈ U ∧
      ∀ γ ∈ Γ, γ ≠ 1 → ∀ y ∈ U, y ∈ upperHalf → poincareExt (γ : SL2C) y ∉ U)
    {S : Set (Fin 3 → ℝ)} (hS : IsFundamentalDomain Γ S hypVolume) (hv : hypVolume S < ⊤)
    {X : Type*} [TopologicalSpace X] {q : ↥(upperHalf : Set (Fin 3 → ℝ)) → X} (hq : Topology.IsQuotientMap q)
    (orb : ∀ x y, q x = q y ↔ ∃ γ ∈ Γ, poincareExt (γ : SL2C) x.1 = y.1) : IsHyperbolicOfFiniteVolume X := by
  have hcov := isHyperbolicCover_of_quotient Γ hw hq orb
  refine ⟨q ∘ vecHomeo, hcov, ?_⟩
  -- the fundamental domain and the null set of points whose orbits miss it
  set N : Set (Fin 3 → ℝ) := {x | ¬ ∃ γ : Γ, γ • x ∈ S} with hN
  have hN0 : hypVolume N = 0 := hS.ae_covers
  refine ⟨(fun p => (vecHomeo p).1) ⁻¹' (toMeasurable hypVolume S ∪ toMeasurable hypVolume N), ?_, ?_, ?_⟩
  · exact (continuous_subtype_val.comp vecHomeo.continuous).measurable
      ((measurableSet_toMeasurable _ _).union (measurableSet_toMeasurable _ _))
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨p, rfl⟩ := hcov.surj x
    by_cases h : (vecHomeo p).1 ∈ N
    · exact ⟨p, Or.inr (subset_toMeasurable _ _ h), rfl⟩
    · obtain ⟨γ, hγ⟩ := not_not.1 h
      have e : γ • (vecHomeo p).1 = poincareExt (γ.1 : SL2C) (vecHomeo p).1 := by
        rw [Subgroup.smul_def]
        exact mobiusSMul_of_mem (vecHomeo p).2
      rw [e] at hγ
      refine ⟨vecHomeo.symm ⟨_, poincareExt_mapsTo γ.1.2 (vecHomeo p).2⟩, Or.inl (subset_toMeasurable _ _ ?_), ?_⟩
      · simpa only [Homeomorph.apply_symm_apply] using hγ
      · change q (vecHomeo (vecHomeo.symm _)) = q (vecHomeo p)
        rw [Homeomorph.apply_symm_apply]
        exact ((orb _ _).2 ⟨γ.1, γ.2, rfl⟩).symm
  · refine (vol_preimage_vecHomeo ((measurableSet_toMeasurable _ _).union (measurableSet_toMeasurable _ _))).trans_lt ?_
    refine (measure_union_le _ _).trans_lt ?_
    rw [measure_toMeasurable, measure_toMeasurable, hN0, add_zero]
    exact hv

end QOU.HyperbolicVolume
