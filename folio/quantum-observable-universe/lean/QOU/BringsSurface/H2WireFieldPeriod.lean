/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The wire field on the hyperbolic plane, before the archimedean step (bean `qou-vyq9`)

On the hyperbolic plane `H²` (Bring's universal cover), a straight wire carrying current `I`
has a field of constant magnitude `|B|` on each geodesic circle of radius `r`. That circle has
length `2π sinh r`, so Ampère's law reads `|B| · 2π sinh r = I` and `|B| = I/(2π sinh r)`. The
flat `I/(2π r)` is the `r → 0` limit. It is **not** an exact statement on Bring's surface.
The three-dimensional Biot–Savart law on `S³` and `H³` is DeTurck–Gluck
(`deturck-gluck-electrodynamics2008`); it is cited, not re-derived.

This file states the algebraic content over any commutative ring `R`. The period symbol `p`
(`π` in the `ℝ` realisation, as in `PerLoopMeasureBettiRoute`) and the circumference factor
`S` (`sinh r` in the `ℝ` realisation) are units. `r` is a unit as well.

* `ampere_circle_unique`: Ampère `B · (2pS) = I` has the unique solution
  `B = I · (2pS)⁻¹` (`h2WireField`).
* `h2_eq_flat_mul_ratio`: `B_H² = B_flat · (r / S)`. So the hyperbolic and flat fields differ
  exactly by the ratio of flat to hyperbolic circumference.
* `h2_eq_flat_iff`: for a unit current, `B_H² = B_flat` iff `S = r`. The flat formula is exact
  only when the circle's circumference is flat. Since `sinh r ≠ r` for `r ≠ 0`, the flat law is a
  limit, not an identity. The limit `sinh r / r → 1` is analytic and belongs in
  `QOU/Transcendental/`; it is not asserted here.
* `h2_eq_flat_mul_inverse_jet`: writing the circumference as `S = r(1 + r²u)` (the `sinh` jet,
  with `u = 1/6 + r²/120 + …` in the `ℝ` realisation), `B_H² = B_flat · (1 + r²u)⁻¹`. This is
  exact, and the correction starts at order `r²`.
* `h2WireField_period_factor`: the field has one factor `p⁻¹` (period weight `−1`), like a
  loop norm: the circulation integrates once around one circle.

No `ℝ`, no `π`, no measured value. `μ₀` enters only as the SI conversion between current and
field (like `G` in the gravity thread), so it is not a parameter here.

-- Ref: [deturck-gluck-electrodynamics2008] D. DeTurck and H. Gluck, *Electrodynamics and the
--   Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, J. Math. Phys. 49 (2008).
-/

set_option autoImplicit false

namespace QOU.Brings.H2WireFieldPeriod

variable {R : Type*} [CommRing R]

/-- The wire field on a circle of circumference `2pS`: `I · (2pS)⁻¹`. -/
noncomputable def h2WireField (I p S : R) : R := I * Ring.inverse (2 * p * S)

/-- The flat field: circumference `2pr`. -/
noncomputable def flatWireField (I p r : R) : R := h2WireField I p r

theorem isUnit_circ {p S : R} (h2 : IsUnit (2 : R)) (hp : IsUnit p) (hS : IsUnit S) :
    IsUnit (2 * p * S) := (h2.mul hp).mul hS

/-- **Ampère on the circle.** `B · (2pS) = I` has the unique solution `h2WireField I p S`. -/
theorem ampere_circle_unique (B I p S : R) (h2 : IsUnit (2 : R)) (hp : IsUnit p)
    (hS : IsUnit S) : B * (2 * p * S) = I ↔ B = h2WireField I p S := by
  have hu := isUnit_circ h2 hp hS
  unfold h2WireField
  constructor
  · intro h
    rw [← h, mul_assoc, Ring.mul_inverse_cancel _ hu, mul_one]
  · intro h
    rw [h, mul_assoc, Ring.inverse_mul_cancel _ hu, mul_one]

/-- `(2pS)⁻¹ = (2pr)⁻¹ · (r · S⁻¹)` for a unit `r`. -/
theorem inverse_circ_ratio (p r S : R) (hr : IsUnit r) :
    Ring.inverse (2 * p * S) = Ring.inverse (2 * p * r) * (r * Ring.inverse S) := by
  rw [Ring.mul_inverse_rev (2 * p) S, Ring.mul_inverse_rev (2 * p) r]
  linear_combination (-(Ring.inverse S * Ring.inverse (2 * p))) * Ring.inverse_mul_cancel r hr

/-- **Hyperbolic = flat × (flat circumference / hyperbolic circumference).** -/
theorem h2_eq_flat_mul_ratio (I p r S : R) (hr : IsUnit r) :
    h2WireField I p S = flatWireField I p r * (r * Ring.inverse S) := by
  unfold flatWireField h2WireField
  rw [inverse_circ_ratio p r S hr]; ring

/-- **The flat law is exact iff the circumference is flat.** For a unit current,
`B_H² = B_flat` iff `S = r`. -/
theorem h2_eq_flat_iff (I p r S : R) (hI : IsUnit I) (h2 : IsUnit (2 : R)) (hp : IsUnit p)
    (hr : IsUnit r) (hS : IsUnit S) :
    h2WireField I p S = flatWireField I p r ↔ S = r := by
  constructor
  · intro h
    have hS' : h2WireField I p S * (2 * p * S) = I :=
      (ampere_circle_unique _ I p S h2 hp hS).mpr rfl
    have hr' : flatWireField I p r * (2 * p * r) = I :=
      (ampere_circle_unique _ I p r h2 hp hr).mpr rfl
    rw [h] at hS'
    have hB : IsUnit (flatWireField I p r * (2 * p)) := by
      have e : flatWireField I p r * (2 * p) * r = I := by linear_combination hr'
      exact isUnit_of_mul_isUnit_left (e ▸ hI)
    have e : flatWireField I p r * (2 * p) * S = flatWireField I p r * (2 * p) * r := by
      linear_combination hS' - hr'
    exact hB.mul_left_cancel e
  · intro h; rw [h]; rfl

/-- **The `sinh` jet.** With `S = r(1 + r²u)`, `B_H² = B_flat · (1 + r²u)⁻¹`: the correction to
the flat law starts at order `r²`. -/
theorem h2_eq_flat_mul_inverse_jet (I p r u : R) (hr : IsUnit r) :
    h2WireField I p (r * (1 + r ^ 2 * u)) =
      flatWireField I p r * Ring.inverse (1 + r ^ 2 * u) := by
  rw [h2_eq_flat_mul_ratio I p r _ hr, Ring.mul_inverse_rev r (1 + r ^ 2 * u)]
  linear_combination (flatWireField I p r * Ring.inverse (1 + r ^ 2 * u)) *
    Ring.mul_inverse_cancel r hr

/-- **One period per circulation.** The field is `(I · (2S)⁻¹) · p⁻¹`. -/
theorem h2WireField_period_factor (I p S : R) :
    h2WireField I p S = I * Ring.inverse (2 * S) * Ring.inverse p := by
  unfold h2WireField
  rw [Ring.mul_inverse_rev (2 * p) S, Ring.mul_inverse_rev 2 p, Ring.mul_inverse_rev 2 S]
  ring

end QOU.Brings.H2WireFieldPeriod
