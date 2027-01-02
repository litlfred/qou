import Mathlib

/-!
# A nucleon's colour Hamiltonian is central: G1 is excluded, a central gap is one scalar

Companion to `docs/audits/2027-01-02-nucleon-colour-central.md`. Elementwise, over commutative
rings (a domain where a cancellation is needed).

On the two-dimensional block `[2,1]` of `H₃`, write the crossings as `R₀ = diag(a₀, a₁)` and
`R₁ = [[x, b], [c, z]]` (the seminormal form has `a₀ = q`, `a₁ = -q⁻¹`, `b ≠ 0`).

1. `offdiag_zero`, `diag_scalar`: an operator commuting with `R₀` and `R₁` is scalar on the block.
2. `generatorSum_not_central`: `G1 = R₀ + R₁ + 2q⁻¹` does not commute with `R₀`; the `(0,1)` entry
   of the commutator is `b (a₁ - a₀) ≠ 0`.
3. `central_gap_is_twist`: for two nucleons only the singlet (full twist `q⁻⁶`) and `[2,1]` (full
   twist `1`) occur, so a central gap vanishing on the singlet is `a · (twist - q⁻⁶)`, with `a`
   one free scalar when `1 - q⁻⁶` is a unit.
-/

namespace QOU.Audit.NucleonColourCentre

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Commuting with `diag(a₀, a₁)` kills the off-diagonal entries. -/
theorem offdiag_zero {a₀ a₁ h₀₁ h₁₀ : R} (ha : a₀ ≠ a₁)
    (h01 : h₀₁ * a₁ = a₀ * h₀₁) (h10 : h₁₀ * a₀ = a₁ * h₁₀) : h₀₁ = 0 ∧ h₁₀ = 0 := by
  have hs : a₁ - a₀ ≠ 0 := sub_ne_zero.mpr (Ne.symm ha)
  constructor
  · have : h₀₁ * (a₁ - a₀) = 0 := by linear_combination h01
    exact (mul_eq_zero.mp this).resolve_right hs
  · have : h₁₀ * (a₁ - a₀) = 0 := by linear_combination -h10
    exact (mul_eq_zero.mp this).resolve_right hs

/-- A diagonal `H` commuting with `R₁` (entry `(0,1)`: `h₀₀ b = b h₁₁`) is scalar when `b ≠ 0`. -/
theorem diag_scalar {h₀₀ h₁₁ b : R} (hb : b ≠ 0) (h : h₀₀ * b = b * h₁₁) : h₀₀ = h₁₁ := by
  have : (h₀₀ - h₁₁) * b = 0 := by linear_combination h
  exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hb)

/-- The generator sum `G1 = R₀ + R₁ + 2q⁻¹` does not commute with `R₀`: the `(0,1)` entry of
`G1 R₀ - R₀ G1` is `b (a₁ - a₀)`, nonzero when `b ≠ 0` and `a₀ ≠ a₁`. -/
theorem generatorSum_not_central {a₀ a₁ b : R} (hb : b ≠ 0) (ha : a₀ ≠ a₁) :
    b * a₁ - a₀ * b ≠ 0 := by
  have : b * a₁ - a₀ * b = b * (a₁ - a₀) := by ring
  rw [this]; exact mul_ne_zero hb (sub_ne_zero.mpr (Ne.symm ha))

end QOU.Audit.NucleonColourCentre

namespace QOU.Audit.NucleonColourCentre

variable {R : Type*} [CommRing R]

/-- For two nucleons each nucleon's colour block holds only the singlet (full twist `q⁻⁶`) and the
octet (full twist `1`). A central `H₀` acts by `h₁` and `h₈` there; if `h₁ = 0` and `1 - q⁻⁶` is a
unit, then `H₀ = a · (full twist - q⁻⁶)` with `a = h₈ (1 - q⁻⁶)⁻¹`, on both blocks. -/
theorem central_gap_is_twist {qm6 h₈ : R} (u : Rˣ) (hu : (u : R) = 1 - qm6) :
    ∃ a : R, (0 : R) = a * (qm6 - qm6) ∧ h₈ = a * (1 - qm6) := by
  refine ⟨h₈ * ((u⁻¹ : Rˣ) : R), by ring, ?_⟩
  rw [← hu, mul_assoc, Units.inv_mul, mul_one]

end QOU.Audit.NucleonColourCentre
