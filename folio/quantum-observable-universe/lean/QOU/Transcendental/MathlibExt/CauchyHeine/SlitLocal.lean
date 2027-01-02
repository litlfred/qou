import QOU.Transcendental.MathlibExt.CauchyHeine.SlitContinuation
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The singularity of a slit continuation at `0`

One step of the chain in `SeveralSaddles.lean`. The behaviour at `0` is known for `Re δ > 0`. Both sides are holomorphic
on the slit disc, which is connected.

Archimedean step: T3 IsSlitContinuation.local_eq
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **At `0` a slit continuation is `c/δ + B(δ) log δ` up to a holomorphic function**, once this is known for the
Laplace integral, that is for `Re δ > 0`. -/
theorem IsSlitContinuation.local_eq {r s₀ : ℝ} {c : ℂ} {F Φ B : ℂ → ℂ} (h : IsSlitContinuation r F Φ) (h0 : 0 < s₀)
    (dB : DifferentiableOn ℂ B (Metric.ball 0 s₀))
    (loc : ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧ ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
      ∫ t in Ioc 0 r, F (-(t : ℂ)) * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) = c / δ + B δ * log δ + h δ) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball 0 s₀) ∧
      ∀ δ ∈ Metric.ball (0 : ℂ) s₀, δ ∈ slitPlane → Φ δ = c / δ + B δ * log δ + h δ := by
  obtain ⟨dΦ, e0, -⟩ := h
  obtain ⟨h, dh, hh⟩ := loc
  refine ⟨h, dh, ?_⟩
  have o : IsOpen (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) := Metric.isOpen_ball.inter isOpen_slitPlane
  have pm : ((s₀ / 2 : ℝ) : ℂ) ∈ Metric.ball (0 : ℂ) s₀ ∩ slitPlane :=
    ⟨by rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (by linarith)]; linarith,
      ofReal_mem_slitPlane.2 (by linarith)⟩
  have st : StarConvex ℝ ((s₀ / 2 : ℝ) : ℂ) (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) :=
    StarConvex.inter ((convex_ball (0 : ℂ) s₀).starConvex pm.1) (starConvex_ofReal_slitPlane (by linarith))
  have pc := (st.isPathConnected pm).isConnected.isPreconnected
  have d1 : DifferentiableOn ℂ (fun δ => c / δ + B δ * log δ + h δ) (Metric.ball (0 : ℂ) s₀ ∩ slitPlane) :=
    fun δ hδ => (((differentiableAt_const c).div differentiableAt_id
      (slitPlane_ne_zero hδ.2)).differentiableWithinAt.add
      ((dB.mono inter_subset_left δ hδ).mul
        (differentiableAt_log hδ.2).differentiableWithinAt)).add (dh.mono inter_subset_left δ hδ)
  have near : Φ =ᶠ[𝓝 ((s₀ / 2 : ℝ) : ℂ)] fun δ => c / δ + B δ * log δ + h δ := by
    filter_upwards [o.mem_nhds pm, (isOpen_lt continuous_const continuous_re).mem_nhds
      (show (0 : ℝ) < ((s₀ / 2 : ℝ) : ℂ).re by rw [ofReal_re]; linarith)] with δ h2 h3
    rw [← e0 δ h3, hh δ h2.1 h3]
  exact fun δ h2 h3 => ((dΦ.mono inter_subset_right).analyticOnNhd o).eqOn_of_preconnected_of_eventuallyEq
    (d1.analyticOnNhd o) pc pm near ⟨h2, h3⟩

end Complex.CauchyHeine
