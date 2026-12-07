import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Algebraic inflection locus of the `(2, q)`-torus curve family

Purely algebraic polynomial and cross-product core of the torus-knot inflection
calculation (`rem:frenet-framing-is-not-an-invariant`, bean `qou-m3sh`),
generalised over a linearly ordered field `K` with `c² + s² = 1` representing
the circle point `(c, s)`.

With velocity vector `vel q r c s = (-2(1-r)s, 2(1-r)c, -q r)` and acceleration
vector `acc q r c s = ((q² r - 4(1-r))c, (q² r - 4(1-r))s, 0)`:

* `cross_vel_acc` — `vel × acc = (q² r - 4(1-r)) • (q r s, -q r c, -2(1-r)(c²+s²))`
  over any commutative ring `K`.
* `inflection_iff` — for `0 < q`, `r < 1`, and `c² + s² = 1` in any
  `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`,
  `vel × acc = 0 ↔ r = 4 / (q² + 4)`.
* `inflection_radius_three_five_seven` — at `q = 3, 5, 7`, `4 / (q² + 4)`
  evaluates to `4/13, 4/29, 4/53`.

The trigonometric parameter lemmas `cos_q_mul_inflection` and
`inflection_params_injective` live in
`QOU.Transcendental.MassTheory.TorusInflectionReal`.

-- Ref: [leitner2026] mass-theory/frenet-framing-is-not-an-invariant; beans `qou-m3sh`, `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Mass.TorusInflection

section CommRing

variable {K : Type*} [CommRing K]

/-- Velocity vector `(-2(1-r) s, 2(1-r) c, -q r)` at the meridional extremum. -/
def vel (q r c s : K) : Fin 3 → K :=
  ![-2 * (1 - r) * s, 2 * (1 - r) * c, -(q * r)]

/-- Acceleration vector `((q² r - 4(1-r)) c, (q² r - 4(1-r)) s, 0)`. -/
def acc (q r c s : K) : Fin 3 → K :=
  ![(q ^ 2 * r - 4 * (1 - r)) * c, (q ^ 2 * r - 4 * (1 - r)) * s, 0]

/-- The cross product `vel × acc` factors through `q² r - 4(1 - r)` over any
commutative ring. -/
theorem cross_vel_acc (q r c s : K) :
    crossProduct (vel q r c s) (acc q r c s)
      = (q ^ 2 * r - 4 * (1 - r)) •
          ![q * r * s, -(q * r * c), -2 * (1 - r) * (c ^ 2 + s ^ 2)] := by
  rw [cross_apply]
  ext i
  fin_cases i <;> simp [vel, acc] <;> ring

end CommRing

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The inflection radius.** Over any linearly ordered field `K`, for `0 < q`,
`r < 1`, and `c² + s² = 1`, `vel × acc = 0` iff `r = 4 / (q² + 4)`. -/
theorem inflection_iff (q r c s : K) (hq : 0 < q) (hr : r < 1)
    (hcs : c ^ 2 + s ^ 2 = 1) :
    crossProduct (vel q r c s) (acc q r c s) = 0 ↔ r = 4 / (q ^ 2 + 4) := by
  rw [cross_vel_acc]
  have hq4 : q ^ 2 + 4 ≠ 0 := by positivity
  constructor
  · intro h
    have h2 : (q ^ 2 * r - 4 * (1 - r)) * (-2 * (1 - r) * (c ^ 2 + s ^ 2)) = 0 := by
      simpa using congrFun h 2
    rw [hcs] at h2
    rcases mul_eq_zero.1 h2 with h0 | h0
    · field_simp
      linear_combination h0
    · exfalso
      linarith
  · intro h
    have h0 : q ^ 2 * r - 4 * (1 - r) = 0 := by
      rw [h]
      field_simp
      ring
    rw [h0, zero_smul]

/-- Inflection radii `4/13`, `4/29`, `4/53` for `q = 3, 5, 7` over `ℚ`. -/
theorem inflection_radius_three_five_seven :
    (4 : ℚ) / (3 ^ 2 + 4) = 4 / 13 ∧ (4 : ℚ) / (5 ^ 2 + 4) = 4 / 29 ∧
      (4 : ℚ) / (7 ^ 2 + 4) = 4 / 53 := by
  norm_num

end OrderedField

end QOU.Mass.TorusInflection
