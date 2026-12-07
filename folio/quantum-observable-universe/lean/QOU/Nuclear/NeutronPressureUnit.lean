import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fusion pressure, the Dirac weights and the E₀ unit (scope a)

Pure algebra, no measured value. `qi` is the inverse of `q`, `hb = 1 − qi` (ℏ_q), and
`P = q + qi − 2` is the bulk quantum pressure of the sl₂ fusion graph (`prop:tower-quantum-pressure`).

* `pressure_mul`: `q·P = (q−1)²`.
* `pressure_eq_zero_iff`: on an ordered ring, with `q·qi = 1` and `q > 0`, `P = 0 ↔ q = 1`.
  A nonzero pressure therefore gives `q ≠ 1` as a result.
* `dirac_weights_sum`: `qi² + 2·qi·hb + hb² = 1`, the weights of 𝒟².
* `e0_eq_mixed_over_pressure`: `(q⁻¹ℏ_q)·(q(q−1)) = P` on a non-zero-divisor, i.e.
  `E₀/m_e = 1/(q(q−1)) = (q⁻¹ℏ_q)/P`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 3
-/

namespace QOU.Nuclear.NeutronPressureUnit

variable {R : Type*} [CommRing R]

theorem pressure_mul (q qi : R) (hqi : q * qi = 1) : q * (q + qi - 2) = (q - 1) ^ 2 := by
  linear_combination hqi

theorem dirac_weights_sum (qi hb : R) (hh : hb = 1 - qi) : qi ^ 2 + 2 * qi * hb + hb ^ 2 = 1 := by
  subst hh; ring

theorem e0_eq_mixed_over_pressure (q qi hb : R) (hqi : q * qi = 1) (hh : hb = 1 - qi) :
    (qi * hb) * (q * (q - 1)) = q + qi - 2 := by
  subst hh; linear_combination (-q*qi + q + qi - 2) * hqi

theorem pressure_eq_zero_iff {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q qi : F) (hqi : q * qi = 1) (hq : 0 < q) : q + qi - 2 = 0 ↔ q = 1 := by
  have h := pressure_mul q qi hqi
  constructor
  · intro h0
    rw [h0, mul_zero] at h
    have : (q - 1) ^ 2 = 0 := h.symm
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this
    linarith
  · intro h1
    subst h1
    have : qi = 1 := by linear_combination hqi
    rw [this]; ring

end QOU.Nuclear.NeutronPressureUnit
