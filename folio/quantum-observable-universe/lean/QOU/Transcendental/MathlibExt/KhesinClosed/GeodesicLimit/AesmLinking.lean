import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.ApartOfLink

/-!
# Shortest geodesics give the same limit: `aesm_linking`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
  {k : OpenPartialHomeomorph M R3}
variable [CompactSpace M] [SimplyConnectedSpace M] [IsFiniteMeasure ν]
  {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M} {c : M → M → ℝ → M} {G : Metric2 I M}

omit [IsFiniteMeasure ν] in
/-- The linking numbers of closed orbits are measurable. -/
lemma aesm_linking (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g)
    (hc : ∀ x y, IsPath I (c x y) x y) (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
    {T₁ T₂ : ℝ} (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) {L : M × M → ℝ}
    (hL : ∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ, Link μ (unitOrbit g c T₁ p.1) (unitOrbit g c T₂ p.2) n ∧
      L p = n) : AEStronglyMeasurable L (ν.prod ν) := by
  have hgs := piecewise_orb h hg
  have pr := flow_pres h hν hg
  have gm : Measurable fun q : ℝ × M => g q.1 q.2 := (continuous_flow_manifold h hν hg).measurable
  have mo : ∀ (T s : ℝ), Measurable fun x => unitOrbit g c T x s := fun T s => by
    unfold unitOrbit closedOrbit
    split_ifs
    · exact gm.comp (measurable_const.prodMk measurable_id)
    · exact hcm.comp (((pr T).measurable.prodMk measurable_id).prodMk measurable_const)
  obtain ⟨L', hL', hLn, -⟩ := exists_linkFun h.interior h.volume (Z := M × M)
    (X := fun p => unitOrbit g c T₁ p.1) (Y := fun p => unitOrbit g c T₂ p.2)
    (fun t _ => (mo _ t).comp measurable_fst) (fun t _ => (mo _ t).comp measurable_snd)
    (fun p => isLoop_unitOrbit hg.zero hc hT₁ (hgs T₁ p.1))
    fun p => isLoop_unitOrbit hg.zero hc hT₂ (hgs T₂ p.2)
  refine hL'.aestronglyMeasurable.congr ?_
  filter_upwards [hL] with p ⟨n, hn, e⟩
  rw [e, hLn p n hn]

end

end MathlibExt.KhesinClosed
