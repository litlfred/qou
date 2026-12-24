import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeIdentity
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The edge length as a logarithm of sines: `log_ratio`

A step of `EdgeLog.lean`.

Archimedean step: T3 log_ratio
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The logarithm of a ratio whose symmetric part is that of `s ^ 2`. -/
theorem log_ratio {U W S c s v Z : ℝ} (hU : 0 < U) (hW : 0 < W) (hZ : 0 < Z)
    (h2 : 4 * (U - W) = 4 * S * Z) (hq : (U + W) ^ 2 = 4 * c ^ 2 * (U * W))
    (hs : 0 < s) (hs1 : s ≤ 1) (hsc : s ^ 2 + 1 = 2 * s * c)
    (hSv : S = -sin (2 * π * v)) (hv : |v| < 1 / 2) :
    v * (log U - log W) = 2 * |v| * log s := by
  have hs2 : (s ^ 2 + 1) ^ 2 = 4 * c ^ 2 * s ^ 2 := by rw [hsc]; ring
  have hprod : (U - W * s ^ 2) * (U * s ^ 2 - W) = 0 := by
    linear_combination s ^ 2 * hq - U * W * hs2
  obtain ⟨hv1, hv2⟩ := abs_lt.1 hv
  have hs1' : s ^ 2 ≤ 1 := by nlinarith
  rcases lt_trichotomy v 0 with h | h | h
  · have : 0 < S := by
      rw [hSv, ← sin_neg]
      exact sin_pos_of_pos_of_lt_pi (by nlinarith [pi_pos]) (by nlinarith [pi_pos])
    have h3 : W < U := by nlinarith [mul_pos this hZ]
    have h4 : U * s ^ 2 = W := by
      rcases mul_eq_zero.1 hprod with h5 | h5
      · nlinarith
      · linarith
    rw [abs_of_neg h, ← h4, log_mul hU.ne' (pow_pos hs 2).ne', log_pow]
    push_cast; ring
  · rw [h]; simp
  · have : S < 0 := by
      rw [hSv]
      exact neg_neg_of_pos (sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [pi_pos]))
    have h3 : U < W := by nlinarith [mul_pos (neg_pos.2 this) hZ]
    have h4 : U = W * s ^ 2 := by
      rcases mul_eq_zero.1 hprod with h5 | h5
      · linarith
      · nlinarith
    rw [abs_of_pos h, h4, log_mul hW.ne' (pow_pos hs 2).ne', log_pow]
    push_cast; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
