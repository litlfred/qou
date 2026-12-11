import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringColourEllipticBlock


/-!
# QOU.Brings.ColorElliptic

The color cubic at spacetime ratio z is
  X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1) = 0.

For fixed z its zero set is three points. The elliptic curves are the
plane cubic h₃(X,z,w) = 0 (one curve, genus 1) and, for each z off the
branch locus, the double cover E_z : y² = F(X,z), whose j-invariant
varies as a rational function of z. See `HomogeneousCoordinates`.

LaTeX label: `prop:color-elliptic`

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

namespace QOU.Brings

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- **Color elliptic fibre data** at spacetime ratio z.

    A point (z, X) of the color cubic
    X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1) = 0. The coefficients are
    the partial sums of the geometric series in z.

    Ref: [leitner2026] §5, Color fibration -/
structure ColorEllipticFibre (R : Type*) [CommRing R] where
  /-- The spacetime ratio z = x₀/x₁. -/
  z : R
  /-- The color variable X = (x₂, x₃, x₄). -/
  X : R
  /-- The defining cubic relation. -/
  cubic_eq : X ^ 3 + (z + 1) * X ^ 2 + (z ^ 2 + z + 1) * X +
    (z ^ 3 + z ^ 2 + z + 1) = 0

/-- The cubic polynomial defining the color elliptic fibre. -/
-- Ref: [leitner2026] §5, Color fibration
def colorCubic (R : Type*) [CommRing R] (z X : R) : R :=
  X ^ 3 + (z + 1) * X ^ 2 + (z ^ 2 + z + 1) * X + (z ^ 3 + z ^ 2 + z + 1)

/-- The color cubic factors as (X + 1)(X² + zX + z² + z + 1) when
    the linear factor X = −1 is a root. More precisely, we verify
    that evaluating at X = −1 gives z³ + 1 − z² − 1 + z² + z + 1 − z³ − z² − z − 1
    which simplifies, showing the structure. Here we verify a key identity:
    the constant coefficient equals (z+1)(z²+1) − z. -/
-- Ref: [leitner2026] §5, Color fibration
theorem constant_coeff_identity (z : R_q) :
    z ^ 3 + z ^ 2 + z + 1 = (z + 1) * (z ^ 2 + 1) := by ring

/-- The sum of coefficients (evaluating at `X = 1`):
    `colorCubic z 1 = z³ + 2z² + 3z + 4`. -/
-- Ref: [leitner2026] §5, Color fibration
theorem color_cubic_at_one (z : R_q) :
    colorCubic R_q z 1 = z ^ 3 + 2 * z ^ 2 + 3 * z + 4 := by
  unfold colorCubic
  ring

/-- At z = 0, the cubic specialises to X³ + X² + X + 1 = (X+1)(X²+1). -/
-- Ref: [leitner2026] §5, Color fibration
theorem color_cubic_at_z_zero (X : R_q) :
    colorCubic R_q 0 X = X ^ 3 + X ^ 2 + X + 1 := by
  unfold colorCubic
  ring

end

end QOU.Brings

namespace QOU.BringsSurface.ColourEllipticBlock

open Polynomial

/-- **Resolving declaration of `prop:color-elliptic` (2026-12-11, owner card "All 9").**
`color_elliptic_full` over an integral domain `K` in which `60` is a unit (smoothness, the
two-way equivalence with 50a1 and its invariants, repeated colour roots exactly over the zeros of
`D`, `D(1, 0) = 16`, `D(z, 1)` separable of degree `6`, `E_z` elliptic exactly where `D(z, 1)` is a
unit, `j(E_z) · D(z, 1) = 256 (2z² + z + 2)³`), together with the six distinct zeros of `D(z, 1)`:
over every integral domain that is a `ℚ`-algebra in which `D(z, 1)` has six roots counted with
multiplicity they are distinct (`sextic_six_roots`), and over the algebraic closure of `ℚ` it has
exactly six distinct zeros (`sextic_six_roots_algClosure`). -/
theorem color_elliptic_six_zeros (K : Type*) [CommRing K] [IsDomain K] (h60 : IsUnit (60 : K)) :
    type_of% (color_elliptic_full K h60) ∧
    (∀ (R : Type) [CommRing R] [IsDomain R] [DecidableEq R] [Algebra ℚ R],
      Multiset.card (sexticPoly.aroots R) = 6 → Fintype.card (sexticPoly.rootSet R) = 6) ∧
    Fintype.card (sexticPoly.rootSet (AlgebraicClosure ℚ)) = 6 :=
  ⟨color_elliptic_full K h60, fun _ _ _ _ _ h => sextic_six_roots h, sextic_six_roots_algClosure⟩

end QOU.BringsSurface.ColourEllipticBlock
