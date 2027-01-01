import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatLiftBound

/-!
# A bound for the winding number

Let the closed curve `η` lie in the ball of radius `ρ` of the chart `k`. The winding number of `η`
along a loop `a` is at most four times the integral of `|gauss|` over `η` and the part of `a` in a
larger ball of the chart (`windingNo_bound`). Off that ball the circle map of `η` stays in the
right half plane. The angle is composed with a map `flat` that is constant where the cosine is
positive.

Archimedean step: T2 windingNo_bound function whose local variation is bounded by an integral
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

section bound

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))
include hk hη ha hd
variable {ρ B R : ℝ} (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
  (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R)
include hρ hB0 hB hR

/-- **The winding number of a loop is bounded by an integral over the part of the loop in a ball of
the chart.** -/
theorem windingNo_bound (hc : a 1 = a 0) :
    |windingNo k 1 η a 1| ≤ 4 * ∫ s in inBall k R a, |lineDens 1 (fun t => k (a t)) η s| := by
  obtain ⟨θ, h1, h2, h3⟩ := isVar_windingNo hk.target hη (continuousOn_of_piecewise ha) hd
  have h4 := flat_lift_bound hk hη ha hd hρ hB0 hB hR h1 h2
  obtain ⟨n, hn⟩ := exists_int_windingNo hk.target hη zero_le_one (continuousOn_of_piecewise ha)
    hc hd
  have h5 : θ 1 = θ 0 + n * (2 * Real.pi) := by rw [← hn]; linarith
  rw [h5, flat_period, abs_mul, abs_of_pos Real.two_pi_pos] at h4
  rw [hn]
  have := Real.pi_pos
  refine le_of_mul_le_mul_right (a := 2 * Real.pi) ?_ Real.two_pi_pos
  linarith

end bound

end

end MathlibExt.KhesinClosed
