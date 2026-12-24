import QOU.Transcendental.MassTheory.IdealGluingQuotient.VolPreimageVecHomeo
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsometryPoincareExt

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
  let act : Γ → H3 → H3 := fun γ p => vecHomeo.symm ⟨poincareExt (γ : SL2C) (vecHomeo p).1, poincareExt_mapsTo γ.1.2 (vecHomeo p).2⟩
  have hact : ∀ γ p, (vecHomeo (act γ p)).1 = poincareExt (γ : SL2C) (vecHomeo p).1 := fun γ p => by
    simp only [act, Homeomorph.apply_symm_apply]
  have hinj : ∀ p p' : H3, (vecHomeo p).1 = (vecHomeo p').1 → p = p' := fun p p' h => vecHomeo.injective (Subtype.ext h)
  letI : MulAction Γ H3 :=
    { smul := act
      one_smul := fun p => hinj _ _ ((hact 1 p).trans (poincareExt_one _))
      mul_smul := fun γ δ p => hinj _ _ (((hact (γ * δ) p).trans (poincareExt_mul_SL γ.1 δ.1 (vecHomeo p).2)).trans
        ((congrArg _ (hact δ p).symm).trans (hact γ (act δ p)).symm)) }
  have hsm : ∀ (γ : Γ) (p : H3), γ • p = act γ p := fun _ _ => rfl
  have hiso : ∀ γ : Γ, Isometry fun p : H3 => γ • p := fun γ => isometry_poincareExt γ.1
  haveI : ContinuousConstSMul Γ H3 := ⟨fun γ => (hiso γ).continuous⟩
  have orb' : ∀ p p' : H3, q (vecHomeo p) = q (vecHomeo p') ↔ ∃ γ : Γ, γ • p = p' := by
    intro p p'
    rw [orb]
    constructor
    · rintro ⟨γ, hγ, h⟩
      exact ⟨⟨γ, hγ⟩, hinj _ _ ((hact _ p).trans h)⟩
    · rintro ⟨γ, rfl⟩
      exact ⟨γ.1, γ.2, (hact γ p).symm⟩
  have hq' : Topology.IsQuotientMap (q ∘ vecHomeo) := hq.comp vecHomeo.isQuotientMap
  refine ⟨q ∘ vecHomeo, ⟨?_, hq'.surjective, ?_⟩, ?_⟩
  · refine IsCoveringMap.of_mulAction (G := Γ) hq' orb' fun p => ?_
    obtain ⟨U, hU, hpU, h⟩ := hw _ (vecHomeo p).2
    refine ⟨(fun p => (vecHomeo p).1) ⁻¹' U, hU.preimage (continuous_subtype_val.comp vecHomeo.continuous), hpU, ?_⟩
    intro γ hγ p' h1 h2
    refine h γ.1 γ.2 (fun e => hγ (Subtype.ext e)) _ h1 (vecHomeo p').2 ?_
    rw [← hact]; exact h2
  · intro p p' h
    obtain ⟨γ, hγ⟩ := (orb' p p').1 h
    exact ⟨fun p => γ • p, hiso γ, fun z => ((orb' z (γ • z)).2 ⟨γ, rfl⟩).symm, hγ⟩
  · -- the fundamental domain and the null set of points whose orbits miss it
    set N : Set (Fin 3 → ℝ) := {x | ¬ ∃ γ : Γ, γ • x ∈ S} with hN
    have hN0 : hypVolume N = 0 := hS.ae_covers
    refine ⟨(fun p => (vecHomeo p).1) ⁻¹' (toMeasurable hypVolume S ∪ toMeasurable hypVolume N), ?_, ?_, ?_⟩
    · exact (continuous_subtype_val.comp vecHomeo.continuous).measurable
        ((measurableSet_toMeasurable _ _).union (measurableSet_toMeasurable _ _))
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨p, rfl⟩ := hq'.surjective x
      by_cases h : (vecHomeo p).1 ∈ N
      · exact ⟨p, Or.inr (subset_toMeasurable _ _ h), rfl⟩
      · obtain ⟨γ, hγ⟩ := not_not.1 h
        refine ⟨γ • p, Or.inl (subset_toMeasurable _ _ ?_), ((orb' p (γ • p)).2 ⟨γ, rfl⟩).symm⟩
        have e : γ • (vecHomeo p).1 = (vecHomeo (γ • p)).1 := by
          rw [hsm, hact, Subgroup.smul_def]
          exact mobiusSMul_of_mem (vecHomeo p).2
        change (vecHomeo (γ • p)).1 ∈ S
        rw [← e]; exact hγ
    · refine (vol_preimage_vecHomeo ((measurableSet_toMeasurable _ _).union (measurableSet_toMeasurable _ _))).trans_lt ?_
      refine (measure_union_le _ _).trans_lt ?_
      rw [measure_toMeasurable, measure_toMeasurable, hN0, add_zero]
      exact hv

end QOU.HyperbolicVolume
