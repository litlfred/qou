import Mathlib.Tactic

/-!
# Where the Q_β magnitude gap lives: the classical limit, not the tower or U-1

Thread "Derive the E₀ tower sum and filament length" (M4), Dec 5 2026. Audit:
`docs/audits/2026-12-05-qbeta-gap-classical-localization.md`. Exact algebra over a field; no
measured value enters.

Convention D. The scored weak flavour split is
`ε = (q² − 1)·P/(q⁴(q² + 1)³)`, `P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`, and the canonical
scale (owner rulings Dec 4: U-1 = `m_e/f`, tower `1/(1 − ℏ_q²) = q²/(2q − 1)`) is
`m_e·(q⁴ + 1)/((q² − 1)(2q − 1))`.

1. `qbeta_canonical_closed`: `−ε·(canonical/m_e) = −(q⁴ + 1)·P/(q⁴(2q − 1)(q² + 1)³)`. The U-1 unit
   cancels the whole factor `q² − 1` of `ε`, so the product is a regular rational function at
   `q = ±1`.
2. `qbeta_classical_value`: its value at `q = 1` is `3/4`.
3. `tower_at_one`, `u_at_one`: the tower factor `q²/(2q − 1)` and U-1's `1/u = (q⁴ + 1)/(q(q + 1))`
   both equal `1` at `q = 1`.

Consequence: in the classical limit the canonical `Q_β` is `(3/4)·m_e`, whatever the tower and
whatever the U-1 refinement. Neither can change that number; they act only on the flow from
`q = 1` to `q₀`. Whatever factor `Q_β` is missing at `q = 1` must sit in `P(1) = −3`, in the
normalisation `(q² + 1)³ = 8` of `ε`, or in the residue `g(1)` of the unit `m_e/((q − 1)g)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.Nuclear.QBetaGapClassicalLocalization

variable {K : Type*} [Field K] [CharZero K]

/-- The convention-D flavour-split polynomial. -/
def P (q : K) : K := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- The scored weak flavour split `ε`. -/
def eps (q : K) : K := (q ^ 2 - 1) * P q / (q ^ 4 * (q ^ 2 + 1) ^ 3)

/-- The canonical scale in units of `m_e`: U-1 class unit times the tower factor. -/
def canonical (q : K) : K := (q ^ 4 + 1) / ((q ^ 2 - 1) * (2 * q - 1))

theorem P_one : P (1 : K) = -3 := by unfold P; norm_num

/-- The canonical `Q_β/m_e` is a rational function regular at `q = ±1`. -/
theorem qbeta_canonical_closed {q : K} (hq : q ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (h3 : q ^ 2 + 1 ≠ 0) :
    -eps q * canonical q = -(q ^ 4 + 1) * P q / (q ^ 4 * (2 * q - 1) * (q ^ 2 + 1) ^ 3) := by
  unfold eps canonical
  field_simp

/-- Its classical value is `3/4`. -/
theorem qbeta_classical_value :
    -((1 : K) ^ 4 + 1) * P (1 : K) / ((1 : K) ^ 4 * (2 * 1 - 1) * ((1 : K) ^ 2 + 1) ^ 3)
      = 3 / 4 := by
  rw [P_one]; norm_num

/-- The tower factor is `1` at `q = 1`. -/
theorem tower_at_one : (1 : K) ^ 2 / (2 * 1 - 1) = 1 := by norm_num

/-- U-1's refinement `1/u = (q⁴ + 1)/(q(q + 1))` is `1` at `q = 1`. -/
theorem u_at_one : ((1 : K) ^ 4 + 1) / (1 * (1 + 1)) = 1 := by norm_num

/-- Any unit `m_e·T/((q − 1)g)` with `T(1) = g(1) = 1` gives the same classical value: the
regular part of `−ε/((q − 1)g)·T` at `q = 1` is `−2·P(1)/8 = 3/4`. Stated on the regular
part `−(q + 1)·P/(q⁴(q² + 1)³)`. -/
theorem classical_value_any_unit :
    -((1 : K) + 1) * P (1 : K) / ((1 : K) ^ 4 * ((1 : K) ^ 2 + 1) ^ 3) = 3 / 4 := by
  rw [P_one]; norm_num

/-- A checkable consequence of the tower's `q ↦ −q` breaking: at `q = −1` the canonical
`Q_β/m_e` is `−1/4`, not `∓3/4`. The ratio to the `q = 1` value is the tower factor at `−1`,
namely `−1/3`. So "`Q_β/m_e → −3/4` at both `q = ±1`" holds for the order-zero class unit,
not for the canonical (tower-summed) scale. -/
theorem qbeta_at_neg_one :
    -((-1 : K) ^ 4 + 1) * P (-1 : K) / ((-1 : K) ^ 4 * (2 * (-1) - 1) * ((-1 : K) ^ 2 + 1) ^ 3)
      = -1 / 4 := by
  unfold P; norm_num

end QOU.Nuclear.QBetaGapClassicalLocalization
