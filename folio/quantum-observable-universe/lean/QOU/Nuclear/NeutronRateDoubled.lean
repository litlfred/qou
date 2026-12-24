import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Rate as a trace on the doubled space: the conjugate leg (pass 9A)

Pure algebra over a commutative ring, denominators cleared. No measured value.

`d = [2]`, `T = Tr_s(K^{⊗3}β)`, the share `d³·ε_share = T`. The rate on
`W ⊗ (V^{⊗3})*` with conjugate leg `Y` is `r`, with `24·r = T·qtr(Y)` (multiplicativity of the
quantum trace, hypothesis `hq`; classical dimension `3·2³ = 24`).

* `rate_leg`: `24·r = ε_share·d³·y` for any leg value `y = qtr(Y)`.
* `rate_identity_leg`: `Y = 1`, `y = d³`, gives `24·r = d⁶·ε_share` (the pass-8 cell).
* `borromean_minus_cube`: with `q·d = q²+1` and `q⁷·B = −(q²+1)N₁₂(q)` (`B = qtr(V³)`),
  `q⁷(B − d³) = −(q−1)⁴(q+1)⁴(q²+1)(q²−q+1)(q²+q+1)`. The quantum return `Y = V³` differs
  from the identity leg at order `(q−1)⁴`.
* `borromean_bar_invariant`: `q¹⁴·N(q⁻¹) = N(q)` for the numerator `N = (q²+1)N₁₂`, given
  `q·qi = 1`. The bar-conjugate leg gives the same factor as `V³` (amphichirality).
* `borromean_classical`: `N(1) = −8`, so `qtr(V³)` tends to `8 = 2³` at `q = 1`.
* `quadratic_rate`: on `W ⊗ W*` with `x ⊗ x̄`, `9·r = T²` and `3·e = T` give `9·r = 9·e²`:
  the rate is `ε_ps²`, quadratic, not the linear scored cell.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 9A
-/

namespace QOU.Nuclear.NeutronRateDoubled

variable {R : Type*} [CommRing R]

theorem rate_leg {d T y r eShare : R}
    (hq : 24 * r = T * y) (hs : d ^ 3 * eShare = T) :
    24 * r = eShare * d ^ 3 * y := by
  rw [hq, ← hs]; ring

theorem rate_identity_leg {d T r eShare : R}
    (hq : 24 * r = T * d ^ 3) (hs : d ^ 3 * eShare = T) :
    24 * r = d ^ 6 * eShare := by
  rw [hq, ← hs]; ring

theorem borromean_minus_cube {q d B : R}
    (hd : q * d = q ^ 2 + 1)
    (hB : q ^ 7 * B = -(q ^ 2 + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)) :
    q ^ 7 * (B - d ^ 3) =
      -(q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 2 + 1) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1) := by
  linear_combination hB - q ^ 4 * (q ^ 2 * d ^ 2 + q * d * (q ^ 2 + 1) + (q ^ 2 + 1) ^ 2) * hd

theorem borromean_bar_invariant {q qi : R} (h : q * qi = 1) :
    q ^ 14 * ((qi ^ 2 + 1) *
      (qi ^ 12 - 3 * qi ^ 10 + 2 * qi ^ 8 - 4 * qi ^ 6 + 2 * qi ^ 4 - 3 * qi ^ 2 + 1)) =
    (q ^ 2 + 1) *
      (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) := by
  linear_combination (q^13*qi^13 - 2*q^13*qi^11 - q^13*qi^9 - 2*q^13*qi^7 - 2*q^13*qi^5 - q^13*qi^3 - 2*q^13*qi + q^12*qi^12 - 2*q^12*qi^10 - q^12*qi^8 - 2*q^12*qi^6 - 2*q^12*qi^4 - q^12*qi^2 - 2*q^12 + q^11*qi^11 - 2*q^11*qi^9 - q^11*qi^7 - 2*q^11*qi^5 - 2*q^11*qi^3 - q^11*qi + q^10*qi^10 - 2*q^10*qi^8 - q^10*qi^6 - 2*q^10*qi^4 - 2*q^10*qi^2 - q^10 + q^9*qi^9 - 2*q^9*qi^7 - q^9*qi^5 - 2*q^9*qi^3 - 2*q^9*qi + q^8*qi^8 - 2*q^8*qi^6 - q^8*qi^4 - 2*q^8*qi^2 - 2*q^8 + q^7*qi^7 - 2*q^7*qi^5 - q^7*qi^3 - 2*q^7*qi + q^6*qi^6 - 2*q^6*qi^4 - q^6*qi^2 - 2*q^6 + q^5*qi^5 - 2*q^5*qi^3 - q^5*qi + q^4*qi^4 - 2*q^4*qi^2 - q^4 + q^3*qi^3 - 2*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1) * h

theorem borromean_classical :
    -((1 : R) ^ 2 + 1) *
      ((1 : R) ^ 12 - 3 * 1 ^ 10 + 2 * 1 ^ 8 - 4 * 1 ^ 6 + 2 * 1 ^ 4 - 3 * 1 ^ 2 + 1) = 8 := by
  norm_num

theorem quadratic_rate {T r e : R} (hr : 9 * r = T ^ 2) (he : 3 * e = T) :
    9 * r = 9 * e ^ 2 := by
  rw [hr, ← he]; ring

end QOU.Nuclear.NeutronRateDoubled
