import Mathlib.Algebra.Ring.Regular
import Mathlib.Algebra.Regular.Pow
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Volume and Wigner–Seitz rules cannot give the site spacing `d = 3a`

Bean `qou-djv9`. Preregistration and exact probe: `computations/probes/spacing_principles/`.

`QOU.Nuclear.SiteSpacingPairDensityMean.SpacingIsPairDensityMean` (no instance) fixes the FCC site
spacing as the mean separation of the pair-folded density, `d = 3a`. The probe tests rules that fix
`d` from the same density without naming that mean: the FCC cell volume `d³/√2` set equal to the
participation volume `1/∫ρ²` of the one- or two-nucleon density (P1, P2), or the Wigner–Seitz ball
radius set equal to a mean radius (P4, P5). Each reduces to `den·d³ = num·√2·π·a³` with integers
`num/den = 8, 64, 32/3, 36` respectively.

`ne_three_of_volume_rule` (proved, any commutative ring, division-free): with `s² = 2`, `π` a
constant whose square is not a ratio of integers, `num ≠ 0`, `den ≠ 0` and `a` regular, the rule
`den·d³ = num·s·π·a³` forces `d ≠ 3a`. That `π²` is irrational is Legendre's theorem (1794); it is
a hypothesis here (keeping this file ring-first); it is proved in
`QOU.Transcendental.PiSqIrrational.irrational_pi_sq` and discharged at `ℝ` in
`QOU.Transcendental.SpacingVolumeRulesReal.ne_three_of_volume_rule_real`. So no rule of this
shape singles out the mean reading. Scope (b) for the shape. No measured number appears.
-/

namespace QOU.Nuclear.SpacingVolumeRulesExcluded

variable {R : Type*} [CommRing R]

/-- A cell-volume or Wigner–Seitz rule `den·d³ = num·s·π·a³`, `s² = 2`, never gives `d = 3a` when
`π²` is not a ratio of integers. -/
theorem ne_three_of_volume_rule {s p a d : R} {num den : ℤ} (hs : s ^ 2 = 2) (hnum : num ≠ 0)
    (hp : ∀ m n : ℤ, n ≠ 0 → (n : R) * p ^ 2 ≠ (m : R)) (ha : IsRegular a)
    (hrule : (den : R) * d ^ 3 = (num : R) * s * p * a ^ 3) : d ≠ 3 * a := by
  intro hd
  have h27 : (27 * den : R) = (num : R) * s * p := by
    apply (ha.pow 3).right
    show (27 * (den : R)) * a ^ 3 = (num : R) * s * p * a ^ 3
    rw [show (27 * (den : R)) * a ^ 3 = (den : R) * (3 * a) ^ 3 by ring, ← hd, hrule]
  have hn : (2 * num ^ 2 : ℤ) ≠ 0 := mul_ne_zero two_ne_zero (pow_ne_zero 2 hnum)
  apply hp (729 * den ^ 2) (2 * num ^ 2) hn
  push_cast
  linear_combination (-(27 * (den : R)) - (num : R) * s * p) * h27 - (num : R) ^ 2 * p ^ 2 * hs

/-- The touching-ball rule `d/2 = ⟨r⟩₁ = 2a` (P3), written `d = 4a`, gives `d ≠ 3a` when `a` is
regular. -/
theorem touching_ne_three [Nontrivial R] {a d : R} (ha : IsRegular a) (h : d = 4 * a) :
    d ≠ 3 * a := by
  intro hd
  exact ha.ne_zero (by linear_combination hd - h)

end QOU.Nuclear.SpacingVolumeRulesExcluded
