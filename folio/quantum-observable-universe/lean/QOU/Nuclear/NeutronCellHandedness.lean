import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Where the handedness of the scored neutron Q sits (scope a)

Pure algebra, no measured value. The scored per-state neutron cell in electron units is
`Q/m_e = ([2]³/3)·ε_flavour(V³)·T/f = P(q)(q⁴+1)/(3q⁷(2q−1))`, with
`T = q²/(2q−1) = 1/(1−ℏ_q²)` the tower factor, `f = q²(q²−1)/(q⁴+1)` the U-1 rewrite share and
`P` the palindromic degree-12 polynomial of `FlavourWeightSplit.polyP`. Then

* `polyP_palindromic`: `P(qi)·q¹² = P(q)` when `q·qi = 1`, so `P/q⁶` is bar-invariant;
* `one_add_hbar_mul`: `(1+ℏ_q)·q = 2q − 1` when `ℏ_q·q = q − 1`;
* `cell_eq_invariant_div`: `Q/m_e·(1+ℏ_q) = S` with `S·3q⁸ = P(q⁴+1)`, and
  `S = (P/q⁶)·(q²+q⁻²)/3` is bar-invariant.

So every handed (non-bar-invariant) piece of the scored cell is the single factor `1/(1+ℏ_q)`,
which comes from the energy unit: the `q⁻¹` of `1/f` times the tower in the backward step
`Δ₋ = ℏ_q`. The flavour split and per-state factor contribute no handedness.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §E0 handedness
-/

namespace QOU.Nuclear.NeutronCellHandedness

variable {R : Type*} [CommRing R]

/-- The flavour polynomial `P` (same as `FlavourWeightSplit.polyP`). -/
def polyP (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- `P` is palindromic: `P(qi)·q¹² = P(q)` when `q·qi = 1`. -/
theorem polyP_palindromic (q qi : R) (hqi : q * qi = 1) : polyP qi * q ^ 12 = polyP q := by
  unfold polyP
  linear_combination (q^11*qi^11 - 3*q^11*qi^9 + 3*q^11*qi^7 - 5*q^11*qi^5 + 3*q^11*qi^3 - 3*q^11*qi + q^10*qi^10 - 3*q^10*qi^8 + 3*q^10*qi^6 - 5*q^10*qi^4 + 3*q^10*qi^2 - 3*q^10 + q^9*qi^9 - 3*q^9*qi^7 + 3*q^9*qi^5 - 5*q^9*qi^3 + 3*q^9*qi + q^8*qi^8 - 3*q^8*qi^6 + 3*q^8*qi^4 - 5*q^8*qi^2 + 3*q^8 + q^7*qi^7 - 3*q^7*qi^5 + 3*q^7*qi^3 - 5*q^7*qi + q^6*qi^6 - 3*q^6*qi^4 + 3*q^6*qi^2 - 5*q^6 + q^5*qi^5 - 3*q^5*qi^3 + 3*q^5*qi + q^4*qi^4 - 3*q^4*qi^2 + 3*q^4 + q^3*qi^3 - 3*q^3*qi + q^2*qi^2 - 3*q^2 + q*qi + 1) * hqi

/-- `(1+ℏ_q)·q = 2q − 1` for `ℏ_q·q = q − 1`. -/
theorem one_add_hbar_mul (q hb : R) (hh : hb * q = q - 1) : (1 + hb) * q = 2 * q - 1 := by
  linear_combination hh

/-- The scored cell is a bar-invariant `S` over `1+ℏ_q`. -/
theorem cell_eq_invariant_div [NoZeroDivisors R] (q hb Qm S : R) (hq : q ≠ 0) (h3 : (3 : R) ≠ 0)
    (hh : hb * q = q - 1)
    (hQ : Qm * (3 * q ^ 7 * (2 * q - 1)) = polyP q * (q ^ 4 + 1))
    (hS : S * (3 * q ^ 8) = polyP q * (q ^ 4 + 1)) :
    Qm * (1 + hb) = S := by
  have h1 := one_add_hbar_mul q hb hh
  have h : (Qm * (1 + hb) - S) * (3 * q ^ 8) = 0 := by
    linear_combination 3 * Qm * q ^ 7 * h1 + hQ - hS
  rcases mul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h (mul_ne_zero h3 (pow_ne_zero 8 hq))

end QOU.Nuclear.NeutronCellHandedness
