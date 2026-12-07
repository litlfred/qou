import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
import QOU.Nuclear.BetaReadingNormalisationForced
import QOU.Nuclear.NucleonSplitScale
import QOU.Nuclear.NeutronStaticReading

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

Commutative ring throughout (`q⁻¹` is `Ring.inverse q`); a linear order only where `|·|` or
`1 < q` enters. No measured value, no `sorry`, no new axiom.

-- Ref: [leitner2026] docs/audits/2026-12-07-weak-amplitude-reading-conjecture.md
-- Ref: [leitner2026] docs/audits/2026-12-07-weak-amplitude-e0-narrowing.md
-/

namespace QOU.Nuclear.WeakAmplitude

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

section Reading

variable {R : Type*} [CommRing R]

/-- The palindromic polynomial with `tr V³ = −P(q)·q⁻⁶` on both nucleon weight spaces. -/
def tracePoly (q : R) : R :=
  q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- The closed form of the amplitude, in the variables `q`, `qi = q⁻¹` and `third = 1/3`:
`third·(q − qi)·P(q)·qi⁶`. -/
def closedForm (third q qi : R) : R := third * (q - qi) * tracePoly q * qi ^ 6

/-- **The reading, as a conjecture.** The weak amplitude `ε` is the weight-trace functional
on the selected `V³` elements: the elements are `V³` on the two weight spaces (C2), the
reading `φ` is a state on the sector algebra (tracial, unital, linear), and `ε` is the
`K^{⊗3}`-weighted neutron value minus the proton value (N33). No normaliser and no scale
appear among the fields. -/
class WeakAmplitudeIsWeightTrace (q : R) (φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R)
    (Mp Mn : Matrix (Fin 3) (Fin 3) R) (ε : R) : Prop where
  proton_selected : Mp = borromeanV3A q
  neutron_selected : Mn = borromeanV3B q
  state_tracial : ∀ A B : Matrix (Fin 3) (Fin 3) R, φ (A * B) = φ (B * A)
  state_unital : φ 1 = 1
  amplitude_eq : ε = φ (Kn q * Mn) - φ (Kp q * Mp)

theorem trace_Kn_mul (q : R) (M : Matrix (Fin 3) (Fin 3) R) :
    trace (Kn q * M) = Ring.inverse q * trace M := by
  rw [Kn, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]

theorem trace_Kp_mul (q : R) (M : Matrix (Fin 3) (Fin 3) R) :
    trace (Kp q * M) = q * trace M := by
  rw [Kp, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]

/-- **The normaliser is forced.** Under the reading, with `3` invertible, the amplitude is the
`K`-weighted trace difference divided by `dim W = 3`. -/
theorem amplitude_eq_trace_third {q ε : R} {φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R}
    {Mp Mn : Matrix (Fin 3) (Fin 3) R} [h : WeakAmplitudeIsWeightTrace q φ Mp Mn ε]
    (third : R) (h3 : (3 : R) * third = 1) :
    ε = third * (Ring.inverse q * trace Mn - q * trace Mp) := by
  have sn := QOU.Nuclear.BetaReadingNormalisation.sector_state_eq φ h.state_tracial
    h.state_unital third h3 (Kn q * Mn)
  have sp := QOU.Nuclear.BetaReadingNormalisation.sector_state_eq φ h.state_tracial
    h.state_unital third h3 (Kp q * Mp)
  rw [h.amplitude_eq, sn, sp, trace_Kn_mul, trace_Kp_mul]
  ring

/-- **Closed form.** Under the reading, `ε = (q − q⁻¹)·P(q)·q⁻⁶/3`. -/
theorem amplitude_closed {q ε : R} {φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R}
    {Mp Mn : Matrix (Fin 3) (Fin 3) R} [h : WeakAmplitudeIsWeightTrace q φ Mp Mn ε]
    (hq : IsUnit q) (third : R) (h3 : (3 : R) * third = 1) :
    ε = closedForm third q (Ring.inverse q) := by
  rw [amplitude_eq_trace_third (h := h) third h3, h.proton_selected, h.neutron_selected,
    trace_borromeanV3A q hq, trace_borromeanV3B q hq, closedForm, tracePoly]
  ring

/-- **Per-state against the Markov share.** If `mk` is the Markov (whole-space) share,
`d³·mk = q⁻¹·tr M_n − q·tr M_p` with `d = [2]`, then `3·ε = d³·mk`: the reading is the
per-state rescaling of the Markov share, with nothing else between them. -/
theorem three_amplitude_eq_markov {q ε : R} {φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R}
    {Mp Mn : Matrix (Fin 3) (Fin 3) R} [h : WeakAmplitudeIsWeightTrace q φ Mp Mn ε]
    (third : R) (h3 : (3 : R) * third = 1) (d mk : R)
    (hmk : d ^ 3 * mk = Ring.inverse q * trace Mn - q * trace Mp) :
    3 * ε = d ^ 3 * mk := by
  rw [amplitude_eq_trace_third (h := h) third h3, hmk]
  linear_combination (Ring.inverse q * trace Mn - q * trace Mp) * h3

/-- **Zero at the classical point.** At `q = 1` the amplitude vanishes (order one in
`q − q⁻¹`). -/
theorem amplitude_classical_zero {ε : R} {φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R}
    {Mp Mn : Matrix (Fin 3) (Fin 3) R} [WeakAmplitudeIsWeightTrace (1 : R) φ Mp Mn ε]
    (third : R) (h3 : (3 : R) * third = 1) : ε = 0 := by
  rw [amplitude_closed (q := (1 : R)) (φ := φ) (Mp := Mp) (Mn := Mn) (ε := ε) isUnit_one
    third h3, closedForm, Ring.inverse_one]
  ring

/-- **The closed form is bar-odd.** With `q·qi = 1`, exchanging `q` and `qi` negates it. -/
theorem closedForm_bar_odd (third q qi : R) (hqi : q * qi = 1) :
    closedForm third qi q = -closedForm third q qi := by
  unfold closedForm tracePoly
  linear_combination (third * (q - qi) ^ 2 * (q + qi) * (q * qi + 1) *
    (q ^ 8 * qi ^ 4 + q ^ 6 * qi ^ 6 - 3 * q ^ 6 * qi ^ 4 + q ^ 6 * qi ^ 2 + q ^ 4 * qi ^ 8 -
      3 * q ^ 4 * qi ^ 6 + 4 * q ^ 4 * qi ^ 4 - 3 * q ^ 4 * qi ^ 2 + q ^ 4 + q ^ 2 * qi ^ 6 -
      3 * q ^ 2 * qi ^ 4 + q ^ 2 * qi ^ 2 + qi ^ 4)) * hqi

end Reading

section Scored

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **`Q_β` from the reading and C3 (R2).** If the amplitude is the weight-trace functional on
the selected `V³` elements, `m_n − m_p = |ε|·Λ` (`NucleonSplitScale`) and
`Q_β = (m_n − m_p) − m_e`, then `Q_β = |(q − q⁻¹)·P(q)·q⁻⁶/3|·Λ − m_e`. -/
theorem qbeta_of_reading {q ε : R} {φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R}
    {Mp Mn : Matrix (Fin 3) (Fin 3) R} [WeakAmplitudeIsWeightTrace q φ Mp Mn ε]
    (hq : IsUnit q) (third : R) (h3 : (3 : R) * third = 1)
    (Λ Δnp me Qβ : R) [QOU.Nuclear.SplitScale.NucleonSplitScale Λ Δnp ε]
    (hQ : Qβ = Δnp - me) :
    Qβ = |closedForm third q (Ring.inverse q)| * Λ - me := by
  rw [QOU.Nuclear.SplitScale.qbeta_eq_of_split Λ Δnp ε me Qβ hQ,
    amplitude_closed (φ := φ) (Mp := Mp) (Mn := Mn) (ε := ε) hq third h3]

end Scored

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

section Toy

/-! ### Non-vacuity: a toy instance over `ℚ` at `q = 2`

Nothing here is physical; `q = 2` is chosen only to show the class has a model with `ε ≠ 0`. -/

/-- The normalised trace `tr/3` on `End(ℚ³)`. -/
noncomputable def toyState : Matrix (Fin 3) (Fin 3) ℚ →ₗ[ℚ] ℚ :=
  (1 / 3 : ℚ) • Matrix.traceLinearMap (Fin 3) ℚ ℚ

/-- The amplitude of the reading at `q = 2`. -/
noncomputable def toyAmplitude : ℚ :=
  toyState (Kn (2 : ℚ) * borromeanV3B 2) - toyState (Kp (2 : ℚ) * borromeanV3A 2)

instance toyInstance :
    WeakAmplitudeIsWeightTrace (2 : ℚ) toyState (borromeanV3A 2) (borromeanV3B 2)
      toyAmplitude where
  proton_selected := rfl
  neutron_selected := rfl
  state_tracial := fun A B => by
    simp only [toyState, LinearMap.smul_apply, Matrix.traceLinearMap_apply]
    rw [Matrix.trace_mul_comm A B]
  state_unital := by
    simp only [toyState, LinearMap.smul_apply, Matrix.traceLinearMap_apply, Matrix.trace_one,
      Fintype.card_fin, smul_eq_mul]
    norm_num
  amplitude_eq := rfl

/-- The toy amplitude is `(2 − 1/2)·P(2)/(3·2⁶) = 1509/128`, nonzero. -/
theorem toy_amplitude : toyAmplitude = 1509 / 128 := by
  rw [amplitude_closed (q := (2 : ℚ)) (φ := toyState) (Mp := borromeanV3A 2)
    (Mn := borromeanV3B 2) (ε := toyAmplitude) (isUnit_of_invertible (2 : ℚ)) (1 / 3)
    (by norm_num), closedForm,
    tracePoly, Ring.inverse_eq_inv']
  norm_num

theorem toy_amplitude_ne_zero : toyAmplitude ≠ 0 := by rw [toy_amplitude]; norm_num

/-- C3 (R2) is also inhabited alongside it: `Λ = 1`, `Δnp = |ε|`. -/
instance toySplitScale : QOU.Nuclear.SplitScale.NucleonSplitScale (1 : ℚ) |toyAmplitude|
    toyAmplitude :=
  ⟨one_pos, by rw [mul_one]⟩

end Toy

end QOU.Nuclear.WeakAmplitude
