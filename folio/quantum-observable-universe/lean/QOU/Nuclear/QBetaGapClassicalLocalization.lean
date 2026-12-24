import Mathlib.Tactic

/-!
# Where the Q_β magnitude gap lives: the classical limit, not the tower or U-1

Thread "Derive the E₀ tower sum and filament length" (M4), Dec 5 2026. Audit:
`docs/audits/2026-12-05-qbeta-gap-classical-localization.md`. Exact algebra over a commutative
ring (identities cleared of denominators) and exact values over `ℚ`; no measured value enters.

Convention D. The scored weak flavour split is
`ε = (q² − 1)·P/(q⁴(q² + 1)³)`, `P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`, and the canonical
scale (owner rulings Dec 4: U-1 = `m_e/f`, tower `1/(1 − ℏ_q²) = q²/(2q − 1)`) is
`m_e·(q⁴ + 1)/((q² − 1)(2q − 1))`.

1. `qbeta_canonical_closed`: `ε·(canonical/m_e) = (q⁴ + 1)·P/(q⁴(2q − 1)(q² + 1)³)`, as a
   cross-multiplied identity. The U-1 unit cancels the whole factor `q² − 1` of `ε`, so the product
   is a regular rational function at `q = ±1`. (`Q_β/m_e` is its negative.)
2. `qbeta_classical_value`: `Q_β/m_e` at `q = 1` is `3/4`.
3. `tower_at_one`, `u_at_one`: the tower factor `q²/(2q − 1)` and U-1's `1/u = (q⁴ + 1)/(q(q + 1))`
   both equal `1` at `q = 1`.
4. `qbeta_at_neg_one`: at `q = −1` it is `−1/4`; the ratio to the `q = 1` value is the tower
   factor at `−1`, `−1/3`.

Consequence: in the classical limit the canonical `Q_β` is `(3/4)·m_e`, whatever the tower and
whatever the U-1 refinement. Whatever factor `Q_β` is missing at `q = 1` must sit in `P(1) = −3`, in
the normalisation `(q² + 1)³ = 8` of `ε`, or in the residue `g(1)` of the unit `m_e/((q − 1)g)`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.QBetaGapClassicalLocalization

variable {K : Type*} [CommRing K]

/-- The convention-D flavour-split polynomial. -/
def P (q : K) : K := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

theorem P_one : P (1 : K) = -3 := by unfold P; norm_num

theorem P_neg (q : K) : P (-q) = P q := by unfold P; ring

/-- `ε · canonical = (q⁴ + 1)P/(q⁴(2q − 1)(q² + 1)³)`, cross-multiplied: the numerators
`(q² − 1)P·(q⁴ + 1)` and `(q⁴ + 1)P` stand in the same ratio as the denominators
`q⁴(q² + 1)³·(q² − 1)(2q − 1)` and `q⁴(2q − 1)(q² + 1)³`. -/
theorem qbeta_canonical_closed (q : K) :
    ((q ^ 2 - 1) * P q) * (q ^ 4 + 1) * (q ^ 4 * (2 * q - 1) * (q ^ 2 + 1) ^ 3)
      = (q ^ 4 + 1) * P q * ((q ^ 4 * (q ^ 2 + 1) ^ 3) * ((q ^ 2 - 1) * (2 * q - 1))) := by
  ring

/-- The regular rational function `Q_β/m_e` on `ℚ`. -/
def qbetaOverMe (x : ℚ) : ℚ := -(x ^ 4 + 1) * P x / (x ^ 4 * (2 * x - 1) * (x ^ 2 + 1) ^ 3)

/-- Its classical value is `3/4`. -/
theorem qbeta_classical_value : qbetaOverMe 1 = 3 / 4 := by
  unfold qbetaOverMe; rw [P_one]; norm_num

/-- At `q = −1` it is `−1/4`. -/
theorem qbeta_at_neg_one : qbetaOverMe (-1) = -1 / 4 := by
  unfold qbetaOverMe; rw [P_neg, P_one]; norm_num

/-- The tower factor is `1` at `q = 1`. -/
theorem tower_at_one : (1 : ℚ) ^ 2 / (2 * 1 - 1) = 1 := by norm_num

/-- U-1's refinement `1/u = (q⁴ + 1)/(q(q + 1))` is `1` at `q = 1`. -/
theorem u_at_one : ((1 : ℚ) ^ 4 + 1) / (1 * (1 + 1)) = 1 := by norm_num

/-- Any unit `m_e·T/((q − 1)g)` with `T(1) = g(1) = 1` gives the same classical value: the regular
part `−(q + 1)·P/(q⁴(q² + 1)³)` of `−ε/(q − 1)` is `3/4` at `q = 1`. -/
theorem classical_value_any_unit :
    -((1 : ℚ) + 1) * P (1 : ℚ) / ((1 : ℚ) ^ 4 * ((1 : ℚ) ^ 2 + 1) ^ 3) = 3 / 4 := by
  rw [P_one]; norm_num

/-! ## What `3/4` is made of at `q = 1`

At `q = 1` the Hecke algebra is the group algebra of `S₃`, and the γγ base becomes `(s₀s₁)³ = 1`
(`v3_classical_trivial`), so its trace on a nucleon weight space is that space's dimension, `3`
(the three positions of the odd quark, `C(3,1)`). The leading term of `ε = ε_n − ε_p` is then
`(q⁻¹ − q)·3/[2]³ ≈ −2(q − 1)·3/8`. So the classical value is
`Q_β/m_e = 2 · 3/8 = 3/4` (`classical_value_split`): the Cartan weight gap `2` of one flipped strand
(`K` goes from `q⁻¹` to `q`), times the fraction `3/8` of the three-strand states in one nucleon sector.

The `3/8` is the Markov-trace normalisation (`÷[2]³`). A per-state reading divides the same
`K`-weighted trace by `dim W = 3` instead, which replaces `3/8` by `1` and gives `2`
(`classical_value_sector_normalised`), the production flavour cell (M6, PR #11677). Which of the two
the β reading uses is a reading choice, not proved here.
-/

/-- `(s₀ s₁)³ = 1` in `S₃`: the γγ base is trivial at `q = 1`. -/
theorem v3_classical_trivial :
    (Equiv.swap (0 : Fin 3) 1 * Equiv.swap (1 : Fin 3) 2) ^ 3 = 1 := by decide

/-- The nucleon weight space has dimension `3 = C(3,1)` inside `2³ = 8` states. -/
theorem nucleon_sector_fraction : (Nat.choose 3 1 : ℚ) / 2 ^ 3 = 3 / 8 := by norm_num [Nat.choose]

/-- `3/4 = 2 · 3/8`: Cartan gap times sector fraction. -/
theorem classical_value_split : qbetaOverMe 1 = 2 * ((Nat.choose 3 1 : ℚ) / 2 ^ 3) := by
  rw [qbeta_classical_value, nucleon_sector_fraction]; norm_num

/-- Per-state reading: the `K`-weighted sector trace divided by `dim W = 3` instead of `[2]³`.
Its classical value is `(2³/3) · (3/4) = 2 = 2 · (C(3,1)/3)`. -/
theorem classical_value_sector_normalised :
    ((2 : ℚ) ^ 3 / 3) * qbetaOverMe 1 = 2 * ((Nat.choose 3 1 : ℚ) / 3) := by
  rw [qbeta_classical_value]; norm_num [Nat.choose]

end QOU.Nuclear.QBetaGapClassicalLocalization
