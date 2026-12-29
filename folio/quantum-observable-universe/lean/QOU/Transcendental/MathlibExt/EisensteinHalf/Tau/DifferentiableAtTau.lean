import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.HasDerivAtLogRay

/-!
# A double series over a quadrant: `differentiableAt_tau`

A step of `Tau`.

Archimedean step: T2 differentiableAt_tau
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem differentiableAt_tau {b : ℂ} (h : b ∈ cutImag) : DifferentiableAt ℂ tau b := by
  obtain ⟨-, h0, h1, h2, -⟩ := hasDerivAt_log_ray h zero_le_one
  simp only [ofReal_one, mul_one] at h1 h2
  unfold tau
  refine DifferentiableAt.sub (DifferentiableAt.add ?_ ?_) (DifferentiableAt.clog ?_ h2)
  · exact (differentiableAt_const _).div (by fun_prop) (mul_ne_zero two_ne_zero h0)
  · exact (differentiableAt_const _).div (by fun_prop) (mul_ne_zero two_ne_zero h1)
  · exact (differentiableAt_const _).add ((differentiableAt_const _).div differentiableAt_id h0)

end MathlibExt.EisensteinHalf
