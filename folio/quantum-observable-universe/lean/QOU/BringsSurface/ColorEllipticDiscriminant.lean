import QOU.BringsSurface.ColorEllipticStatement
import Mathlib.Tactic.Ring

/-!
# The colour cubic of Bring's surface: the branch points are simple

The discriminant of the colour cubic `F(X, z)` of `prop:color-elliptic` in `X` is `−D(z, 1)`, where
`D(z, w) = 16z⁶ + 24z⁵w + 35z⁴w² + 50z³w³ + 35z²w⁴ + 24zw⁵ + 16w⁶`
(`QOU.Brings.ColorEllipticStatement.disc_F`). This file adds, over any commutative ring:

* `sextic_bezout`: the Bézout identity `S·D + T·D′ = 8000` with explicit integer polynomials
  `S`, `T`, so `D` and its derivative have no common zero in any commutative ring in which
  `8000 ≠ 0` (`sextic_no_double_root`). In characteristic `0` the six zeros of `D` are simple.

With a simple zero of the discriminant, the fibre `y² = F(X, z₀)` of the family has a single node
(Kodaira type `I₁`), so its local monodromy is a Dehn twist. That step is the classical
Kodaira–Néron classification and is cited in the block, not formalised here.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ColorEllipticDiscriminant

variable {R : Type*} [CommRing R]

open QOU.Brings.ColorEllipticStatement in
/-- The sextic `D(z, 1)` of `ColorEllipticStatement`. -/
abbrev sextic (z : R) : R := D z 1

/-- Its formal derivative in `z`, written out term by term. -/
def sexticDeriv (z : R) : R := 96 * z ^ 5 + 120 * z ^ 4 + 140 * z ^ 3 + 150 * z ^ 2 + 70 * z + 24

/-- **Bézout certificate:** `S·D + T·D′ = 8000`. -/
theorem sextic_bezout (z : R) :
    (-9888 * z ^ 4 - 9288 * z ^ 3 + 2092 * z ^ 2 + 2182 * z + 2342) * sextic z
      + (1648 * z ^ 5 + 1960 * z ^ 4 + 725 * z ^ 3 + 1310 * z ^ 2 - 215 * z - 1228)
        * sexticDeriv z = 8000 := by
  simp only [sextic, sexticDeriv, QOU.Brings.ColorEllipticStatement.D]
  ring

/-- **No double zero.** A common zero of `D` and `D′` forces `8000 = 0`. -/
theorem sextic_no_double_root (z : R) (h0 : sextic z = 0) (h1 : sexticDeriv z = 0) :
    (8000 : R) = 0 := by
  have h := sextic_bezout z
  rw [h0, h1, mul_zero, mul_zero, add_zero] at h
  exact h.symm

end QOU.BringsSurface.ColorEllipticDiscriminant
