/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Knot.FenchelPolygon
import Mathlib.Geometry.Euclidean.Triangle

/-!
# Milnor's bound is sharp for one bridge: a triangle has total curvature exactly `2π`

A step of bean `qou-63xn` (`prop:milnor-total-curvature-bridge`, Milnor 1950). Fenchel's bound
`2π ≤ K` for closed polygons is `two_pi_le_cycCurv` (`FenchelPolygon.lean`). This file shows the
bound is attained by every triangle, so over closed polygons the infimum of the total curvature is
exactly `2π`. That is the equality `inf K = 2π·b` of the block for `b = 1`, read on polygons.

Proof: the turning angle at a vertex is `π` minus the interior angle
(`InnerProductGeometry.angle_neg_left`), and the interior angles of a triangle sum to `π`
(`EuclideanGeometry.angle_add_angle_add_angle_eq_pi`), so the turning angles sum to `3π − π`.

Archimedean step: T3 `cycCurv_triangle`. The infimum statement is in
`QOU.Transcendental.Knot.MilnorTriangleSharp.IsLeastTwoPi`, one archimedean step per module.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Knot.MilnorTriangleSharp

open Real InnerProductGeometry QOU.Transcendental.Knot.FenchelPolygon

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- **A triangle has total curvature `2π`.** For edges `a`, `b`, `c = -(a + b)` with `a ≠ 0`, `∠(a, b) + ∠(b, c) + ∠(c, a) = 2π`. -/
theorem cycCurv_triangle {a : V} (b : V) (ha : a ≠ 0) :
    cycCurv [a, b, -(a + b)] = 2 * π := by
  have hsum := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (p₁ := (0 : V)) (p₂ := a)
    (a + b) ha
  simp only [EuclideanGeometry.angle, vsub_eq_sub, zero_sub, sub_zero, add_sub_cancel_left,
    sub_add_cancel_left] at hsum
  have e1 : angle a b = π - angle (-a) b := by rw [angle_neg_left]; ring
  have e2 : angle b (-(a + b)) = π - angle (-b) (-(a + b)) := by rw [angle_neg_left]; ring
  have e3 : angle (-(a + b)) a = π - angle (a + b) a := by rw [angle_neg_left]
  simp only [cycCurv, List.cons_append, List.nil_append, chainCurv]
  rw [e1, e2, e3]
  linarith

end QOU.Transcendental.Knot.MilnorTriangleSharp
