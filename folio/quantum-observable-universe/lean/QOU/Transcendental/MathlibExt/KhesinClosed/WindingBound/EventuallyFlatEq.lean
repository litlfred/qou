import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.PhaseAlongOpen

/-!
# A bound for the winding number: `eventually_flat_eq`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 eventually_flat_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- `flat` is constant along a curve near a time at which the cosine is positive. -/
lemma eventually_flat_eq {θ : ℝ → ℝ} {A : Set ℝ} {s : ℝ} (h : ContinuousWithinAt θ A s)
    (hs : 0 < Real.cos (θ s)) : ∀ᶠ t in 𝓝[A] s, flat (θ t) = flat (θ s) := by
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhds_iff.1
    (Real.continuous_cos.continuousAt.eventually (lt_mem_nhds hs))
  filter_upwards [h.eventually (Metric.ball_mem_nhds _ hε)] with t ht
  refine flat_eq fun u hu => (h1 ?_ : 0 < Real.cos u).le
  exact (convex_ball (θ s) ε).ordConnected.uIcc_subset (Metric.mem_ball_self hε) ht hu

end MathlibExt.KhesinClosed
