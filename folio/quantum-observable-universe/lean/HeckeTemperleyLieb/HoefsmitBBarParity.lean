-- Ref: [leitner2026] docs/audits/2026-06-20-hoefsmit-b-bar-parity-correction.md
--
-- Bar-parity of the Hoefsmit ladder base `b` and the Q_β expansion
-- variable `u = b·ℏ_q²`.
--
-- The canonical Hoefsmit ladder base (the one whose substrate value
-- reproduces `u ≈ 0.00852`, used by the mainstream c_k probes and grounded
-- in `SilverAnchorGrounding.lean` via `b² = (q⁴+q²+1)/(q²+1)²`) is
--
--   b(q) = √( (q⁴+q²+1) / (q²+1)² )  =  √( (h²+3)/(h²+4) ),   h = q − q⁻¹.
--
-- Because `h = q − q⁻¹` is bar-ODD (`h(q⁻¹) = −h(q)`), `h²` is bar-EVEN,
-- hence `b²` — a function of `h²` alone — is **bar-EVEN**: `b(q⁻¹) = b(q)`.
--
-- Consequently `u = b·ℏ_q²` is bar-EVEN-covariant: `u(q⁻¹) = q²·u(q)`
-- (`u ↦ +q²·u`), since `ℏ_q = 1 − q⁻¹` is bar-odd-covariant
-- (`ℏ_q(q⁻¹) = −q·ℏ_q(q)`), so `ℏ_q²(q⁻¹) = q²·ℏ_q²(q)`.
--
-- This CORRECTS the criterion-2b prune
-- (`docs/audits/2026-06-20-qbeta-barparity-criterion-2b-prune.md`), which
-- used a non-canonical `b = (q−q⁻¹)/(q+q⁻¹)` (bar-ODD, and giving the wrong
-- `u ≈ 0.00102`) and therefore asserted `u ↦ −q²·u` with a spurious
-- `(−1)^k` in the bar-even-kernel law. The correct law is
-- `c_k(q⁻¹) = q^{−2k}·c_k(q)` (no sign alternation). The prune's *verdict*
-- (criterion 2b cannot be imposed: `c₂ = −1` fails the law since
-- `−1 ≠ −q^{−4}`) still holds, but the "parity-split ladder" mechanism does
-- not — `u` carries no per-rung sign.
--
-- Statements are over a commutative ring `R` in which `q` and `q² + 1` are units
-- (over an ordered field the second is automatic).  They use no square root: we
-- work with `b²` and `u²`.

import QOU.Core.RingInverse
import Mathlib.Tactic.LinearCombination
import MathlibExt.QStep

namespace QOU.QBeta

open QOU.Core.RingInverse

variable {R : Type*} [CommRing R]

/-- The square of the canonical Hoefsmit ladder base,
`b² = (q⁴ + q² + 1)/(q² + 1)²`. -/
noncomputable def hoefsmitBSq (q : R) : R :=
  (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2

/-- `q⁻² + 1 = q⁻²·(q² + 1)`: the denominator at `q⁻¹` is a unit when the one at `q` is, and
its inverse is `q²` times the inverse of `q² + 1`. -/
theorem inverse_sq_add_one (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (Ring.inverse q ^ 2 + 1) = q ^ 2 * Ring.inverse (q ^ 2 + 1) := by
  apply inverse_eq_of_mul_eq_one
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  linear_combination e1 + Ring.inverse (q ^ 2 + 1) * (q * Ring.inverse q + 1) * e

/-- `b²` written through the Hecke parameter `h = q − q⁻¹`:
`b² = (h² + 3)/(h² + 4)` (the form used by the mainstream `c_k` probes).
This makes bar-evenness manifest, since `h²` is bar-even. -/
theorem hoefsmitBSq_eq_h (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    hoefsmitBSq q
      = ((q - Ring.inverse q) ^ 2 + 3) * Ring.inverse ((q - Ring.inverse q) ^ 2 + 4) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  have hi : Ring.inverse ((q - Ring.inverse q) ^ 2 + 4)
      = (q * Ring.inverse (q ^ 2 + 1)) ^ 2 := by
    apply inverse_eq_of_mul_eq_one
    generalize Ring.inverse (q ^ 2 + 1) = w at *
    generalize Ring.inverse q = u at *
    grind
  unfold hoefsmitBSq
  rw [hi]
  clear hi
  generalize Ring.inverse (q ^ 2 + 1) = w at *
  generalize Ring.inverse q = u at *
  grind

/-- **`b²` is bar-even**: `b²(q⁻¹) = b²(q)`. The Hoefsmit ladder base is
invariant under the bar involution `q ↦ q⁻¹`. -/
theorem hoefsmitBSq_bar_even (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    hoefsmitBSq (Ring.inverse q) = hoefsmitBSq q := by
  have e := Ring.mul_inverse_cancel q hq
  unfold hoefsmitBSq
  rw [inverse_sq_add_one q hq h1]
  generalize Ring.inverse (q ^ 2 + 1) = w at *
  generalize Ring.inverse q = u at *
  grind

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : R) : R := QStep.stepBwd (Ring.inverse q)

/-- `ℏ_q` is **bar-odd-covariant**: `ℏ_q(q⁻¹) = −q·ℏ_q(q)`. -/
theorem hbarQ_bar_odd_covariant (q : R) (hq : IsUnit q) :
    hbarQ (Ring.inverse q) = -q * hbarQ q := by
  unfold hbarQ QStep.stepBwd
  rw [inverse_inverse_of_isUnit hq]
  linear_combination -Ring.mul_inverse_cancel q hq

/-- The squared Q_β expansion variable `u² = b²·(ℏ_q²)²`.  (Working with the
square avoids a square root, keeping everything a ring identity.) -/
noncomputable def uSq (q : R) : R := hoefsmitBSq q * (hbarQ q ^ 2) ^ 2

/-- **The corrected ladder covariance**: `u²(q⁻¹) = q⁴·u²(q)`, i.e.
`u ↦ +q²·u` under the bar involution — `u` is bar-EVEN-covariant.

This is the load-bearing correction: the criterion-2b prune asserted
`u ↦ −q²·u` (bar-odd-covariant) from a non-canonical `b`; the canonical
`b` (bar-even) gives `+q²` with **no sign**, so the bar-even-kernel law on
the coefficients is `c_k(q⁻¹) = q^{−2k}·c_k(q)` with no `(−1)^k`. -/
theorem uSq_bar_covariance (q : R) (hq : IsUnit q) (h1 : IsUnit (q ^ 2 + 1)) :
    uSq (Ring.inverse q) = q ^ 4 * uSq q := by
  unfold uSq
  rw [hoefsmitBSq_bar_even q hq h1, hbarQ_bar_odd_covariant q hq]
  ring

end QOU.QBeta
