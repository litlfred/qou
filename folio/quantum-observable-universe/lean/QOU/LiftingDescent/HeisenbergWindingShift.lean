import QOU.LiftingDescent.HeisenbergIteratedIntegral
import Mathlib.Tactic.LinearCombination

/-!
# The doubled symmetric coordinate and the winding shift, over any commutative ring

Carl (Jan 1 2027): state the tile identity over a commutative ring `R`, not over `ℚ`.

In the Heisenberg group over `R` (product `(a, b, c) * (a', b', c') = (a + a', b + b', c + c' + a b')`,
see `HeisenbergIteratedIntegral`) the symmetric coordinate `c − a b / 2` needs `½`. Its double

  `symm2 (a, b, c) = 2 c − a b`

needs nothing. Everything below holds in every commutative ring.

* `symm2_hmul`: `symm2 (x y) = symm2 x + symm2 y + (a b' − a' b)`, the doubled signed area.
* `symm2_hinv`: `symm2 x⁻¹ = − symm2 x`. Reversing a path (the mirror) negates it.
* `symm2_winding_shift`: multiplying on the left by a winding `(u, v, 0)` gives
  `symm2 ((u, v, 0) (a, b, c)) = symm2 (a, b, c) + (u b − v a) − u v`.

## Reading (not formalised here)

One ideal tetrahedron of shape `z` has holonomy `(a, b, c) = (−log(1−z), log z, Li₂ z)` along
the path from `0` to `z` in the connection `dt/(1−t), dt/t`. Then `symm2 = 2 L(z)`, twice Rogers'
dilogarithm. Winding `q₁` times round the charge line at `1` and `q₀` times round the one at `0`
is `(u, v) = (2πi q₁, 2πi q₀)`, and `symm2_winding_shift` becomes
`2 L(z) + 2πi (q₁ log z + q₀ log(1−z)) + 4π² q₀ q₁`. Halved, this is Neumann's
`R(z; p, q)` (Geom. Topol. 8 (2004), the flattening), with `p = 2 q₀`, `q = 2 q₁`, up to his
constant `−π²/6` and modulo `π²`. The analytic identifications (the iterated integral equals
`Li₂`, and Neumann's normalisation) are ordinary analysis and live outside this file.

No `sorry`.
-/

namespace QOU.LiftingDescent.HeisenbergWindingShift

open QOU.LiftingDescent.HeisenbergIteratedIntegral

variable {R : Type*} [CommRing R]

/-- Doubled symmetric coordinate `2 c − a b` of a Heisenberg element `(a, b, c)`. -/
def symm2 (x : R × R × R) : R := 2 * x.2.2 - x.1 * x.2.1

/-- The doubled symmetric coordinate of a product is the sum plus the doubled signed area. -/
theorem symm2_hmul (x y : R × R × R) :
    symm2 (hmul x y) = symm2 x + symm2 y + (x.1 * y.2.1 - y.1 * x.2.1) := by
  obtain ⟨a, b, c⟩ := x
  obtain ⟨a', b', c'⟩ := y
  simp only [symm2, hmul]
  ring

/-- Reversing a path negates the doubled symmetric coordinate (the mirror). -/
theorem symm2_hinv (x : R × R × R) : symm2 (hinv x) = - symm2 x := by
  obtain ⟨a, b, c⟩ := x
  simp only [symm2, hinv]
  ring

/-- The winding shift: a winding `(u, v, 0)` inserted at the base point. -/
theorem symm2_winding_shift (u v a b c : R) :
    symm2 (hmul (u, v, 0) (a, b, c)) = symm2 (a, b, c) + (u * b - v * a) - u * v := by
  simp only [symm2, hmul]
  ring

/-- A pure winding has doubled symmetric coordinate `− u v`. -/
theorem symm2_winding (u v : R) : symm2 ((u, v, 0) : R × R × R) = - (u * v) := by
  simp only [symm2]
  ring

/-- When `2` is a unit the undoubled symmetric coordinate `c − a b / 2` satisfies the halved
shift. Corollary of `symm2_winding_shift`; `ℚ`, `ℝ`, `ℂ` are instances. -/
theorem symm_winding_shift_of_invertible [Invertible (2 : R)] (u v a b c : R) :
    let y := hmul (u, v, 0) (a, b, c)
    y.2.2 - ⅟2 * (y.1 * y.2.1) =
      (c - ⅟2 * (a * b)) + ⅟2 * (u * b - v * a) - ⅟2 * (u * v) := by
  simp only [hmul]
  have h : (2 : R) * ⅟2 = 1 := mul_invOf_self 2
  linear_combination (-(u * b)) * h

end QOU.LiftingDescent.HeisenbergWindingShift
