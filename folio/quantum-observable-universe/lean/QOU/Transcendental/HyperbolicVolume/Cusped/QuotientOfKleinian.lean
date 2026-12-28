import QOU.Transcendental.HyperbolicVolume.Smearing.ActQuotient
import QOU.Transcendental.HyperbolicVolume.ThickThin.Kleinian
import QOU.Transcendental.MathlibExt.CuspSmearing.DiscreteQuotient
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsSection
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure

/-!
# The quotient of `ℍ³` by a discrete group that acts freely

The quotient is a Hausdorff space with a measure. The projection is a covering map, and the measure of the image of an invariant set `B` is the volume of the
part of `B` in a fundamental domain.

Archimedean step: T3 Kleinian.exists_quotient
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open scoped Pointwise
open MeasureTheory Set MathlibExt.StraightDegree QOU.FluidDynamics

/-- **The quotient of `ℍ³` by a discrete group that acts freely**, with its measure and a measurable set `T` that meets every orbit once. -/
theorem Kleinian.exists_quotient {Γ : Type} [Group Γ] [Countable Γ] [MulAction Γ H3] {φ : Γ →* SL2} (hK : Kleinian φ)
    (act : ∀ γ y, smulH (φ γ) y = γ • y) {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : T2Space M) (_ : MeasurableSpace M) (_ : BorelSpace M) (p : C(H3, M)) (μ : Measure M) (T : Set H3),
      IsCoveringMap p ∧ Function.Surjective p ∧ (∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') ∧ Descends p H3.vol μ ∧
      (MeasurableSet T ∧ H3.vol T = H3.vol F ∧ ∀ y, ∃ γ : Γ, γ • y ∈ T) ∧
      ∀ B : Set H3, MeasurableSet B → (∀ (γ : Γ) y, γ • y ∈ B ↔ y ∈ B) →
        MeasurableSet (p '' B) ∧ p ⁻¹' (p '' B) = B ∧ μ (p '' B) = H3.vol (F ∩ B) := by
  have hfree' : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1 := fun γ y e => hK.free γ y ((act γ y).trans e)
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by rw [← act, ← act, dist_smulH]⟩
  -- the quotient
  obtain ⟨hT2, hcov⟩ := MathlibExt.CuspChains.isCoveringMap_of_finite_dist_le hfree' (y₀ := basePt) fun r => by simpa only [act] using hK.fin r
  let M := Quotient (MulAction.orbitRel Γ H3)
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  haveI : T2Space M := hT2
  let p : C(H3, M) := ⟨Quotient.mk _, hcov.continuous⟩
  have hc : IsCoveringMap p := hcov
  have hs : Function.Surjective p := Quotient.mk_surjective
  have hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y' := fun y y' =>
    eq_comm.trans (Quotient.eq (r := MulAction.orbitRel Γ H3))
  have hq := quot_of_act act hc hs hp
  obtain ⟨μ, hμ, hS⟩ := hq.exists_measure
  obtain ⟨T, hT, hi, hu⟩ := hq.exists_section
  have hTu : ∀ y, ∃! γ : Γ, γ • y ∈ T := fun y => by
    obtain ⟨t, ht, hty⟩ : p y ∈ p '' T := hu ▸ mem_univ _
    obtain ⟨γ, rfl⟩ := (hp y t).1 hty.symm
    refine ⟨γ, ht, fun δ hδ => ?_⟩
    have h1 : δ • y = γ • y := hi hδ ht (((hp y _).2 ⟨δ, rfl⟩).symm.trans ((hp y _).2 ⟨γ, rfl⟩))
    have h2 := hfree' (γ⁻¹ * δ) y (by rw [mul_smul, h1, inv_smul_smul])
    exact (inv_mul_eq_one.1 h2).symm
  letI : MeasurableSpace Γ := ⊤
  haveI : MeasurableSMul Γ H3 :=
    { measurable_const_smul := fun γ => (isometry_smul H3 γ).continuous.measurable
      measurable_smul_const := fun _ => measurable_from_top }
  haveI : SMulInvariantMeasure Γ H3 H3.vol := ⟨fun γ A hA => by
    have := (Hyperbolic.sym (φ γ)).1.measure_preimage hA.nullMeasurableSet
    rw [← this]
    exact congrArg _ (Set.ext fun y => by
      show γ • y ∈ A ↔ smulH (φ γ) y ∈ A
      rw [act])⟩
  have hTF : IsFundamentalDomain Γ T H3.vol := .mk' hT.nullMeasurableSet hTu
  refine ⟨M, inferInstance, hT2, inferInstance, inferInstance, p, μ, T, hc, hs, hp, hμ, ⟨hT, hTF.measure_eq hF, fun y => (hTu y).exists⟩,
    fun B hB hBi => ?_⟩
  have e1 : p '' B = p '' (T ∩ B) := by
    refine Subset.antisymm ?_ (image_mono inter_subset_right)
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨γ, hγ, -⟩ := hTu y
    exact ⟨γ • y, ⟨hγ, (hBi γ y).2 hy⟩, ((hp _ _).2 ⟨γ, rfl⟩).symm⟩
  have h1 : InjOn p (T ∩ B) := hi.mono inter_subset_left
  have h2 : MeasurableSet (p '' (T ∩ B)) := (hT.inter hB).image_of_continuousOn_injOn p.continuous.continuousOn h1
  refine ⟨e1 ▸ h2, Subset.antisymm ?_ (subset_preimage_image _ _), ?_⟩
  · rintro y ⟨y', hy', e⟩
    obtain ⟨γ, rfl⟩ := (hp _ _).1 e
    exact (hBi γ y').2 hy'
  · rw [e1, hS _ (hT.inter hB) h1 h2, inter_comm T, inter_comm F]
    exact hTF.measure_set_eq hF hB fun γ => Set.ext fun y => hBi γ y

end QOU.HyperbolicVolume

end
