import QOU.Transcendental.HyperbolicVolume.Cusped.ExistsIntegralCycle
import QOU.Transcendental.HyperbolicVolume.Cusped.VolNeZero
import QOU.Transcendental.HyperbolicVolume.Smearing.ActQuotient
import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem
import QOU.Transcendental.MathlibExt.CuspSmearing.DiscreteQuotient
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsSection
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure

/-!
# A cycle of ideal tetrahedra for every group of finite covolume that is not cocompact

Let a discrete group act freely on `ℍ³` with a fundamental domain of finite volume, and let no compact set meet every orbit. Then the group has cusps, and
an integral cycle of ideal tetrahedra at the cusps whose signed volume is the volume of the fundamental domain. This
volume is positive.

Archimedean step: T3 Kleinian.exists_integral_cycle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open scoped Pointwise
open MeasureTheory Set Finsupp MathlibExt.StraightDegree MathlibExt.OrbitChains QOU.FluidDynamics

/-- **The cusps and a cycle of ideal tetrahedra** of a hyperbolic manifold of finite volume that is not compact. -/
theorem Kleinian.exists_integral_cycle {Γ : Type} [Group Γ] [Countable Γ] [MulAction Γ H3] {φ : Γ →* SL2} (hK : Kleinian φ)
    (act : ∀ γ y, smulH (φ γ) y = γ • y) {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) (hvol : H3.vol F ≠ ⊤)
    (hnc : ∀ A : Set H3, IsCompact A → ∃ y, ∀ γ : Γ, γ • y ∉ A) :
    H3.vol F ≠ 0 ∧ ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ), CuspSystem φ pt κ ∧ ∃ z : C ℤ S 4, d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧
      linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) z = (H3.vol F).toReal := by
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
  have hTD : H3.vol T = H3.vol F := (IsFundamentalDomain.mk' hT.nullMeasurableSet hTu).measure_eq hF
  have hμD : μ univ = H3.vol F := by rw [← hTD, ← hu]; exact hS T hT hi (hu ▸ MeasurableSet.univ)
  -- the cusps
  obtain ⟨S, i, pt, κ, h⟩ := hK.exists_cuspSystem act hT (hTD ▸ hvol) fun y => (hTu y).exists
  haveI : Nonempty S := by
    by_contra hne
    obtain ⟨A, hA, hy⟩ := h.thick
    obtain ⟨y, hyA⟩ := hnc A hA
    obtain ⟨γ, hγ⟩ := hy y fun c => (hne ⟨c⟩).elim
    exact hyA γ hγ
  obtain ⟨z, hz, hzv, -⟩ := h.exists_integral_cycle hfree' hc hs hp hμ
  refine ⟨fun h1 => ?_, S, i, pt, κ, h, z, hz, by rw [hzv, hμD]⟩
  have h2 : H3.vol univ = 0 := hF.measure_zero_of_invariant univ (fun γ => smul_set_univ) (measure_mono_null inter_subset_right h1)
  exact vol_ne_zero (Measure.measure_univ_eq_zero.1 h2)

end QOU.HyperbolicVolume
