import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import BraidKnotOctonion.BringConeLinkEulerNumber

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

The second namespace, `QOU.Brings.UTContactChirality`, holds the ring-level lemmas of the same
source file (same names): `iota_lift_det`, `euler_chiral`, `bring_link_chiral` (integers),
`fibre_contact_volume_coeff`, `eta_volume_neg_invariant` (any commutative ring, `1/y` as
`Ring.inverse y`) and `fibre_positively_transverse` (any strictly ordered semiring).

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

namespace QOU.Brings.UTContactChirality

/-- The lift `(x, y, θ) ↦ (−x, y, π − θ)` has Jacobian `diag(−1, 1, −1)`, determinant `+1`. -/
theorem iota_lift_det : ((-1 : ℤ) * 1 * (-1)) = 1 := by norm_num

/-- **Orientation reversal negates the Euler number; a nonzero Euler number forbids a
fibre-preserving orientation reversal.** -/
theorem euler_chiral (e : ℤ) (he : e ≠ 0) : e ≠ -e := by
  intro h; omega

/-- **`UT(Σ₄)` is chiral**: Euler number `−6`, so `e ≠ −e`. -/
theorem bring_link_chiral :
    linkEulerNumber (canonicalDegree 4) ≠ -linkEulerNumber (canonicalDegree 4) := by
  rw [bring_link_euler]; norm_num

/-- **`η ∧ dη = +1/y²`.** With `η = (1/y, 0, 1)`, `dη_{xy} = ∂ₓη_y − ∂_yη_x = 1/y²` and
`dη_{xθ} = dη_{yθ} = 0`, the coefficient `η_x dη_{yθ} − η_y dη_{xθ} + η_θ dη_{xy}` is `1/y²`.
Over any commutative ring, `1/y` read as `Ring.inverse y`. -/
theorem fibre_contact_volume_coeff {K : Type*} [CommRing K] (y : K) :
    Ring.inverse y * 0 - 0 * 0 + 1 * (0 - (-Ring.inverse (y ^ 2))) = Ring.inverse (y ^ 2) := by
  ring

/-- **The orientation does not depend on the fibre direction**: `(−η) ∧ d(−η) = η ∧ dη`
(each factor changes sign). -/
theorem eta_volume_neg_invariant {K : Type*} [CommRing K] (c : K) : (-1 : K) * (-1) * c = c := by
  ring

/-- **Fibre strands are positively transverse**: `η(∂_θ) = 1 > 0` (at `y = 1`, where
`η_x = 1/1 = Ring.inverse 1`). -/
theorem fibre_positively_transverse {K : Type*} [CommSemiring K] [PartialOrder K]
    [IsStrictOrderedRing K] : (0 : K) < Ring.inverse 1 * 0 + 0 * 0 + 1 * 1 := by
  simp

end QOU.Brings.UTContactChirality
