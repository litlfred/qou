import QOU.Nuclear.DFrameCkLadderExact

/-!
# Where a factor above 1 can enter the D-frame `Q_β` row

Bean `qou-cds1`. Audit: `docs/audits/2026-12-05-qbeta-d-frame-factor-above-one.md`.
Probe: `computations/probes/qbeta_d_frame_factor_above_one_probe.py`.

Lead (relayed from the accuracy thread, Dec 4–5 2026): the C-frame cos factor cannot exceed 1,
but the ruled base needs a factor above 1; find the object that supplies it.

## What is proved (any commutative ring, sorry-free)

1. `ladder_at_zero`: every ladder `∏ (1 + c_k x^k)`, rungs of any sign, is `1` at `x = 0`.
   So no ladder (D-frame or C-frame) moves the classical value `Q_β/m_e = 3/4`.
2. `scored_bar_split`: with `t = q + q⁻¹ = [2]` and `s = q² + q⁻²`, the canonical scored row
   (U-1 class unit, tower-summed; `QBetaGapClassicalLocalization.qbetaOverMe`) is

       Q_β/m_e · (2q − 1) · t³ = − q · s · (s³ − 3s² + 1),

   i.e. `Q_β/m_e = (q/(2q − 1)) · S(t)` with `S(t) = −s(s³ − 3s² + 1)/t³` a function of `[2]` alone.
   The only factor that is not bar-invariant (`q ↦ q⁻¹`) is `q/(2q − 1)`. It equals `1` at `q = 1`
   and `2q − 1 − q = q − 1` (`bar_odd_gap`), so it is below `1` for every `q > 1`.
3. `loop_extra_eq`: the weak-current loop's extra term carries `q⁴(q⁴ + q² + 1) = q⁶(s + 1)`, so the
   current-loop multiplier on `ε` is `1 − (s+1)/(s³ − 3s² + 1)`, again a function of `s` alone.
   The per-state multiplier `[2]³/3 = t³/3` is one by definition.

So every reading on record multiplies the row by a bar-invariant function of `[2]`. A factor above 1
must come from the bar-invariant part (the classical count, the normalisation, the element, or the
unit residue `g(1)`), never from the ladder or the bar-odd flow.
-/

namespace QOU.QBeta.DFrameFactorAboveOne

open QOU.QBeta.DFrameCkLadder
open Finset

variable {R : Type*} [CommRing R]

/-- Every product ladder is `1` at `x = 0`, whatever its rungs. -/
theorem ladder_at_zero (c : ℕ → R) (n : ℕ) :
    ∏ k ∈ range n, (1 + c k * (0 : R) ^ (k + 1)) = 1 := by
  apply prod_eq_one
  intro k _
  simp

/-- `q⁴ + 1 = q² · s`, `s = q² + q⁻²`. -/
theorem quartic_eq (q qi : R) (h : q * qi = 1) :
    q ^ 4 + 1 = q ^ 2 * (q ^ 2 + qi ^ 2) := by
  linear_combination (-(1 + q * qi)) * h

/-- `(q² + 1)³ = q³ · [2]³`, `[2] = q + q⁻¹`. -/
theorem two_cubed (q qi : R) (h : q * qi = 1) :
    (q ^ 2 + 1) ^ 3 = q ^ 3 * (q + qi) ^ 3 := by
  linear_combination
    (-((q ^ 2 + 1) ^ 2 + (q ^ 2 + 1) * (q ^ 2 + q * qi) + (q ^ 2 + q * qi) ^ 2)) * h

/-- The weak-current loop's extra term: `q⁴(q⁴ + q² + 1) = q⁶(s + 1)`. -/
theorem loop_extra_eq (q qi : R) (h : q * qi = 1) :
    q ^ 4 * (q ^ 4 + q ^ 2 + 1) = q ^ 6 * ((q ^ 2 + qi ^ 2) + 1) := by
  linear_combination (-(q ^ 4 * (1 + q * qi))) * h

/-- The bar-odd factor's gap: `(2q − 1) − q = q − 1`. -/
theorem bar_odd_gap (q : R) : (2 * q - 1) - q = q - 1 := by ring

/-- **The scored row splits into a bar-odd flow `q/(2q − 1)` and a function of `[2]`.**
`Qr` is `Q_β/m_e` for the canonical row, `QBetaGapClassicalLocalization.qbetaOverMe`
(`−(q⁴+1)P/(q⁴(2q−1)(q²+1)³)`), given with its denominator cleared. -/
theorem scored_bar_split (q qi Qr : R) (h : q * qi = 1)
    (hQ : Qr * (q ^ 4 * (2 * q - 1) * (q ^ 2 + 1) ^ 3) = -((q ^ 4 + 1) * Pq q)) :
    Qr * ((2 * q - 1) * (q + qi) ^ 3) =
      -(q * (q ^ 2 + qi ^ 2) *
        ((q ^ 2 + qi ^ 2) ^ 3 - 3 * (q ^ 2 + qi ^ 2) ^ 2 + 1)) := by
  have e1 := quartic_eq q qi h
  have e2 := Pq_eq_cubic q qi h
  have e3 := two_cubed q qi h
  set s := q ^ 2 + qi ^ 2 with hs
  set c := s ^ 3 - 3 * s ^ 2 + 1 with hc
  have hQ' : Qr * (q ^ 7 * (2 * q - 1) * (q + qi) ^ 3) = -(q ^ 8 * s * c) := by
    linear_combination hQ - Qr * q ^ 4 * (2 * q - 1) * e3 - (q ^ 4 + 1) * e2 - q ^ 6 * c * e1
  have h7 : q ^ 7 * qi ^ 7 = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination qi ^ 7 * hQ' - (Qr * (2 * q - 1) * (q + qi) ^ 3 + q * s * c) * h7

end QOU.QBeta.DFrameFactorAboveOne

#print axioms QOU.QBeta.DFrameFactorAboveOne.ladder_at_zero
#print axioms QOU.QBeta.DFrameFactorAboveOne.scored_bar_split
#print axioms QOU.QBeta.DFrameFactorAboveOne.loop_extra_eq
