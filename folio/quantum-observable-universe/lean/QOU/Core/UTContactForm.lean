import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.UTContactForm — the Liouville contact form on the unit tangent bundle, algebraically

Algebraic lemmas extracted from
`QOU.Transcendental.BringsSurface.BringUTContactChirality` (per-theorem transcendental
strangler, owner 2026-12-04). There they were stated with `c = cos θ`, `s = sin θ` over `ℝ`
and proved with `sin² θ + cos² θ = 1`. Only that relation is used, so they hold for any
point `(c, s)` of the unit circle `s² + c² = 1` over any commutative ring `K`, at any unit `y`;
`1/y` is written `Ring.inverse y` (over a field it is `y⁻¹`, `Ring.inverse_eq_inv`).

With `α = (c dx + s dy)/y` (the Liouville form of the hyperbolic geodesic flow in upper
half-plane coordinates `(x, y, θ)`):

* `contact_volume_coeff`: the coefficient of `dx ∧ dy ∧ dθ` in `α ∧ dα` is `−1/y²`;
  `contact_volume_ne_zero`: so it never vanishes.
* `reeb_alpha_eq_one`: `α(R) = 1` for the geodesic spray `R = (y c, y s, −c)`.
* `unit_speed_alpha`: `α(R + κ V) = 1` for the spray plus any fibre turning `κ`.

The source file specialises them at `c = cos θ`, `s = sin θ`; its one archimedean input is
that `(cos θ, sin θ)` lies on the unit circle.
Only `contact_volume_ne_zero` uses that `y` is a unit (and `K` nontrivial); the identities
hold for every `y` once `1/y` is read as `Ring.inverse y` with `y · Ring.inverse y = 1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.UTContactForm

variable {K : Type*} [CommRing K]

/-- **`α ∧ dα = −(1/y)² dx ∧ dy ∧ dθ`** for `α = (c dx + s dy)/y` with `s² + c² = 1`. -/
theorem contact_volume_coeff {y c s : K} (hcs : s ^ 2 + c ^ 2 = 1) :
    (c * Ring.inverse y) * (0 - c * Ring.inverse y)
      - (s * Ring.inverse y) * (0 - -(s * Ring.inverse y)) = -(Ring.inverse y) ^ 2 := by
  linear_combination -(Ring.inverse y) ^ 2 * hcs

/-- **`α ∧ dα` is nowhere zero** (at a unit `y`, over a nontrivial ring). -/
theorem contact_volume_ne_zero [Nontrivial K] {y c s : K} (hcs : s ^ 2 + c ^ 2 = 1)
    (hy : IsUnit y) :
    (c * Ring.inverse y) * (0 - c * Ring.inverse y)
      - (s * Ring.inverse y) * (0 - -(s * Ring.inverse y)) ≠ 0 := by
  rw [contact_volume_coeff hcs, neg_ne_zero]
  exact ((isUnit_of_mul_eq_one_right y _ (Ring.mul_inverse_cancel y hy)).pow 2).ne_zero

/-- **`α(R) = 1`** for the geodesic spray `R = (y c, y s, −c)`. -/
theorem reeb_alpha_eq_one {y c s : K} (hcs : s ^ 2 + c ^ 2 = 1) (hy : IsUnit y) :
    (c * Ring.inverse y) * (y * c) + (s * Ring.inverse y) * (y * s) + 0 * (-c) = 1 := by
  have hi : y * Ring.inverse y = 1 := Ring.mul_inverse_cancel y hy
  linear_combination (y * Ring.inverse y) * hcs + hi

/-- **Unit speed is preserved**: `α(R + κV) = 1` for any fibre turning `κ`. -/
theorem unit_speed_alpha {y c s : K} (κ : K) (hcs : s ^ 2 + c ^ 2 = 1) (hy : IsUnit y) :
    (c * Ring.inverse y) * (y * c) + (s * Ring.inverse y) * (y * s) + 0 * (-c + κ) = 1 := by
  have hi : y * Ring.inverse y = 1 := Ring.mul_inverse_cancel y hy
  linear_combination (y * Ring.inverse y) * hcs + hi

end QOU.Core.UTContactForm
