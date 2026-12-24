import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeLog.CofactorAngles
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeLog.DiagonalAngles
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeLog.LogRatio

/-!
# The edge length as a logarithm of sines

At a critical point of the phase function, the exponential of the length of an edge is a product of
sines, and the sign of the logarithm is that of `sin 2πθ` for the angle at the edge.

The other steps are in the modules of `EdgeLog/`, one theorem in each.

Archimedean step: T3 edge_log
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- **The edge length at a critical point.** -/
theorem edge_log {N M Yn Yd C S c s v P Z : ℝ} (hN : 0 < N) (hM : 0 < M) (hYn : 0 < Yn)
    (hYd : 0 < Yd) (hZ : 0 < Z) (h1 : 4 * (N * Yn ^ 2 + M * Yd ^ 2) = 2 * C * (Yn * Yd))
    (h2 : 4 * (N * Yn ^ 2 - M * Yd ^ 2) = 4 * S * Z) (hc : c ^ 2 * (16 * (N * M)) = C ^ 2)
    (hs : 0 < s) (hs1 : s ≤ 1) (hsc : s ^ 2 + 1 = 2 * s * c) (hS : S = sin P)
    (hP : P = π + 2 * π * v) (hv : |v| < 1 / 2) :
    v * (log N + 2 * log Yn - log M - 2 * log Yd) = 2 * |v| * log s := by
  have hU : 0 < N * Yn ^ 2 := mul_pos hN (pow_pos hYn 2)
  have hW : 0 < M * Yd ^ 2 := mul_pos hM (pow_pos hYd 2)
  have hlog : log N + 2 * log Yn - log M - 2 * log Yd =
      log (N * Yn ^ 2) - log (M * Yd ^ 2) := by
    rw [log_mul hN.ne' (pow_pos hYn 2).ne', log_mul hM.ne' (pow_pos hYd 2).ne', log_pow, log_pow]
    push_cast; ring
  rw [hlog]
  have hq : (N * Yn ^ 2 + M * Yd ^ 2) ^ 2 = 4 * c ^ 2 * (N * Yn ^ 2 * (M * Yd ^ 2)) := by
    linear_combination ((N * Yn ^ 2 + M * Yd ^ 2) / 4 + C * (Yn * Yd) / 8) * h1 -
      Yn ^ 2 * Yd ^ 2 / 4 * hc
  exact log_ratio hU hW hZ h2 hq hs hs1 hsc (by rw [hS, hP, add_comm, sin_add_pi]) hv

end QOU.HyperbolicVolume.TruncatedTetrahedron
