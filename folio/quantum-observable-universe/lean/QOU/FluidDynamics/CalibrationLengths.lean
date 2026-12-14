import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The three calibration lengths (audit 2026-12-14, issue #14248)

Scope (a). Ring-first over a generic commutative ring, no fractions, no measured value.
Audit: `docs/audits/length-dimensional/2026-12-14-cal-lengths-findings.md`.

CAL-1 (`m_e`) and CAL-3 (`m_π`) are masses, so each gives one length; CAL-2 fixes the pure number
`q`, so a CAL-2 length is `λ_C · f(q)`. Here `f = f_β` is the ruled `z_D` width length ratio
`ħc/Q_β ÷ λ_C = 2q³(q²+1)/((q+1)(q⁴+1))`, carried as data `f` with its defining equation.

* `length_exponents_two_masses`: with `ħ, c, m_e, m_π`, a monomial is a length iff
  `a = 1, b = -1, d + e = -1`; the lengths are `λ_C · (m_e/m_π)^e`, two units and no third.
* `trace_zD_delta_short`: the convention-D Markov trace of `Δ_S`, doubled (`h² − 2hz`), at
  `z(q²+1) = q³` and `hq = q² − 1`, satisfies `q²(q²+1)(h² − 2hz) = −(q²−1)(q⁴+1)`.
* `calTwo_sub_one`: `(f − 1)(q+1)(q⁴+1) = (q−1)(q⁴+2q²+2q+1)`, so `f = 1` at `q = 1` (the
  CAL-2 length meets `λ_C` classically) with first-order slope `6/4 = 3/2`.
* `calTwo_bar`: `f(q⁻¹) = q⁻³ f(q)` (bar weight 3), in ring form.
* `calTwo_mul_trace`: `f · (h² − 2hz) = −2q(q−1)` up to the factor `q²(q²+1)(q+1)(q⁴+1)`; that
  is `f_β · |tr| = q(q − 1) = f_ε`, so the width length is `ħc/ε` divided by one Markov trace.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.CalibrationLengths

/-- `ħ^a c^b m_e^d m_π^e` (dimensions `M L² T⁻¹`, `L T⁻¹`, `M`, `M`) is a length exactly when
`a = 1`, `b = -1`, `d + e = -1`. -/
theorem length_exponents_two_masses (a b d e : ℤ) :
    (a + d + e = 0 ∧ 2 * a + b = 1 ∧ -a - b = 0) ↔ (a = 1 ∧ b = -1 ∧ d + e = -1) := by
  omega

variable {R : Type*} [CommRing R]

theorem trace_zD_delta_short (q h z : R) (hh : h * q = q ^ 2 - 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) * (h ^ 2 - 2 * h * z) = -((q ^ 2 - 1) * (q ^ 4 + 1)) := by
  linear_combination (q ^ 2 + 1) * (h * q + (q ^ 2 - 1)) * hh - 2 * h * q ^ 2 * hz
    - 2 * q ^ 4 * hh

theorem calTwo_sub_one (q f : R) (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1)) :
    (f - 1) * ((q + 1) * (q ^ 4 + 1)) = (q - 1) * (q ^ 4 + 2 * q ^ 2 + 2 * q + 1) := by
  linear_combination hf

/-- The first-order coefficient at the classical point: the cofactor is `6` and the
denominator is `4` at `q = 1`. -/
theorem calTwo_slope_data :
    ((1 : R) ^ 4 + 2 * 1 ^ 2 + 2 * 1 + 1 = 6) ∧ (((1 : R) + 1) * (1 ^ 4 + 1) = 4) := by
  constructor <;> norm_num

theorem calTwo_bar (q qi f g : R) (hq : q * qi = 1)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1))
    (hg : g * ((qi + 1) * (qi ^ 4 + 1)) = 2 * qi ^ 3 * (qi ^ 2 + 1)) :
    (q ^ 3 * g - f) * ((q + 1) * (q ^ 4 + 1)) = 0 := by
  linear_combination (-1 : R) * hf + q ^ 8 * hg
    + (-g * q ^ 7 * qi ^ 4 - g * q ^ 7 * qi ^ 3 - g * q ^ 7 - g * q ^ 6 * qi ^ 3
      - g * q ^ 6 * qi ^ 2 - g * q ^ 5 * qi ^ 2 - g * q ^ 5 * qi - g * q ^ 4 * qi - g * q ^ 4
      - g * q ^ 3 + 2 * q ^ 7 * qi ^ 4 + 2 * q ^ 7 * qi ^ 2 + 2 * q ^ 6 * qi ^ 3
      + 2 * q ^ 6 * qi + 2 * q ^ 5 * qi ^ 2 + 2 * q ^ 5 + 2 * q ^ 4 * qi + 2 * q ^ 3) * hq

theorem calTwo_mul_trace (q f t : R)
    (hf : f * ((q + 1) * (q ^ 4 + 1)) = 2 * q ^ 3 * (q ^ 2 + 1))
    (ht : q ^ 2 * (q ^ 2 + 1) * t = -((q ^ 2 - 1) * (q ^ 4 + 1))) :
    q ^ 2 * (q ^ 2 + 1) * ((q + 1) * (q ^ 4 + 1)) * (f * t + 2 * q * (q - 1)) = 0 := by
  linear_combination q ^ 2 * (q ^ 2 + 1) * t * hf + 2 * q ^ 3 * (q ^ 2 + 1) * ht

end QOU.FluidDynamics.CalibrationLengths
