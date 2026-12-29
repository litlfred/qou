import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn

/-!
# The turn of the flat angle along an integral curve: `eventually_sub_eq`

One step towards `flatTurn_orbit`; see `FlatOrbit.lean`.

Archimedean step: T1 eventually_sub_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Two angles of one curve differ by a locally constant number. -/
lemma eventually_sub_eq {θ θ' : ℝ → ℝ} {A : Set ℝ} {s : ℝ} (h : ContinuousWithinAt θ A s)
    (h' : ContinuousWithinAt θ' A s) (hs : s ∈ A)
    (he : ∀ᶠ t in 𝓝[A] s, Circle.exp (θ t) = Circle.exp (θ' t)) :
    ∃ n : ℤ, ∀ᶠ t in 𝓝[A] s, θ t = θ' t + n * (2 * Real.pi) := by
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 (he.self_of_nhdsWithin hs)
  refine ⟨n, ?_⟩
  filter_upwards [he, h.eventually (Metric.ball_mem_nhds _ one_pos),
    h'.eventually (Metric.ball_mem_nhds _ one_pos)] with t h1 h2 h3
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h1
  rw [Real.dist_eq] at h2 h3
  have h4 : |((m - n : ℤ) : ℝ) * (2 * Real.pi)| < 2 := by
    have : ((m - n : ℤ) : ℝ) * (2 * Real.pi) = (θ t - θ s) - (θ' t - θ' s) := by
      push_cast; rw [hm, hn]; ring
    rw [this]; exact (abs_sub _ _).trans_lt (by linarith)
  have h5 : m - n = 0 := by
    by_contra h6
    have h7 : (1 : ℝ) ≤ |((m - n : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs h6
    rw [abs_mul, abs_of_pos Real.two_pi_pos] at h4
    nlinarith [Real.pi_gt_three]
  rw [hm, sub_eq_zero.1 h5]

end

end MathlibExt.KhesinClosed
