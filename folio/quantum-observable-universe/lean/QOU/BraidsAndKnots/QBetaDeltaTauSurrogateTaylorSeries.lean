import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms
import QOU.BraidsAndKnots.QBetaDeltaTauSurrogateTaylorCoefficients

/-!
# Taylor series of the surrogate `Δtr_M` at `q = 1`, as a power-series division

`prop:qbeta-delta-tau-surrogate-taylor-coefficients` reads the coefficients
`c₀, …, c₇` of the surrogate `N(q) / D(q)`, `D(q) = 4 q⁸ (q² + q + 1)`, off the
power-series division in `w = q − 1`.  This file states that division as one
exact identity, with the denominators cleared (`324 = lcm` of the denominators of the
`c_k`, `81` that of the remainder):

    324 · N(1 + w) = D(1 + w) · Σ_{k<8} (324 c_k) w^k + 4 w⁸ · (81 Q(w)),

with `c_k` the catalogue `delta_tau_M_surrogate_taylor_witness k` (`324 c_k ∈ ℤ`,
`taylorCoeffCleared_eq_catalogue`) and `81 Q` an explicit integer polynomial of degree 9.
Since `D(1) = 12`, `D(1 + w)` is a unit in the power-series ring over any ring where `12`
is a unit, so the identity determines `c₀, …, c₇` uniquely as the first eight coefficients
of `N(1 + w) / D(1 + w)`.

* `surrogate_taylor_division` — the identity, over any commutative ring (no fractions,
  no order, no analysis).
* `surrogate_taylor_division_grouped` — the same for the grouped-frame closed
  form, whose coefficients are `0, −5/6, 5/6, −41/9, 149/18, −1729/108, 111/4,
  −3665/81` (cleared: `0, −270, 270, −1476, 2682, −5187, 8991, −14660`); the first three
  agree with the canonical frame.
* `delta_tau_M_surrogate_taylor_remainder` — the specialisation to the corpus
  function `delta_tau_M_surrogate`: for real `w` with `1 + w > 0`,
  `Δtr_M^surr(1 + w) = Σ_{k<8} c_k w^k + w⁸ Q(w) / D(1 + w)`.

The independent derivative-tower proofs of each coefficient are
`delta_tau_M_surrogate_taylor_coeff_2 … _7` in
`QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal`.
-/

namespace QOU.BraidKnot

namespace SurrogateTaylor

/-- The catalogue coefficients times `324`: `324 c_k`, an integer. -/
def taylorCoeffCleared : ℕ → ℤ
  | 0 => 0
  | 1 => -270
  | 2 => 270
  | 3 => -828
  | 4 => 1386
  | 5 => 4047
  | 6 => -15471
  | 7 => 52570
  | _ => 0

/-- `324 c_k` is the catalogue coefficient `c_k = delta_tau_M_surrogate_taylor_witness k`
with its denominator cleared, for every `k`. -/
theorem taylorCoeffCleared_eq_catalogue (k : ℕ) :
    ((taylorCoeffCleared k : ℤ) : ℚ) = 324 * delta_tau_M_surrogate_taylor_witness k := by
  rcases k with _ | _ | _ | _ | _ | _ | _ | _ | k
  all_goals try norm_num [taylorCoeffCleared, delta_tau_M_surrogate_taylor_witness]
  all_goals (show ((0 : ℤ) : ℚ) = 324 * 0; simp)

section Ring

variable {R : Type*} [CommRing R]

/-- Numerator `N(q)` of the canonical (borromean) surrogate. -/
def numer (q : R) : R :=
  2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10
    + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2

/-- Denominator `D(q) = 4 q⁸ (q² + q + 1)`. -/
def denom (q : R) : R := 4 * q^8 * (q^2 + q + 1)

/-- Cleared degree-7 Taylor polynomial `Σ_{k<8} (324 c_k) w^k`. -/
def taylor7Cleared (w : R) : R :=
  ∑ k ∈ Finset.range 8, ((taylorCoeffCleared k : ℤ) : R) * w ^ k

/-- The cleared remainder quotient `81 Q(w)`. -/
def remQCleared (w : R) : R :=
  -405084 - 2733046*w - 8373548*w^2 - 15213049*w^3 - 18004298*w^4
    - 14369800*w^5 - 7731509*w^6 - 2706181*w^7 - 560207*w^8
    - 52408*w^9

theorem taylor7Cleared_eq (w : R) :
    taylor7Cleared w = -270*w + 270*w^2 - 828*w^3 + 1386*w^4 + 4047*w^5
      - 15471*w^6 + 52570*w^7 := by
  simp only [taylor7Cleared, Finset.sum_range_succ, Finset.sum_range_zero, taylorCoeffCleared]
  push_cast
  ring

/-- `D(1) = 12`, so `D(1 + w)` is a unit of `R[[w]]` whenever `12` is a unit of `R`. -/
theorem denom_one : denom (1 : R) = 12 := by norm_num [denom]

/-- **The power-series division, canonical frame**, denominators cleared:
`324 N(1 + w) = D(1 + w) · Σ_{k<8} (324 c_k) w^k + 4 w⁸ · 81 Q(w)`. -/
theorem surrogate_taylor_division (w : R) :
    324 * numer (1 + w) = denom (1 + w) * taylor7Cleared w + 4 * w ^ 8 * remQCleared w := by
  rw [taylor7Cleared_eq]
  simp only [numer, denom, remQCleared]
  ring

/-- Numerator of the grouped-frame closed form. -/
def numerGrouped (q : R) : R :=
  -q^11 + q^10 - 2*q^9 + q^8 + q^6 - q^5 - q^3 + 2*q^2 - q + 1

/-- Denominator `4 q⁵ (q² + q + 1)` of the grouped-frame closed form. -/
def denomGrouped (q : R) : R := 4 * q^5 * (q^2 + q + 1)

/-- **The power-series division, grouped frame**, denominators cleared.  The coefficients
`0, −5/6, 5/6, −41/9, 149/18, −1729/108, 111/4, −3665/81` appear multiplied by `324`, the
remainder `22760/27 + 307865/81 w + …` multiplied by `81`. -/
theorem surrogate_taylor_division_grouped (w : R) :
    324 * numerGrouped (1 + w) = denomGrouped (1 + w) *
        (-270*w + 270*w^2 - 1476*w^3 + 2682*w^4 - 5187*w^5 + 8991*w^6 - 14660*w^7)
      + 4 * w ^ 8 * (68280 + 307865*w + 582841*w^2 + 593285*w^3
          + 343739*w^4 + 108289*w^5 + 14660*w^6) := by
  simp only [numerGrouped, denomGrouped]
  ring

end Ring

/-- Degree-7 Taylor polynomial `Σ_{k<8} c_k w^k` over `ℝ`, with the catalogue coefficients. -/
noncomputable def taylor7 (w : ℝ) : ℝ :=
  ∑ k ∈ Finset.range 8, ((delta_tau_M_surrogate_taylor_witness k : ℚ) : ℝ) * w ^ k

/-- The remainder quotient `Q(w) = (81 Q(w)) / 81` over `ℝ`. -/
noncomputable def remQ (w : ℝ) : ℝ := remQCleared w / 81

/-- `324 · taylor7 = taylor7Cleared`, read off `taylorCoeffCleared_eq_catalogue`. -/
theorem taylor7_mul_324 (w : ℝ) : 324 * taylor7 w = taylor7Cleared w := by
  simp only [taylor7, taylor7Cleared, Finset.sum_range_succ, Finset.sum_range_zero,
    taylorCoeffCleared, delta_tau_M_surrogate_taylor_witness]
  push_cast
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
  have hdiv : numer (1 + w) = denom (1 + w) * taylor7 w + w ^ 8 * remQ w := by
    have h := surrogate_taylor_division w
    rw [← taylor7_mul_324] at h
    have h324 : (324 : ℝ) ≠ 0 := by norm_num
    apply mul_left_cancel₀ h324
    rw [h]
    unfold remQ
    ring
  have e : delta_tau_M_surrogate (1 + w) = numer (1 + w) / denom (1 + w) := rfl
  rw [e, hdiv, add_div, mul_div_cancel_left₀ _ hD]

end QOU.BraidKnot
