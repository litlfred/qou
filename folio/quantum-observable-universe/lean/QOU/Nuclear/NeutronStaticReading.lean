import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Static reading of the one-sided vertex factor: reversal forces bar-invariance (scope a)

Pure algebra, no measured value. Reversal of the decay (β⁻ ↔ β⁺) acts on the dimensionless Q
functional as bar, `q ↦ qi = q⁻¹`; the flavour split is bar-odd (`fV3_bar_odd`). Then:

* `static_factor_bar_invariant`: a multiplicative factor `G` that keeps the product bar-odd
  must be bar-invariant (`Gb = G`) wherever the functional is nonzero.
* `factor_split`: `(1+o)²·(q+qi)² = 4q²`, i.e. `(1+o)⁻² = q⁻²·[2]²/4`: a handed piece `q⁻²`
  times the bar-invariant `[2]²/4`.
* `factor_bar`: under bar the same factor becomes `(1−o)⁻²`, since `(1−o)(q+qi) = 2qi`; so
  `(1+o)⁻²` is not bar-invariant (the ratio is `q⁴`, `one_add_eq_sq_mul`).
* `inv_part_ge_one`: on an ordered field with `q·qi = 1`, `[2]² ≥ 4`, so the bar-invariant
  piece is `≥ 1` and moves Q upward.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md
-/

namespace QOU.Nuclear.NeutronStaticReading

/-- A static factor on a bar-odd functional keeps it bar-odd only if it is bar-invariant. -/
theorem static_factor_bar_invariant {K : Type*} [CommRing K] [NoZeroDivisors K] (e eb G Gb : K)
    (he : e ≠ 0) (hodd : eb = -e) (hprod : Gb * eb = -(G * e)) : Gb = G := by
  have h : (Gb - G) * e = 0 := by
    have := hprod; rw [hodd] at this; linear_combination -this
  rcases mul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h he

variable {R : Type*} [CommRing R]

/-- `(1+o)(q+qi) = 2q` (restated from `OneSidedVertexNormalisation.one_add_oddPart_mul`). -/
theorem one_add_mul (q qi o : R) (ho : o * (q + qi) = q - qi) :
    (1 + o) * (q + qi) = 2 * q := by
  linear_combination ho

/-- `(1+o)²(q+qi)² = 4q²`: the one-sided factor is `q⁻²·[2]²/4`. -/
theorem factor_split (q qi o : R) (ho : o * (q + qi) = q - qi) :
    (1 + o) ^ 2 * (q + qi) ^ 2 = 4 * q ^ 2 := by
  have h := one_add_mul q qi o ho
  calc (1 + o) ^ 2 * (q + qi) ^ 2 = ((1 + o) * (q + qi)) ^ 2 := by ring
    _ = (2 * q) ^ 2 := by rw [h]
    _ = 4 * q ^ 2 := by ring

/-- Under bar the factor is `(1−o)⁻²`: `(1−o)(q+qi) = 2qi`, so `(1−o)²(q+qi)² = 4qi²`. -/
theorem factor_bar (q qi o : R) (ho : o * (q + qi) = q - qi) :
    (1 - o) ^ 2 * (q + qi) ^ 2 = 4 * qi ^ 2 := by
  have h : (1 - o) * (q + qi) = 2 * qi := by linear_combination -ho
  calc (1 - o) ^ 2 * (q + qi) ^ 2 = ((1 - o) * (q + qi)) ^ 2 := by ring
    _ = (2 * qi) ^ 2 := by rw [h]
    _ = 4 * qi ^ 2 := by ring

/-- The bar-invariant piece is at least one: `(q+qi)² ≥ 4` when `q·qi = 1`. -/
theorem inv_part_ge_one {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] (q qi : F) (hqi : q * qi = 1) :
    4 ≤ (q + qi) ^ 2 := by
  have h : (q + qi) ^ 2 - 4 = (q - qi) ^ 2 := by linear_combination 4 * hqi
  nlinarith [sq_nonneg (q - qi)]

end QOU.Nuclear.NeutronStaticReading
