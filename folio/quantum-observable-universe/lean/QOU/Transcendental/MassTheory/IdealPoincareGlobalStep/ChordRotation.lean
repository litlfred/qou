/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Two chords from one point of the unit circle differ by a rotation

Three points `e^{2ia}`, `e^{2ib}`, `e^{2ic}` of the unit circle. The chord from the first to
the third is the chord from the first to the second, turned by the angle `c − b` and
rescaled by the ratio of the sines of the half arcs:

  `(e^{2ic} − e^{2ia}) · sin (b − a) = (e^{2ib} − e^{2ia}) · sin (c − a) · e^{i(c − b)}`.

This is the inscribed-angle theorem in the form the cusp link needs. The base triangle of
Milnor's chimney has vertices `e^{iθ}` with `θ = t, t + 2γ, t + 2γ + 2α`; with
`(a, b, c) = (t, t + 2γ, t + 2γ + 2α)/2` the two sides of the link triangle at the first
vertex differ by the turn `α`, the dihedral angle of the edge from `∞` to that vertex, and
the sines are positive when `0 < γ` and `γ + α < π`. With
`QOU.Core.CuspLinkTriangle.shadow_shape` this identifies the angles of every link triangle
with dihedral angles.

Half arcs are written as `a, b, c`, so the statement has no fractions.

Archimedean step: T3 chord_rotation

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex is a Euclidean triangle with the
--   dihedral angles as its angles)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex

/-- **Two chords from one point of the unit circle differ by a rotation** by the angle
`c − b` between their far ends (half arcs). -/
theorem chord_rotation (a b c : ℝ) :
    (Complex.exp (2 * c * I) - Complex.exp (2 * a * I)) * (Real.sin (b - a) : ℂ) =
      (Complex.exp (2 * b * I) - Complex.exp (2 * a * I)) * (Real.sin (c - a) : ℂ) *
        Complex.exp ((c - b) * I) := by
  push_cast
  simp only [Complex.sin, sub_mul, neg_mul, Complex.exp_sub, Complex.exp_neg]
  have h2 : ∀ x : ℝ, Complex.exp (2 * x * I) = Complex.exp (x * I) * Complex.exp (x * I) := by
    intro x; rw [← Complex.exp_add]; ring_nf
  rw [h2 a, h2 b, h2 c]
  have hA := Complex.exp_ne_zero (a * I)
  have hB := Complex.exp_ne_zero (b * I)
  have hC := Complex.exp_ne_zero (c * I)
  field_simp
  ring

end QOU.Archimedean.IdealPoincareGlobalStep
