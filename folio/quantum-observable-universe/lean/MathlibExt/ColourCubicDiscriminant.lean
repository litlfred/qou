import Mathlib.Tactic

/-!
# The discriminant of the colour cubic — generic identities

Chip on `conj:hecke-monodromy-step-two` (`QOU.Mass.HeckeMonodromy`). The probe
`computations/probes/colour_cubic_branch_monodromy_probe.py` computes, exactly in `sympy`, the
`X`-discriminant of the colour cubic `P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`:

  `disc_X P = −(16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16)`,

and records two facts about the sextic `D(z)` in that bracket that this file makes theorems over
a generic commutative ring:

* `colourDiscriminant_reciprocal` — `D` is **reciprocal**: `z⁶ · D(z⁻¹) = D(z)` for a unit `z`. This
  is the structural reason the six branch points come in pairs `z ↔ 1/z` on a common ray, which
  is what forced the probe's lasso paths to detour (its `lasso(...)` docstring).
* `colourDiscriminant_sos` — the sum-of-squares identity
  `D(z) = (4z³ + 3z² + 3z + 4)² + 2z²(z² + 1)`, a pure ring identity. Over an ordered field it
  gives `D > 0` everywhere, i.e. **no real branch point** — that archimedean consequence lives in
  `QOU/Mass/ColourCubicDiscriminantReal.lean` per §7c.

The *discriminant* is `−D`, so its sign is opposite; only the vanishing locus matters for the
branch points, and `D` and `−D` share it.

Base ring §7c: any `CommRing R`; the reciprocity takes `z` a unit.

-- Ref: [leitner2026] computations/probes/colour_cubic_branch_monodromy_probe.py
-- Ref: [leitner2026] folio/quantum-observable-universe/mass-archimedean-realisation/hecke-monodromy-step-two.md
-/

namespace ColourCubicDiscriminant

section Generic

variable {R : Type*} [CommRing R]

/-- The sextic `D(z) = 16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16`; the `X`-discriminant of the
colour cubic is `−D(z)`. -/
def colourDiscriminant (z : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

/-- **Sum of squares.** `D(z) = (4z³ + 3z² + 3z + 4)² + 2z²(z² + 1)`. -/
theorem colourDiscriminant_sos (z : R) :
    colourDiscriminant z = (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) ^ 2 + 2 * z ^ 2 * (z ^ 2 + 1) := by
  unfold colourDiscriminant; ring

/-- The discriminant at `z = 0` (the probe's base point) is `−16`; not a branch point. -/
theorem colourDiscriminant_zero : colourDiscriminant (0 : R) = 16 := by
  simp [colourDiscriminant]

/-- **Reciprocity.** `z⁶ · D(z⁻¹) = D(z)` for a unit `z`: branch points come in pairs `z ↔ 1/z`. -/
theorem colourDiscriminant_reciprocal (z : Rˣ) :
    (z : R) ^ 6 * colourDiscriminant (↑z⁻¹ : R) = colourDiscriminant (z : R) := by
  have h (n : ℕ) : (z : R) ^ n * (↑z⁻¹ : R) ^ n = 1 := by rw [← mul_pow, z.mul_inv, one_pow]
  unfold colourDiscriminant
  linear_combination 16 * h 6 + 24 * (z : R) * h 5 + 35 * (z : R) ^ 2 * h 4
    + 50 * (z : R) ^ 3 * h 3 + 35 * (z : R) ^ 4 * h 2 + 24 * (z : R) ^ 5 * h 1

/-- Hence `z` is a root of `D` iff `z⁻¹` is, for a unit `z`. -/
theorem colourDiscriminant_root_iff_inv (z : Rˣ) :
    colourDiscriminant (z : R) = 0 ↔ colourDiscriminant (↑z⁻¹ : R) = 0 := by
  rw [← colourDiscriminant_reciprocal z]
  exact (z.isUnit.pow 6).mul_right_eq_zero

end Generic

end ColourCubicDiscriminant
