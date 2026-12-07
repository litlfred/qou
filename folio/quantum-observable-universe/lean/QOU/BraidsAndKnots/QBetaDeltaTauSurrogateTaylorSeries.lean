import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms
import QOU.BraidsAndKnots.QBetaDeltaTauSurrogateTaylorCoefficients

/-!
# Taylor series of the surrogate `Δtr_M` at `q = 1`, as a power-series division

`prop:qbeta-delta-tau-surrogate-taylor-coefficients` reads the coefficients
`c₀, …, c₇` of the surrogate `N(q) / D(q)`, `D(q) = 4 q⁸ (q² + q + 1)`, off the
power-series division in `w = q − 1`.  This file states that division as one
exact identity:

    N(1 + w) = D(1 + w) · Σ_{k<8} c_k w^k + w⁸ · Q(w),

with `c_k` the catalogue `delta_tau_M_surrogate_taylor_witness k` and `Q` an
explicit polynomial of degree 9.  Since `D(1) = 12 ≠ 0`, `D(1 + w)` is a unit
in the power-series ring, so the identity determines `c₀, …, c₇` uniquely as the
first eight coefficients of `N(1 + w) / D(1 + w)`.

* `surrogate_taylor_division` — the identity, over any field of characteristic
  zero (the coefficients have denominators 2 and 3 only; no order, no analysis).
* `surrogate_taylor_division_grouped` — the same for the grouped-frame closed
  form, with its coefficients `0, −5/6, 5/6, −41/9, 149/18, −1729/108, 111/4,
  −3665/81`; the first three agree with the canonical frame.
* `delta_tau_M_surrogate_taylor_remainder` — the specialisation to the corpus
  function `delta_tau_M_surrogate`: for real `w` with `1 + w > 0`,
  `Δtr_M^surr(1 + w) = Σ_{k<8} c_k w^k + w⁸ Q(w) / D(1 + w)`.

The independent derivative-tower proofs of each coefficient are
`delta_tau_M_surrogate_taylor_coeff_2 … _7` in
`QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal`.
-/

namespace QOU.BraidKnot

namespace SurrogateTaylor

variable {K : Type*} [Field K] [CharZero K]

/-- Numerator `N(q)` of the canonical (borromean) surrogate. -/
def numer (q : K) : K :=
  2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10
    + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2

/-- Denominator `D(q) = 4 q⁸ (q² + q + 1)`. -/
def denom (q : K) : K := 4 * q^8 * (q^2 + q + 1)

/-- Degree-7 Taylor polynomial `Σ_{k<8} c_k w^k`, with the catalogue coefficients. -/
def taylor7 (w : K) : K :=
  ∑ k ∈ Finset.range 8, ((delta_tau_M_surrogate_taylor_witness k : ℚ) : K) * w ^ k

/-- The remainder quotient `Q(w)` of the division. -/
def remQ (w : K) : K :=
  -135028/27 - 2733046/81*w - 8373548/81*w^2 - 15213049/81*w^3 - 18004298/81*w^4
    - 14369800/81*w^5 - 7731509/81*w^6 - 2706181/81*w^7 - 560207/81*w^8
    - 52408/81*w^9

theorem taylor7_eq (w : K) :
    taylor7 w = -5/6*w + 5/6*w^2 - 23/9*w^3 + 77/18*w^4 + 1349/108*w^5
      - 191/4*w^6 + 26285/162*w^7 := by
  simp only [taylor7, Finset.sum_range_succ, Finset.sum_range_zero,
    delta_tau_M_surrogate_taylor_witness]
  push_cast
  ring

omit [CharZero K] in
/-- `D(1) = 12`, so `D(1 + w)` is a unit of `K[[w]]`. -/
theorem denom_one : denom (1 : K) = 12 := by norm_num [denom]

/-- **The power-series division, canonical frame.** -/
theorem surrogate_taylor_division (w : K) :
    numer (1 + w) = denom (1 + w) * taylor7 w + w ^ 8 * remQ w := by
  rw [taylor7_eq]
  simp only [numer, denom, remQ]
  ring

/-- Numerator of the grouped-frame closed form. -/
def numerGrouped (q : K) : K :=
  -q^11 + q^10 - 2*q^9 + q^8 + q^6 - q^5 - q^3 + 2*q^2 - q + 1

/-- Denominator `4 q⁵ (q² + q + 1)` of the grouped-frame closed form. -/
def denomGrouped (q : K) : K := 4 * q^5 * (q^2 + q + 1)

/-- **The power-series division, grouped frame.**  Coefficients
`0, −5/6, 5/6, −41/9, 149/18, −1729/108, 111/4, −3665/81`. -/
theorem surrogate_taylor_division_grouped (w : K) :
    numerGrouped (1 + w) = denomGrouped (1 + w) *
        (-5/6*w + 5/6*w^2 - 41/9*w^3 + 149/18*w^4 - 1729/108*w^5 + 111/4*w^6
          - 3665/81*w^7)
      + w ^ 8 * (22760/27 + 307865/81*w + 582841/81*w^2 + 593285/81*w^3
          + 343739/81*w^4 + 108289/81*w^5 + 14660/81*w^6) := by
  simp only [numerGrouped, denomGrouped]
  ring

end SurrogateTaylor

open SurrogateTaylor in
/-- **Taylor expansion of `delta_tau_M_surrogate` at `q = 1` to order 7, with exact
remainder.**  For real `w` with `1 + w > 0`,
`Δtr_M^surr(1 + w) = Σ_{k<8} c_k w^k + w⁸ Q(w) / D(1 + w)`, where `c_k` is the
catalogue `delta_tau_M_surrogate_taylor_witness k`. -/
theorem delta_tau_M_surrogate_taylor_remainder (w : ℝ) (hw : 0 < 1 + w) :
    delta_tau_M_surrogate (1 + w) = taylor7 w + w ^ 8 * remQ w / denom (1 + w) := by
  have hD : denom (1 + w) ≠ 0 := by
    unfold denom
    have : 0 < (1 + w) ^ 2 + (1 + w) + 1 := by nlinarith
    positivity
  have e : delta_tau_M_surrogate (1 + w) = numer (1 + w) / denom (1 + w) := rfl
  rw [e, surrogate_taylor_division w, add_div, mul_div_cancel_left₀ _ hD]

end QOU.BraidKnot
