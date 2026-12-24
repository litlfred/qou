import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.HasFDerivAtRadialTransport
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `isUnit_radialTransport`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]
variable [CompleteSpace A]

/-- Radial transport is invertible at every point of a star-shaped domain. -/
theorem isUnit_radialTransport {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {D : Set E} {c x : E} (hstar : StarConvex ℝ c D) (hfl : IsFlatOn ω ω' D) (hx : x ∈ D) :
    IsUnit (radialTransport ω c x) := by
  have hXc : ContinuousOn (radialX ω c x) (Icc 0 1) := continuousOn_radialX fun t ht =>
    (hfl.hasFDerivAt _ (seg_mem_of_starConvex hstar hx ht)).continuousAt
  obtain ⟨U, hU⟩ := exists_isFundSol hXc
  rw [radialTransport_eq hXc hU]
  exact hU.isUnit hXc 1 ⟨zero_le_one, le_rfl⟩

end KZHolonomy
