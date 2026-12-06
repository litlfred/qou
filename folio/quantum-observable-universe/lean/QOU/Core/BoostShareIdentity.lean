import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# QOU.Core.BoostShareIdentity — the Markov share z_D is q times the one-sided half-weight

Generic field `R`; no ordering, no measured value, no archimedean construct (§7c).

With `o = (q - q⁻¹)/(q + q⁻¹)` (the value of `tanh (ln q)` over `ℝ`, written without `exp`):

* `1 + o = 2 q² / (q² + 1)` and `1 - o = 2 / (q² + 1)`;
* `(1 + o) / (1 - o) = q²` (the Doppler factor of rapidity `ln q` squared);
* `2 · z_D = q · (1 + o)` with `z_D = q³ / (q² + 1)`, the convention-D Markov parameter.

Everything is a field identity, proved by `field_simp`/`ring`. It restates two corpus
objects (the bulk share `z_D`, the one-sided vertex weight `1 + o`) as one; it derives
neither the jump from `z_D` to `1/2` nor any vertex factor.
Audit: `docs/audits/2026-12-06-boost-factor-and-tiering-gap-uses.md`.
-/

set_option autoImplicit false

namespace QOU.Core.BoostShareIdentity

variable {R : Type*} [Field R]

/-- `o = (q - q⁻¹)/(q + q⁻¹)`. -/
noncomputable def oneSided (q : R) : R := (q - q⁻¹) / (q + q⁻¹)

/-- Convention-D Markov parameter `q³/(q² + 1)`. -/
noncomputable def zD (q : R) : R := q ^ 3 / (q ^ 2 + 1)

theorem oneSided_eq (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    oneSided q = (q ^ 2 - 1) / (q ^ 2 + 1) := by
  unfold oneSided
  have h2 : q + q⁻¹ ≠ 0 := by
    intro h
    apply h1
    have : q * (q + q⁻¹) = 0 := by rw [h]; ring
    field_simp at this
    exact this
  field_simp

theorem one_add_oneSided (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    1 + oneSided q = 2 * q ^ 2 / (q ^ 2 + 1) := by
  rw [oneSided_eq q hq h1]; field_simp; ring

theorem one_sub_oneSided (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    1 - oneSided q = 2 / (q ^ 2 + 1) := by
  rw [oneSided_eq q hq h1]; field_simp; ring

/-- Doppler ratio: `(1 + o)/(1 - o) = q²`. -/
theorem doppler_ratio (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) (h2 : (2 : R) ≠ 0) :
    (1 + oneSided q) / (1 - oneSided q) = q ^ 2 := by
  rw [one_add_oneSided q hq h1, one_sub_oneSided q hq h1]
  field_simp

/-- `2 · z_D = q · (1 + o)`: the bulk share is `q` times the one-sided half-weight. -/
theorem two_mul_zD (q : R) (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    2 * zD q = q * (1 + oneSided q) := by
  unfold zD
  rw [one_add_oneSided q hq h1]
  field_simp

end QOU.Core.BoostShareIdentity
