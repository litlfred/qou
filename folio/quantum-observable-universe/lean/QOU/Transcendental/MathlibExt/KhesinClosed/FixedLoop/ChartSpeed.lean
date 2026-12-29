import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.DomAdd

/-!
# The mean linking number of a family of loops with a fixed loop: `chart_speed`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 chart_speed
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
omit [IsManifold I ∞ M] in
/-- The speed of a curve in a chart, from the speed in the length of the chart. -/
lemma chart_speed {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {R C : ℝ} {c : ℝ → M}
    (hc : PiecewiseC1 I c 1)
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → chartGauge (I := I) k R (c t) (vel c t) ≤ C) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → c t ∈ k.source → nrm (k (c t)) ≤ R →
      nrm (deriv (fun t => k (c t)) t) ≤ C := by
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h, ae_mdifferentiableAt_of_piecewise hc, h3] with t h1 h2 h3 ht hs hR
  have h4 := h1 ht
  rw [chartGauge_of_mem hs hR] at h4
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at h3
  have h5 : MDifferentiableAt I 𝓘(ℝ, R3) k (c t) :=
    (hk.smooth.contMDiffAt (k.open_source.mem_nhds hs)).mdifferentiableAt one_ne_zero
  have h7 := (h5.hasMFDerivAt.comp t (h2 ht).hasMFDerivAt).hasFDerivAt.hasDerivAt.deriv
  change deriv (fun t => k (c t)) t = _ at h7
  rw [h7]
  exact h4

end

end MathlibExt.KhesinClosed
