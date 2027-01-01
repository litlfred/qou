import QOU.Transcendental.MathlibExt.KhesinClosed.GaussInCharts.IsCompactChartCBall

/-!
# Gauss's density of a curve and a segment of another chart: `deriv_change`

One step towards `exists_gauss_rung`; see `GaussInCharts.lean`.

Archimedean step: T2 deriv_change
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The velocity of a curve in two charts. -/
lemma deriv_change {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (hl : SmoothChart I l)
    {a : ℝ → M} {s : ℝ} (ha : MDifferentiableAt 𝓘(ℝ, ℝ) I a s) (hs : a s ∈ k.source)
    (hs' : a s ∈ l.source) : deriv (fun t => l (a t)) s =
      fderiv ℝ (fun z => l (k.symm z)) (k (a s)) (deriv (fun t => k (a t)) s) := by
  have h1 : DifferentiableAt ℝ (fun z => l (k.symm z)) (k (a s)) :=
    (contDiffAt_change hl hk (by rwa [k.left_inv hs])).differentiableAt one_ne_zero
  have h2 : DifferentiableAt ℝ (fun t => k (a t)) s :=
    mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hs).comp s ha)
  have h3 := (h1.hasFDerivAt.comp_hasDerivAt s h2.hasDerivAt).deriv
  rw [← h3]
  refine Filter.EventuallyEq.deriv_eq ?_
  filter_upwards [ha.continuousAt.preimage_mem_nhds (k.open_source.mem_nhds hs)] with t ht
  change _ = l (k.symm (k (a t)))
  rw [k.left_inv ht]

end MathlibExt.KhesinClosed
