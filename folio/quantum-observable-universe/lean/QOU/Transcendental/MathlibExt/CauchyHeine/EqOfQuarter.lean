import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Convex

/-!
# From a quarter disc to a half disc

One step of the chain in `FurtherSingularities.lean`.

The identity theorem on the lower half of a disc, which is convex.

Archimedean step: T2 eq_of_quarter
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- Two holomorphic functions on the lower half disc that agree on one of its two quarters are equal. -/
theorem eq_of_quarter {f g : ℂ → ℂ} {s σ : ℝ} (hs : 0 < s) (hσ : |σ| = 1)
    (hf : DifferentiableOn ℂ f (Metric.ball 0 s ∩ {η | η.im < 0}))
    (hg : DifferentiableOn ℂ g (Metric.ball 0 s ∩ {η | η.im < 0}))
    (h : ∀ η ∈ Metric.ball (0 : ℂ) s, η.im < 0 → 0 < σ * η.re → f η = g η) :
    ∀ η ∈ Metric.ball (0 : ℂ) s, η.im < 0 → f η = g η := by
  have o1 : IsOpen {η : ℂ | η.im < 0} := isOpen_lt continuous_im continuous_const
  have o : IsOpen (Metric.ball (0 : ℂ) s ∩ {η | η.im < 0}) := Metric.isOpen_ball.inter o1
  have c : IsPreconnected (Metric.ball (0 : ℂ) s ∩ {η | η.im < 0}) :=
    ((convex_ball 0 s).inter (convex_halfSpace_im_lt 0)).isPreconnected
  obtain ⟨p, hp⟩ : ∃ p : ℂ, p = (σ * (s / 4) : ℝ) + ((-(s / 4) : ℝ) : ℂ) * I := ⟨_, rfl⟩
  have pr : p.re = σ * (s / 4) := by rw [hp]; simp
  have pi : p.im = -(s / 4) := by rw [hp]; simp
  have s2 : σ * σ = 1 := by rw [← abs_mul_abs_self, hσ, mul_one]
  have pb : p ∈ Metric.ball (0 : ℂ) s := by
    rw [mem_ball_zero_iff]
    refine (norm_le_abs_re_add_abs_im p).trans_lt ?_
    rw [pr, pi, abs_mul, hσ, abs_neg, abs_of_pos (by linarith)]; linarith
  have pm : p.im < 0 := by rw [pi]; linarith
  have pq : 0 < σ * p.re := by rw [pr, ← mul_assoc, s2]; linarith
  have near : f =ᶠ[𝓝 p] g := by
    have o3 : ∀ᶠ η : ℂ in 𝓝 p, 0 < σ * η.re :=
      (continuous_const.mul continuous_re).continuousAt.eventually (lt_mem_nhds pq)
    filter_upwards [o.mem_nhds ⟨pb, pm⟩, o3] with η h1 h2 using h η h1.1 h1.2 h2
  intro η h1 h2
  exact (hf.analyticOnNhd o).eqOn_of_preconnected_of_eventuallyEq (hg.analyticOnNhd o) c ⟨pb, pm⟩ near ⟨h1, h2⟩

end Complex.CauchyHeine
