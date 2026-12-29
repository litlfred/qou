/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.OrderAtCompOfDegree
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.DerivNeZeroOfLeftInverse
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsFactor
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.TendstoMk

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `orderAt_mk`

Archimedean step: T3 `orderAt_mk`
-/

open Filter Topology RiemannSurfaceField MulAction QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [T2Space X] [ConnectedSpace X] {G : Type*} [Group G] [Finite G] [MulAction G X]

variable [FaithfulSMul G X]

/-- **The degree of the projection `X → X / G` at a point is the order of the stabiliser.** -/
theorem orderAt_mk (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : X => g • x)) (p : X) :
    letI := chartedSpace hhol
    ∀ {f : orbitRel.Quotient G X → ℂ}, MeroAt f (Quotient.mk (orbitRel G X) p) →
      orderAt (f ∘ Quotient.mk (orbitRel G X)) p = Nat.card (stabilizer G p) * orderAt f (Quotient.mk (orbitRel G X) p) := by
  letI := chartedSpace hhol
  haveI : IsManifold 𝓘(ℂ) 1 (orbitRel.Quotient G X) := (isManifold_quotient hhol).of_le le_top
  intro f hf
  obtain ⟨ψ, r, k, hr, hk, hpψ, hψp, hψt, hψs, hsrc, htgt, hχ, hχs, hh1, hh2, -, -, -, -, -, hcard⟩ :=
    (QOU.BringsSurface.QuotientChart.exists_quotient_chart hhol p).choose_spec
  change (chartOf hhol p).source = _ at hsrc
  change (chartOf hhol p).target = _ at htgt
  change ∀ x ∈ ψ.source, chartOf hhol p _ = _ at hχ
  set χ := chartOf hhol p
  set q := Quotient.mk (orbitRel G X) p with hq
  have hat : χ ∈ atlas ℂ (orbitRel.Quotient G X) := ⟨p, rfl⟩
  have hqχ : q ∈ χ.source := hsrc ▸ ⟨p, hpψ, rfl⟩
  have hχq : χ q = 0 := (hχ p hpψ).trans (by rw [hψp, zero_pow hk.ne'])
  have h0t : (0 : ℂ) ∈ χ.target := hχq ▸ χ.map_source hqχ
  have hχ0 : χ.symm 0 = q := by rw [← hχq, χ.left_inv hqχ]
  have hqc := mem_chart_source ℂ q
  -- the change of the chart of the quotient
  have hAc : Tendsto χ.symm (𝓝 0) (𝓝 q) := by
    have := (χ.continuousAt_symm h0t).tendsto
    rwa [hχ0] at this
  have hA : AnalyticAt ℂ (fun w => chartAt ℂ q (χ.symm w)) 0 := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [χ.open_target.mem_nhds h0t, hAc ((chartAt ℂ q).open_source.mem_nhds hqc)] with w h1 h2
    exact mdifferentiableAt_iff_differentiableAt.1 ((mdifferentiableAt_atlas (I := 𝓘(ℂ)) (chart_mem_atlas ℂ q) h2).comp w
      (mdifferentiableAt_atlas_symm (I := 𝓘(ℂ)) hat h1))
  have hA0 : deriv (fun w => chartAt ℂ q (χ.symm w)) 0 ≠ 0 := by
    refine deriv_ne_zero_of_leftInverse (D := fun w => χ ((chartAt ℂ q).symm w)) hA.differentiableAt ?_ ?_
    · have h2 : (chartAt ℂ q).symm (chartAt ℂ q (χ.symm 0)) ∈ χ.source := by rw [hχ0, (chartAt ℂ q).left_inv hqc]; exact hqχ
      exact mdifferentiableAt_iff_differentiableAt.1 ((mdifferentiableAt_atlas (I := 𝓘(ℂ)) hat h2).comp _
        (mdifferentiableAt_atlas_symm (I := 𝓘(ℂ)) (chart_mem_atlas ℂ q) (by rw [hχ0]; exact mem_chart_target ℂ q)))
    · filter_upwards [χ.open_target.mem_nhds h0t, hAc ((chartAt ℂ q).open_source.mem_nhds hqc)] with w h1 h2
      rw [(chartAt ℂ q).left_inv h2, χ.right_inv h1]
  -- the linear coordinate
  have hpc := mem_chart_source ℂ p
  have hsy := tendsto_chart_symm (X := X) p
  have hB : AnalyticAt ℂ (fun w => ψ ((chartAt ℂ p).symm w)) (chartAt ℂ p p) := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [hsy (ψ.open_source.mem_nhds hpψ), (chartAt ℂ p).open_target.mem_nhds (mem_chart_target ℂ p)] with w h1 h2
    have := hh1 _ h1
    rwa [(chartAt ℂ p).right_inv h2] at this
  have hB1 : ψ ((chartAt ℂ p).symm (chartAt ℂ p p)) = 0 := by rw [(chartAt ℂ p).left_inv hpc, hψp]
  have hB0 : deriv (fun w => ψ ((chartAt ℂ p).symm w)) (chartAt ℂ p p) ≠ 0 := by
    refine deriv_ne_zero_of_leftInverse (D := fun w => chartAt ℂ p (ψ.symm w)) hB.differentiableAt ?_ ?_
    · rw [hB1]; exact hh2 0 (by rw [← hψp]; exact ψ.map_source hpψ)
    · filter_upwards [hsy (ψ.open_source.mem_nhds hpψ), (chartAt ℂ p).open_target.mem_nhds (mem_chart_target ℂ p)] with w h1 h2
      rw [ψ.left_inv h1, (chartAt ℂ p).right_inv h2]
  obtain ⟨a, ha, ha0, hae⟩ := exists_factor hA hA0
  obtain ⟨b, hb, hb0, hbe⟩ := exists_factor hB hB0
  have hBk : AnalyticAt ℂ (fun w => ψ ((chartAt ℂ p).symm w) ^ k) (chartAt ℂ p p) := hB.pow k
  have hBk0 : ψ ((chartAt ℂ p).symm (chartAt ℂ p p)) ^ k = 0 := by rw [hB1, zero_pow hk.ne']
  rw [← hcard]
  refine orderAt_comp_of_degree (mdifferentiable_mk hhol) (tendsto_mk p) hk
    (v := fun w => b w ^ k * a (ψ ((chartAt ℂ p).symm w) ^ k)) ?_ ?_ ?_ hf
  · exact (hb.pow k).mul (AnalyticAt.comp (g := a) (by rw [hBk0]; exact ha) hBk)
  · exact mul_ne_zero (pow_ne_zero _ hb0) (by rw [hBk0]; exact ha0)
  · filter_upwards [hsy (ψ.open_source.mem_nhds hpψ)] with w h1
    have h2 : χ.symm (ψ ((chartAt ℂ p).symm w) ^ k) = Quotient.mk (orbitRel G X) ((chartAt ℂ p).symm w) := by
      rw [← hχ _ h1, χ.left_inv (hsrc ▸ ⟨_, h1, rfl⟩)]
    have h3 := hae (ψ ((chartAt ℂ p).symm w) ^ k)
    have h4 := hbe w
    simp only [h2, hχ0, sub_zero] at h3
    rw [hB1, sub_zero] at h4
    rw [(analyticAt_chartMap (mdifferentiable_mk hhol) p).2]
    refine h3.trans ?_
    rw [← mul_assoc, ← mul_pow, ← h4]

end RiemannSurfaceQuotient
