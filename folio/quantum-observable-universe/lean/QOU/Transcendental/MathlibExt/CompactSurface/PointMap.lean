import QOU.Transcendental.MathlibExt.CompactSurface.PointMap.ContinuousPointMap

/-!
# A field automorphism gives a holomorphic map of the surface

If `ord y H = ord x (σ H)` for all `H`, with `y = φ x`, then `φ` is continuous
(`continuous_pointMap`) and holomorphic (`mdifferentiable_pointMap`).

Archimedean step: T3 mdifferentiable_pointMap
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]
variable {φ : X → X} {σ : Mero X ≃ₐ[ℂ] Mero X} (h : ∀ x H, ord (φ x) H = ord x (σ H))
include h

/-- **The map on points is holomorphic.** -/
theorem mdifferentiable_pointMap : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ := fun x => by
  set P := φ x with hP
  obtain ⟨H, hH0, hH⟩ := (ord_mem P).1.surj
  have hH' : ord (φ x) H = 1 := hH
  set g : ℂ → ℂ := fun w => regular H ((chartAt ℂ P).symm w) with hg
  have hga : AnalyticAt ℂ g (chartAt ℂ P P) := (regular_spec H (mk_rep H) P).2 (by omega)
  have ho : meromorphicOrderAt g (chartAt ℂ P P) = (1 : ℤ) := by
    have := ordAt_congr (regular_spec H (mk_rep H) P).1
    refine Eq.trans this ?_
    rw [ordAt_eq_of_mk (mk_rep H) hH0 P, hH]
  have hd : deriv g (chartAt ℂ P P) ≠ 0 := by
    have h1 := order_deriv hga.meromorphicAt one_ne_zero ho
    obtain ⟨c, hc0, hc⟩ := (tendsto_ne_zero_iff_meromorphicOrderAt_eq_zero
      hga.deriv.meromorphicAt).2 (by rw [h1]; rfl)
    rw [tendsto_nhds_unique (hga.deriv.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {chartAt ℂ P P}ᶜ))) hc]
    exact hc0
  have hs : HasStrictDerivAt g (deriv g (chartAt ℂ P P)) (chartAt ℂ P P) :=
    (hga.contDiffAt (n := 1)).hasStrictDerivAt one_ne_zero
  have hPs := mem_chart_source ℂ P
  have hc : ContinuousAt φ x := (continuous_pointMap h).continuousAt
  have hgP : g (chartAt ℂ P P) = regular (σ H) x := by
    change regular H ((chartAt ℂ P).symm (chartAt ℂ P P)) = _
    rw [(chartAt ℂ P).left_inv hPs, regular_transport σ (h x) rfl (by omega)]
  -- near `P` the function `H` has no pole
  have hn : ∀ᶠ y in 𝓝 P, 0 ≤ ord y H := by
    filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero hH0 P)] with y hy
    by_cases hyP : y = P
    · rw [hyP]; omega
    · exact (hy hyP).ge
  set ι := hs.localInverse g _ _ hd with hι
  have hιd : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) ι (regular (σ H) x) := by
    rw [← hgP]
    exact mdifferentiableAt_iff_differentiableAt.2
      (hs.to_localInverse hd).hasDerivAt.differentiableAt
  have hleft : ∀ᶠ w in 𝓝 (chartAt ℂ P P), ι (g w) = w :=
    (hs.hasStrictFDerivAt_equiv hd).eventually_left_inverse
  have h2 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (fun y => ι (regular (σ H) y)) x :=
    hιd.comp x (regular_mdifferentiableAt (by rw [← h]; omega))
  have h3 : ∀ᶠ y in 𝓝 x, ι (regular (σ H) y) = chartAt ℂ P (φ y) ∧
      φ y ∈ (chartAt ℂ P).source := by
    filter_upwards [hc.eventually hn, hc.eventually ((chartAt ℂ P).open_source.mem_nhds hPs),
      hc.eventually (((chartAt ℂ P).continuousAt hPs).eventually hleft)] with y h4 h5 h6
    refine ⟨?_, h5⟩
    rw [regular_transport σ (h y) rfl h4]
    change ι (regular H ((chartAt ℂ P).symm (chartAt ℂ P (φ y)))) = _ at h6
    rwa [(chartAt ℂ P).left_inv h5] at h6
  have h4 : ι (regular (σ H) x) = chartAt ℂ P P := h3.self_of_nhds.1
  have h5 : MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ P).symm (ι (regular (σ H) x)) := by
    rw [h4]
    exact (mdifferentiable_chart P).mdifferentiableAt_symm (mem_chart_target ℂ P)
  refine (h5.comp x h2).congr_of_eventuallyEq ?_
  filter_upwards [h3] with y hy
  change φ y = (chartAt ℂ P).symm (ι (regular (σ H) y))
  rw [hy.1, (chartAt ℂ P).left_inv hy.2]

end CompactSurface
