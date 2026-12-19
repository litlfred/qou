import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Rat.Cast.CharZero
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Volume and Wigner–Seitz rules cannot give the site spacing `d = 3a`

Bean `qou-djv9`. Preregistration and exact probe: `computations/probes/spacing_principles/`.

`QOU.Nuclear.SiteSpacingPairDensityMean.SpacingIsPairDensityMean` (no instance) fixes the FCC site
spacing as the mean separation of the pair-folded density, `d = 3a`. The probe tests rules that fix
`d` from the same density without naming that mean: the FCC cell volume `d³/√2` set equal to the
participation volume `1/∫ρ²` of the one- or two-nucleon density (P1, P2), or the Wigner–Seitz ball
radius set equal to a mean radius (P4, P5). Each reduces to `d³ = κ·√2·π·a³` with `κ` rational:
`κ = 8, 64, 32/3, 36` respectively.

`ne_three_of_volume_rule` (proved): in any field, with `s² = 2`, `π` a constant whose square is not a
rational number, `κ` a nonzero rational and `a ≠ 0`, the relation `d³ = κ·s·π·a³` forces `d ≠ 3a`.
The square of `π` is irrational (Legendre 1794); it is a hypothesis here because Mathlib proves
only `Irrational π`. So no rule of this shape singles out the mean reading. Scope (b) for the
shape, under that cited hypothesis. No measured number appears.
-/

namespace QOU.Nuclear.SpacingVolumeRulesExcluded

variable {R : Type*} [Field R]

/-- A cell-volume or Wigner–Seitz rule `d³ = κ·s·π·a³`, `s² = 2`, `κ ∈ ℚ` nonzero, never gives
`d = 3a` when `π²` is not rational. -/
theorem ne_three_of_volume_rule [CharZero R] {s p a d : R} {κ : ℚ} (hs : s ^ 2 = 2) (hκ : κ ≠ 0)
    (hp : ∀ t : ℚ, p ^ 2 ≠ (t : R)) (ha : a ≠ 0)
    (hrule : d ^ 3 = (κ : R) * s * p * a ^ 3) : d ≠ 3 * a := by
  intro hd
  have ha3 : a ^ 3 ≠ 0 := pow_ne_zero 3 ha
  have h27 : (27 : R) = (κ : R) * s * p := by
    apply mul_right_cancel₀ ha3
    rw [← hrule, hd]; ring
  have hκR : (κ : R) ≠ 0 := by exact_mod_cast hκ
  apply hp (729 / (2 * κ ^ 2))
  have h729 : (729 : R) = (κ : R) ^ 2 * 2 * p ^ 2 := by
    have := congrArg (· ^ 2) h27
    simp only at this
    rw [show ((κ : R) * s * p) ^ 2 = (κ : R) ^ 2 * s ^ 2 * p ^ 2 by ring, hs] at this
    linear_combination this
  rw [Rat.cast_div, Rat.cast_mul, Rat.cast_pow]
  push_cast
  field_simp
  linear_combination -h729

/-- The touching-ball rule `d/2 = ⟨r⟩₁ = 2a` (P3) gives `d = 4a`, not `3a`, when `a ≠ 0`. -/
theorem touching_ne_three {a d : R} (ha : a ≠ 0) (h : d = 2 * (2 * a)) : d ≠ 3 * a := by
  intro hd
  apply ha
  linear_combination hd - h

end QOU.Nuclear.SpacingVolumeRulesExcluded
