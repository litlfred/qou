import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeIdentity
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The edge length as a logarithm of sines

At a critical point of the phase function, the exponential of the length of an edge is a product of
sines, and the sign of the logarithm is that of `sin 2πθ` for the angle at the edge.

Archimedean step: T3 edge_log
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The cofactor of an edge, in the angles at a critical point. -/
theorem cofactor_angles {x y z w x' y' z' w' : ℝ}
    (hsum : x + y + (z + w) + (x' + y' + (z' + w')) = 2 * π) :
    (-cos (x' + x + (z' + w)) + -cos (x + y + (z + w)) * -cos (x' + y + (z' + z))) *
        (-cos (y' + x + (z' + z)) + -cos (x + y + (z + w)) * -cos (y' + y + (z' + w))) +
      (1 - (-cos (x + y + (z + w))) ^ 2) *
        (-cos (x' + y + (z' + z)) * -cos (y' + y + (z' + w)) + -cos (x' + y' + (z + w))) =
      cos (x - y) * cos (z' - w') + cos (x' - y') * cos (z - w) -
        cos (x + y + (z + w)) * (cos (x - y) * cos (x' - y') + cos (z - w) * cos (z' - w')) -
          sin (x + y + (z + w)) ^ 2 * cos (x' + y' + (z + w)) := by
  have pr : ∀ a b : ℝ, 2 * (cos a * cos b) = cos (a + b) + cos (a - b) := by
    intro a b; rw [cos_add, cos_sub]; ring
  have hM : x' + y' + x + y + z + w + 2 * z' = 2 * π + (z' - w') := by linarith
  have h1 : cos (x' + x + (z' + w)) * cos (y' + x + (z' + z)) +
      cos (x' + y + (z' + z)) * cos (y' + y + (z' + w)) =
        cos (x - y) * cos (z' - w') + cos (x' - y') * cos (z - w) := by
    have e1 := pr (x' + x + (z' + w)) (y' + x + (z' + z))
    have e2 := pr (x' + y + (z' + z)) (y' + y + (z' + w))
    rw [show x' + x + (z' + w) + (y' + x + (z' + z)) = (z' - w') + (x - y) + 2 * π by linarith,
      cos_add_two_pi, show x' + x + (z' + w) - (y' + x + (z' + z)) = (x' - y') - (z - w) by ring]
      at e1
    rw [show x' + y + (z' + z) + (y' + y + (z' + w)) = (z' - w') - (x - y) + 2 * π by linarith,
      cos_add_two_pi, show x' + y + (z' + z) - (y' + y + (z' + w)) = (x' - y') + (z - w) by ring]
      at e2
    have e3 := pr (z' - w') (x - y)
    have e4 := pr (x' - y') (z - w)
    linarith
  have h2 : cos (x' + x + (z' + w)) * cos (y' + y + (z' + w)) +
      cos (x' + y + (z' + z)) * cos (y' + x + (z' + z)) =
        cos (x - y) * cos (x' - y') + cos (z - w) * cos (z' - w') := by
    have e1 := pr (x' + x + (z' + w)) (y' + y + (z' + w))
    have e2 := pr (x' + y + (z' + z)) (y' + x + (z' + z))
    rw [show x' + x + (z' + w) + (y' + y + (z' + w)) = (z' - w') - (z - w) + 2 * π by linarith,
      cos_add_two_pi, show x' + x + (z' + w) - (y' + y + (z' + w)) = (x' - y') + (x - y) by ring]
      at e1
    rw [show x' + y + (z' + z) + (y' + x + (z' + z)) = (z' - w') + (z - w) + 2 * π by linarith,
      cos_add_two_pi, show x' + y + (z' + z) - (y' + x + (z' + z)) = (x' - y') - (x - y) by ring]
      at e2
    have e3 := pr (z' - w') (z - w)
    have e4 := pr (x' - y') (x - y)
    linarith
  have h3 := sin_sq_add_cos_sq (x + y + (z + w))
  linear_combination h1 - cos (x + y + (z + w)) * h2 + cos (x' + y' + (z + w)) * h3

/-- The diagonal cofactor, as a product of four sines. -/
theorem diagonal_angles (a b c : ℝ) :
    1 - (-cos (2 * a)) ^ 2 - (-cos (2 * b)) ^ 2 - (-cos (2 * c)) ^ 2 -
      2 * -cos (2 * a) * -cos (2 * b) * -cos (2 * c) =
        4 * (sin (a + b + c) * (sin (b + c - a) * sin (a + c - b) * sin (a + b - c))) := by
  have e1 : 2 * (sin (a + b + c) * sin (b + c - a)) = cos (2 * a) - cos (2 * b + 2 * c) := by
    rw [show 2 * a = (a + b + c) - (b + c - a) by ring,
      show 2 * b + 2 * c = (a + b + c) + (b + c - a) by ring,
      cos_sub (a + b + c), cos_add (a + b + c)]; ring
  have e2 : 2 * (sin (a + c - b) * sin (a + b - c)) = cos (2 * b - 2 * c) - cos (2 * a) := by
    rw [← cos_neg (2 * b - 2 * c), show -(2 * b - 2 * c) = (a + c - b) - (a + b - c) by ring,
      show 2 * a = (a + c - b) + (a + b - c) by ring, cos_sub (a + c - b),
      cos_add (a + c - b)]; ring
  have h1 := sin_sq_add_cos_sq (2 * b)
  have h2 := sin_sq_add_cos_sq (2 * c)
  calc _ = (cos (2 * a) - cos (2 * b + 2 * c)) * (cos (2 * b - 2 * c) - cos (2 * a)) := by
        rw [cos_add, cos_sub]
        linear_combination (-sin (2 * c) ^ 2) * h1 + (cos (2 * b) ^ 2 - 1) * h2
    _ = _ := by rw [← e1, ← e2]; ring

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
