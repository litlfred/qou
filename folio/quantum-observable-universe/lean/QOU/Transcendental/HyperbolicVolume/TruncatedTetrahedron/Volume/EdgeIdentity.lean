import QOU.Core.HyperbolicVolume.CriticalAngles
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The critical-point equation and the edge lengths

The angles `x, y, x', y'` are the differences `π (x₀ - Tᵢ)` and `z, w, z', w'` the differences
`π (Qₘ - x₀)` at a critical point `x₀` of the phase function.

Archimedean step: T3 edge_identity
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- Four sines, as a quadratic form in two cosines. -/
theorem four_sines (x y z w : ℝ) :
    4 * (sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z))) =
      cos (x - y) ^ 2 + cos (z - w) ^ 2 -
        2 * cos (x + y + (z + w)) * cos (x - y) * cos (z - w) - sin (x + y + (z + w)) ^ 2 := by
  have h1 : 2 * (sin (x + z) * sin (y + w)) =
      cos ((x - y) + (z - w)) - cos (x + y + (z + w)) := by
    rw [show (x - y) + (z - w) = (x + z) - (y + w) by ring,
      show x + y + (z + w) = (x + z) + (y + w) by ring, cos_sub, cos_add (x + z)]; ring
  have h2 : 2 * (sin (x + w) * sin (y + z)) =
      cos ((x - y) - (z - w)) - cos (x + y + (z + w)) := by
    rw [show (x - y) - (z - w) = (x + w) - (y + z) by ring,
      show x + y + (z + w) = (x + w) + (y + z) by ring, cos_sub, cos_add (x + w)]; ring
  rw [cos_add (x - y)] at h1
  rw [cos_sub (x - y)] at h2
  have s1 := sin_sq_add_cos_sq (x - y)
  have s2 := sin_sq_add_cos_sq (z - w)
  have s3 := sin_sq_add_cos_sq (x + y + (z + w))
  calc _ = (2 * (sin (x + z) * sin (y + w))) * (2 * (sin (x + w) * sin (y + z))) := by ring
    _ = _ := by
      rw [h1, h2]
      linear_combination (-sin (z - w) ^ 2) * s1 + (cos (x - y) ^ 2 - 1) * s2 + s3

theorem two_sines (x y : ℝ) : cos (x - y) = cos (x + y) + 2 * (sin x * sin y) := by
  rw [cos_sub, cos_add]; ring

/-- **The edge identity.** -/
theorem edge_identity {x y z w x' y' z' w' : ℝ}
    (hsum : x + y + (z + w) + (x' + y' + (z' + w')) = 2 * π)
    (hcrit : sin x * sin y * (sin x' * sin y') = sin z * sin w * (sin z' * sin w')) :
    4 * (sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z)) * (sin x' * sin y') ^ 2 +
        sin (x' + z') * sin (y' + w') * (sin (x' + w') * sin (y' + z')) * (sin z * sin w) ^ 2) =
      2 * (cos (x - y) * cos (z' - w') + cos (x' - y') * cos (z - w) -
        cos (x + y + (z + w)) * (cos (x - y) * cos (x' - y') + cos (z - w) * cos (z' - w')) -
          sin (x + y + (z + w)) ^ 2 * cos (x' + y' + (z + w))) *
            (sin x' * sin y' * (sin z * sin w)) ∧
    4 * (sin (x + z) * sin (y + w) * (sin (x + w) * sin (y + z)) * (sin x' * sin y') ^ 2 -
        sin (x' + z') * sin (y' + w') * (sin (x' + w') * sin (y' + z')) * (sin z * sin w) ^ 2) =
      4 * sin (x + y + (z + w)) * (sin x' * sin y' * (sin z * sin w) *
        (sin z' * sin w' * sin (z + w) + sin x' * sin y' * sin (x + y) +
          sin x * sin y * sin (x' + y') + sin z * sin w * sin (z' + w'))) := by
  have hP : x' + y' + (z' + w') = 2 * π - (x + y + (z + w)) := by linarith
  have hc : cos (x' + y' + (z' + w')) = cos (x + y + (z + w)) := by rw [hP, cos_two_pi_sub]
  have hs : sin (x' + y' + (z' + w')) = -sin (x + y + (z + w)) := by rw [hP, sin_two_pi_sub]
  have hN := four_sines x y z w
  have hM := four_sines x' y' z' w'
  rw [hc, hs, neg_sq] at hM
  rw [two_sines x y, two_sines z w] at hN
  rw [two_sines x' y', two_sines z' w'] at hM
  rw [two_sines x y, two_sines z w, two_sines x' y', two_sines z' w']
  have p1 : cos (x + y) - cos (x + y + (z + w)) * cos (z + w) =
      sin (x + y + (z + w)) * sin (z + w) := by
    conv_lhs => rw [show x + y = (x + y + (z + w)) - (z + w) by ring, cos_sub]
    rw [show x + y + (z + w) - (z + w) + (z + w) = x + y + (z + w) by ring]; ring
  have p2 : cos (z + w) - cos (x + y + (z + w)) * cos (x + y) =
      sin (x + y + (z + w)) * sin (x + y) := by
    conv_lhs => rw [show z + w = (x + y + (z + w)) - (x + y) by ring, cos_sub]
    rw [show x + y + (x + y + (z + w) - (x + y)) = x + y + (z + w) by ring]; ring
  have p3 : cos (z' + w') - cos (x + y + (z + w)) * cos (x' + y') =
      -(sin (x + y + (z + w)) * sin (x' + y')) := by
    rw [← hc, ← neg_mul, ← hs]
    conv_lhs => rw [show z' + w' = (x' + y' + (z' + w')) - (x' + y') by ring, cos_sub]
    rw [show x' + y' + (x' + y' + (z' + w') - (x' + y')) = x' + y' + (z' + w') by ring]; ring
  have p4 : cos (x' + y') - cos (x + y + (z + w)) * cos (z' + w') =
      -(sin (x + y + (z + w)) * sin (z' + w')) := by
    rw [← hc, ← neg_mul, ← hs]
    conv_lhs => rw [show x' + y' = (x' + y' + (z' + w')) - (z' + w') by ring, cos_sub]
    rw [show x' + y' + (z' + w') - (z' + w') + (z' + w') = x' + y' + (z' + w') by ring]; ring
  have q : ∀ a b : ℝ, cos a ^ 2 + cos b ^ 2 - 2 * cos (a + b) * cos a * cos b = sin (a + b) ^ 2 := by
    intro a b
    have h1 := sin_sq_add_cos_sq a
    have h2 := sin_sq_add_cos_sq b
    rw [cos_add, sin_add]
    linear_combination (-cos b ^ 2) * h1 - cos a ^ 2 * h2
  have q1 := q (x' + y') (z' + w')
  rw [hc, hs, neg_sq] at q1
  have b0 : -(cos (x + y) * sin (x' + y') + cos (z + w) * sin (z' + w')) =
      sin (x + y + (z + w)) * cos (x' + y' + (z + w)) := by
    have e1 : 2 * (cos (x + y) * sin (x' + y')) = sin (x + y + (x' + y')) - sin (x + y - (x' + y')) := by
      rw [sin_add (x + y), sin_sub (x + y)]; ring
    have e2 : 2 * (cos (z + w) * sin (z' + w')) = sin (z + w + (z' + w')) - sin (z + w - (z' + w')) := by
      rw [sin_add (z + w), sin_sub (z + w)]; ring
    have e3 : 2 * (sin (x + y + (z + w)) * cos (x' + y' + (z + w))) =
        sin (z + w - (z' + w')) + sin (x + y - (x' + y')) := by
      rw [show z + w - (z' + w') = (x + y + (z + w)) + (x' + y' + (z + w)) - 2 * π by linarith,
        sin_sub_two_pi, sin_add (x + y + (z + w)),
        show x + y - (x' + y') = (x + y + (z + w)) - (x' + y' + (z + w)) by ring,
        sin_sub (x + y + (z + w))]
      ring
    have e4 : sin (z + w + (z' + w')) = -sin (x + y + (x' + y')) := by
      rw [show z + w + (z' + w') = 2 * π - (x + y + (x' + y')) by linarith, sin_two_pi_sub]
    linarith
  refine critical_edge hcrit (q (x + y) (z + w)) q1 ?_ p1 p2 p3 p4 hN hM
  linear_combination cos (x + y) * p3 + cos (z + w) * p4 + sin (x + y + (z + w)) * b0

end QOU.HyperbolicVolume.TruncatedTetrahedron
