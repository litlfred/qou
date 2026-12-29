import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.TaylorLe
import MathlibExt.CurvePieces.Times

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `abs_gauss_le_det`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 abs_gauss_le_det
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct

/-- Gauss's density is at most the volume divided by the cube of the distance. -/
lemma abs_gauss_le_det (x y u v : E3) : |gauss x y u v| ≤ |det3 (x - y) u v| / ‖x - y‖ ^ 3 := by
  have e : gauss x y u v = (4 * Real.pi)⁻¹ * (nrm (x - y))⁻¹ ^ 3 * det3 (x - y) u v := by
    rw [gauss, bsK, smul_dotProduct, smul_eq_mul, det3]
  have h0 : ‖x - y‖ ≤ nrm (x - y) :=
    (pi_norm_le_iff_of_nonneg (nrm_nonneg _)).2 fun i => abs_apply_le_nrm _ i
  have h1 : (4 * Real.pi)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [Real.two_le_pi])
  have h2 : 0 ≤ (4 * Real.pi)⁻¹ := by positivity
  have h3 := nrm_nonneg (x - y)
  rw [e, abs_mul, abs_of_nonneg (by positivity)]
  rcases (norm_nonneg (x - y)).eq_or_lt with h | h
  · have : x - y = 0 := norm_eq_zero.1 h.symm
    rw [this]; simp [nrm]
  · rw [div_eq_inv_mul, inv_pow]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    calc _ ≤ 1 * (nrm (x - y) ^ 3)⁻¹ := by gcongr
      _ ≤ (‖x - y‖ ^ 3)⁻¹ := by rw [one_mul]; gcongr

end MathlibExt.KhesinClosed
