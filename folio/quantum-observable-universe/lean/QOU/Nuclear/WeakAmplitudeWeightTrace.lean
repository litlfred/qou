import QOU.Nuclear.NeutronStaticReading
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The weak amplitude as the weight-trace functional on the selected `V³` elements

Bean `qou-8ont` (structural gap 8); audit
`docs/audits/2026-12-07-weak-amplitude-reading-conjecture.md`.

`ACCURACY.md` footnotes [8], [9] name a reading with no conjecture: *the weak amplitude `ε` is the
weight-trace functional on the selected `V³` elements*. `WeakAmplitudeIsWeightTrace` states it.
Its fields are the reading and nothing else:

* **selection** (C2): the proton and neutron elements are the γγ base `V³ = (σ₁σ₂⁻¹)³` on the
  proton weight space `(2,1)` and the neutron weight space `(1,2)`;
* **state** (owner per-state ruling 2026-12-05): each sector mass is read by one tracial, unital,
  linear functional `φ` on the sector algebra `End(W)`, `dim W = 3`;
* **amplitude** (N33): `ε` is `φ` of the neutron element weighted by the Cartan weight `K^{⊗3}`
  of its sector, minus the same for the proton.

What follows is proved:

* `amplitude_eq_trace_third`: the normaliser is forced to be `1/3` (from
  `BetaReadingNormalisation.sector_state_eq`); no normalisation is chosen in the class.
* `amplitude_closed`: `ε = (q − q⁻¹)·P(q)·q⁻⁶/3`, `P` the palindromic polynomial of
  `tr V³ = −P(q)·q⁻⁶`.
* `amplitude_classical_zero`, `closedForm_bar_odd`: the amplitude has a zero at `q = 1` and is
  odd under bar `q ↦ q⁻¹`.
* `qbeta_of_reading`: with C3 under reading R2 (`NucleonSplitScale`),
  `Q_β = |(q − q⁻¹)·P(q)·q⁻⁶/3|·Λ − m_e`.
* `toyInstance`, `toy_amplitude`: the class is inhabited over `ℚ` at `q = 2`, with
  `ε = 1509/128 ≠ 0`, so it is not vacuous.

The one-sided vertex exponent (section `Exponent`): a handed factor `(1+o)^{−k}`,
`o·(q + q⁻¹) = q − q⁻¹`, has bar weight `q^{2k}` (`handed_pow_bar_weight`); θ (`q ↦ −q`) does
not see `k` (`theta_blind`); and under premise R of `NeutronStaticReading` (a static factor on
the bar-odd functional must keep it bar-odd) only `k = 0` is admissible for `q > 1`
(`premiseR_forces_exponent_zero`). The exponent 2 is therefore not forced; it is excluded as a
static factor on the functional, which agrees with reading R2 (the vertex governs the rate).

Layout (ring-first). This module is commutative-ring algebra only: the palindromic polynomial,
the closed form, its bar-oddness and classical zero, and the exponent section. The reading itself
(the class `WeakAmplitudeIsWeightTrace`, whose fields name the `3×3` sector elements and a state on
`End(W)`), the forced normaliser, `amplitude_closed`, `qbeta_of_reading` and the toy instance live
in section `WeakAmplitudeReading` of `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm`, next to the
sector elements `borromeanV3A/B`, `Kp`, `Kn` they are about; names are unchanged
(`QOU.Nuclear.WeakAmplitude.*`).

Commutative ring throughout (`q⁻¹` is `Ring.inverse q`, or an explicit `qi` with `q·qi = 1`); a
linear order only where `1 < q` enters. No measured value, no `sorry`, no new axiom.

-- Ref: [leitner2026] docs/audits/2026-12-07-weak-amplitude-reading-conjecture.md
-- Ref: [leitner2026] docs/audits/2026-12-07-weak-amplitude-e0-narrowing.md
-/

namespace QOU.Nuclear.WeakAmplitude

section Reading

variable {R : Type*} [CommRing R]

/-- The palindromic polynomial with `tr V³ = −P(q)·q⁻⁶` on both nucleon weight spaces. -/
def tracePoly (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- The closed form of the amplitude, in the variables `q`, `qi = q⁻¹` and `third = 1/3`:
`third·(q − qi)·P(q)·qi⁶`. -/
def closedForm (third q qi : R) : R := third * (q - qi) * tracePoly q * qi ^ 6

/-- **The closed form is bar-odd.** With `q·qi = 1`, exchanging `q` and `qi` negates it. -/
theorem closedForm_bar_odd (third q qi : R) (hqi : q * qi = 1) :
    closedForm third qi q = -closedForm third q qi := by
  unfold closedForm tracePoly
  linear_combination (third * (q - qi) ^ 2 * (q + qi) * (q * qi + 1) *
    (q ^ 8 * qi ^ 4 + q ^ 6 * qi ^ 6 - 3 * q ^ 6 * qi ^ 4 + q ^ 6 * qi ^ 2 + q ^ 4 * qi ^ 8 -
      3 * q ^ 4 * qi ^ 6 + 4 * q ^ 4 * qi ^ 4 - 3 * q ^ 4 * qi ^ 2 + q ^ 4 + q ^ 2 * qi ^ 6 -
      3 * q ^ 2 * qi ^ 4 + q ^ 2 * qi ^ 2 + qi ^ 4)) * hqi

/-- **The closed form vanishes at the classical point** `q = qi = 1`. -/
theorem closedForm_classical_zero (third : R) : closedForm third 1 1 = 0 := by
  unfold closedForm; ring

end Reading

section Exponent

/-! ### The one-sided vertex exponent

A handed vertex weight is `1 + o` with `o·(q + qi) = q − qi` (`o = tanh ln q`); its bar
(`q ↔ qi`) is `1 − o`. A factor `(1+o)^{−k}` on the functional is the inverse of `(1+o)^k`. -/

variable {R : Type*} [CommRing R]

/-- **Bar weight of the handed weight.** `1 + o = q²·(1 − o)` when `q·qi = 1` and `q + qi` is
a unit. -/
theorem handed_bar_weight (q qi o : R) (hqi : q * qi = 1) (hs : IsUnit (q + qi))
    (ho : o * (q + qi) = q - qi) : 1 + o = q ^ 2 * (1 - o) := by
  have key : (1 + o - q ^ 2 * (1 - o)) * (q + qi) = 0 * (q + qi) := by
    linear_combination (1 + q ^ 2) * ho - 2 * q * hqi
  exact sub_eq_zero.mp (hs.mul_right_cancel key)

/-- **Bar weight of a power.** `(1+o)^k = q^{2k}·(1−o)^k`: a factor `(1+o)^{−k}` moves by
`q^{2k}` under bar. -/
theorem handed_pow_bar_weight (q qi o : R) (hqi : q * qi = 1) (hs : IsUnit (q + qi))
    (ho : o * (q + qi) = q - qi) (k : ℕ) : (1 + o) ^ k = q ^ (2 * k) * (1 - o) ^ k := by
  rw [handed_bar_weight q qi o hqi hs ho, mul_pow, pow_mul]

/-- **θ does not see the exponent.** Under `θ : q ↦ −q` (so `qi ↦ −qi`) the odd part `o` is
unchanged, so `(1+o)^k` is θ-invariant for every `k`. -/
theorem theta_blind (q qi o oθ : R) (hs : IsUnit (q + qi)) (ho : o * (q + qi) = q - qi)
    (hoθ : oθ * (-q + -qi) = -q - -qi) (k : ℕ) : (1 + oθ) ^ k = (1 + o) ^ k := by
  have h : oθ * (q + qi) = o * (q + qi) := by linear_combination -hoθ - ho
  rw [hs.mul_right_cancel h]

/-- If `G·a = 1` and `G·b = 1` then `a = b`. -/
theorem eq_of_common_inverse {a b G : R} (ha : G * a = 1) (hb : G * b = 1) : a = b := by
  calc a = a * (G * b) := by rw [hb, mul_one]
    _ = (G * a) * b := by ring
    _ = b := by rw [ha, one_mul]

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **A bar-invariant handed factor has exponent zero.** For `q > 1` and `q·qi = 1`, if
`(1+o)^k = (1−o)^k` then `k = 0`. (No division: both sides are multiplied by `(q + qi)^k`.) -/
theorem handed_invariant_forces_zero (q qi o : F) (hq1 : 1 < q) (hqi : q * qi = 1)
    (ho : o * (q + qi) = q - qi) (k : ℕ) (hinv : (1 + o) ^ k = (1 - o) ^ k) : k = 0 := by
  have hp : (1 + o) * (q + qi) = 2 * q := by linear_combination ho
  have hm : (1 - o) * (q + qi) = 2 * qi := by linear_combination -ho
  have e1 : (2 * q) ^ k = (2 * qi) ^ k := by
    rw [← hp, ← hm, mul_pow, mul_pow, hinv]
  have e2 : 2 ^ k * q ^ (2 * k) = 2 ^ k := by
    have : (2 * q) ^ k * q ^ k = (2 * qi) ^ k * q ^ k := by rw [e1]
    calc 2 ^ k * q ^ (2 * k) = (2 * q) ^ k * q ^ k := by rw [mul_pow, two_mul, pow_add]; ring
      _ = (2 * qi) ^ k * q ^ k := this
      _ = 2 ^ k * (q * qi) ^ k := by rw [mul_pow, mul_pow]; ring
      _ = 2 ^ k := by rw [hqi, one_pow, mul_one]
  by_contra hk
  have hlt : 1 < q ^ (2 * k) := one_lt_pow₀ hq1 (by omega)
  have h2 : (0 : F) < 2 ^ k := pow_pos two_pos k
  have : 2 ^ k * 1 < 2 ^ k * q ^ (2 * k) := mul_lt_mul_of_pos_left hlt h2
  rw [mul_one, e2] at this
  exact lt_irrefl _ this

/-- **Premise R forces exponent zero.** Let the functional `e` be bar-odd and nonzero
(`eb = −e`, as `closedForm_bar_odd`), and put on it the handed factor `G = (1+o)^{−k}`
(`G·(1+o)^k = 1`), whose bar is `Gb = (1−o)^{−k}` (`Gb·(1−o)^k = 1`). If the product stays
bar-odd (premise R of `NeutronStaticReading`), then `k = 0`. -/
theorem premiseR_forces_exponent_zero (q qi o e eb G Gb : F) (hq1 : 1 < q) (hqi : q * qi = 1)
    (ho : o * (q + qi) = q - qi) (k : ℕ) (hG : G * (1 + o) ^ k = 1)
    (hGb : Gb * (1 - o) ^ k = 1) (he : e ≠ 0) (hodd : eb = -e)
    (hprod : Gb * eb = -(G * e)) : k = 0 := by
  have hbar : Gb = G :=
    QOU.Nuclear.NeutronStaticReading.static_factor_bar_invariant e eb G Gb he hodd hprod
  rw [hbar] at hGb
  exact handed_invariant_forces_zero q qi o hq1 hqi ho k (eq_of_common_inverse hG hGb)

end Exponent

end QOU.Nuclear.WeakAmplitude
