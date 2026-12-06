import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Regular
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.BoostShareIdentity — the Markov share z_D is q times the one-sided half-weight

Generic commutative domain `R`; no ordering, no inverse, no measured value, no archimedean
construct (§7c). The quantities are characterised by their defining equations:

* `o · (q² + 1) = q² − 1`  (`o = (q − q⁻¹)/(q + q⁻¹)`, the value of `tanh (ln q)` over `ℝ`);
* `z · (q² + 1) = q³`      (`z = z_D`, the convention-D Markov parameter).

Consequences, each proved by cancelling the non-zero `q² + 1`:

* `(1 + o)(q² + 1) = 2q²` and `(1 − o)(q² + 1) = 2`;
* `1 + o = q² (1 − o)`, i.e. `(1 + o)/(1 − o) = q²` (Doppler factor of rapidity `ln q`, squared);
* `2 z = q (1 + o)`.

It restates two corpus objects (the bulk share `z_D`, the one-sided vertex weight `1 + o`) as
one; it derives neither the jump from `z_D` to `1/2` nor any vertex factor.
Audit: `docs/audits/2026-12-06-boost-factor-and-tiering-gap-uses.md`.
-/

set_option autoImplicit false

namespace QOU.Core.BoostShareIdentity

variable {R : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
theorem one_add_oneSided (q o : R) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1) :
    (1 + o) * (q ^ 2 + 1) = 2 * q ^ 2 := by
  linear_combination ho

omit [IsDomain R] in
theorem one_sub_oneSided (q o : R) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1) :
    (1 - o) * (q ^ 2 + 1) = 2 := by
  linear_combination -ho

/-- Doppler ratio, cleared of denominators: `1 + o = q² (1 − o)`. -/
theorem doppler_ratio (q o : R) (h1 : q ^ 2 + 1 ≠ 0) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1) :
    1 + o = q ^ 2 * (1 - o) := by
  apply mul_right_cancel₀ h1
  linear_combination (1 + q ^ 2) * ho

/-- `2 · z_D = q · (1 + o)`: the bulk share is `q` times the one-sided half-weight. -/
theorem two_mul_zD (q o z : R) (h1 : q ^ 2 + 1 ≠ 0) (ho : o * (q ^ 2 + 1) = q ^ 2 - 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) : 2 * z = q * (1 + o) := by
  apply mul_right_cancel₀ h1
  linear_combination 2 * hz - q * ho

end QOU.Core.BoostShareIdentity
