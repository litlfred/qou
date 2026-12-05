import QOU.MassTheory.EmCouplingBringZeroMode
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Units.Basic

/-!
# μ₁ from the Bring harmonic count, separated from the heat-kernel route

Bean `qou-l4t2`. Owner card (2026-12-04 ~19:59Z): *"Separate routes: μ1 from πb1"*.
`μ₁` rests on the topological route `μ₁ = 1/(p·b₁)`, where `b₁ = 2 − χ(Bring) = 8` is
**derived** from the `(2,4,5)` tiling (`bringTiling_b1`), and `p` is the period symbol (`π` in
the `ℝ` realisation). No plane and no heat kernel enter. The heat-kernel route (Clause A, the
½ channel split, and the per-loop plane classes) becomes an *explanation* of the same number,
not an input.

* `bettiMeasure_eq`: `1/(p·b₁) = 1/(8p)`, from the tiling count.
* `heatMeasure_eq`, `routes_agree`: the flat heat route
  `½ · 1/((angle 2p)·(radial 2))` gives the same `1/(8p)`.
* `agree_iff_genus_four`: the two numbers coincide **iff** `g = 4`. The heat route's
  `4 = 2·2` (channels × time convention) and the Betti route's `4 = g` are different
  quantities that are equal on Bring's surface.
* `fibreLine_agree_iff`: under the fibre-line plane (`a₀ = q/(4p)`) the heat route gives
  `q/(8p)`, which agrees with the Betti route iff `q = 1`. Under the separated routes, this is
  no longer a contradiction in compute: it says the fibre-line reading would not *explain* `μ₁`.

Over any commutative ring (base-ring rule §7c): `1/x` is `Ring.inverse x`, the inverse when
`x` is a unit; the comparisons carry the unit hypotheses they divide by (`p`, `2`, `g`). Over a
field of characteristic zero these are `p ≠ 0`, `g ≠ 0`. No `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.PerLoopMeasureBettiRoute

open QOU.Archimedean

variable {R : Type*} [CommRing R]

/-- The Bring first Betti number, from the tiling: `b₁ = 2 − χ = 8`. -/
def bringB1 : R := ((2 - bringTilingEuler : ℤ) : R)

theorem bringB1_eq : (bringB1 : R) = 8 := by
  unfold bringB1; rw [bringTiling_b1]; norm_num

/-- **The Betti route.** `μ₁ = 1/(p · b₁)`. -/
noncomputable def bettiMeasure (p : R) : R := Ring.inverse (p * bringB1)

theorem bettiMeasure_eq (p : R) : bettiMeasure p = Ring.inverse (8 * p) := by
  unfold bettiMeasure; rw [bringB1_eq, mul_comm]

/-- **The heat route** (explanation only): channel `½` times `1/((2p)·2)`. -/
noncomputable def heatMeasure (p : R) : R := Ring.inverse 2 * Ring.inverse ((2 * p) * 2)

theorem heatMeasure_eq (p : R) : heatMeasure p = Ring.inverse (8 * p) := by
  unfold heatMeasure
  rw [← Ring.mul_inverse_rev]
  congr 1; ring

/-- The two routes give the same number. -/
theorem routes_agree (p : R) : bettiMeasure p = heatMeasure p := by
  rw [bettiMeasure_eq, heatMeasure_eq]

theorem isUnit_eight (h2 : IsUnit (2 : R)) : IsUnit (8 : R) := by
  have h := (h2.mul h2).mul h2
  norm_num at h
  exact h

/-- **Agreement is the genus.** `1/(p·2g) = 1/(8p)` iff `g = 4`, for units `p`, `2`, `g`. -/
theorem agree_iff_genus_four (p g : R) (hp : IsUnit p) (h2 : IsUnit (2 : R)) (hg : IsUnit g) :
    Ring.inverse (p * firstBettiP g) = Ring.inverse (8 * p) ↔ g = 4 := by
  unfold firstBettiP
  have hu1 : IsUnit (p * (2 * g)) := hp.mul (h2.mul hg)
  have hu2 : IsUnit (8 * p) := (isUnit_eight h2).mul hp
  constructor
  · intro h
    have h2' : p * (2 * g) = 8 * p :=
      calc p * (2 * g) = p * (2 * g) * (8 * p * Ring.inverse (8 * p)) := by
            rw [Ring.mul_inverse_cancel _ hu2, mul_one]
        _ = 8 * p * (p * (2 * g) * Ring.inverse (p * (2 * g))) := by rw [h]; ring
        _ = 8 * p := by rw [Ring.mul_inverse_cancel _ hu1, mul_one]
    have h3 : p * (2 * (g - 4)) = 0 := by linear_combination h2'
    have h4 : g - 4 = 0 := (h2.mul_right_eq_zero).mp ((hp.mul_right_eq_zero).mp h3)
    linear_combination h4
  · rintro rfl; congr 1; ring

/-- **Fibre-line plane vs the Betti route.** The heat route under `a₀ = q/(4p)` gives
`q/(8p)`, which equals the Betti value iff `q = 1`. -/
theorem fibreLine_agree_iff (p q : R) (hp : IsUnit p) (h2 : IsUnit (2 : R)) :
    Ring.inverse 2 * (q * Ring.inverse (4 * p)) = bettiMeasure p ↔ q = 1 := by
  rw [bettiMeasure_eq]
  have hw : IsUnit (Ring.inverse (8 * p)) := ((isUnit_eight h2).mul hp).ringInverse
  have e : Ring.inverse 2 * (q * Ring.inverse (4 * p)) = q * Ring.inverse (8 * p) := by
    rw [mul_left_comm, ← Ring.mul_inverse_rev]
    congr 2; ring
  rw [e]
  nth_rewrite 2 [← one_mul (Ring.inverse (8 * p))]
  exact hw.mul_left_inj

end QOU.MassTheory.PerLoopMeasureBettiRoute
