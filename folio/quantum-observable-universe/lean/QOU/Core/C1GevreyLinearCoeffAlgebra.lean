import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Core.C1GevreyLinearCoeffAlgebra — ring-level C1 q-integer and recurrence bounds

Algebraic lemmas extracted from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff`
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7c, §7e).
Everything about the balanced `q`-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` and the two-step C1
recurrence `[m+k]_q b_{m+2} = b_{m+1} + b_m` before logarithms and `Tendsto` holds over any
strictly ordered commutative ring `R`, with `q⁻¹` and `(q − q⁻¹)⁻¹` supplied as explicit
ring inverses `q · qi = 1`, `(q − qi) · d = 1`.

* `qIntBalRing`, `sub_inv_pos`, `qInt_pos`, `qInt_mul_le_succ`, `qInt_eq`: positivity, growth by
  a factor of `q`, and factored form of `[n]_q`.
* `IsC1SolutionRing`, `IsC1SolutionRing.shift`: the offset-`k` C1 recurrence and its 2-step index shift.
* `ratio_two_step_le`: the two-step contraction inequality `r_{m+2} ≤ 1/[m+k+1]_q + q⁻¹ r_m`.
* `pos_of_nonneg_init`: positivity of `b (m + 2)` from `b₁ ≥ 0` and `b₀ + b₁ > 0`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.C1GevreyLinearCoeffAlgebra

section RingQInt

variable {R : Type*} [CommRing R]

/-- The balanced `q`-integer `[n]_q = (qⁿ − qiⁿ) · d` over a commutative ring, where `q · qi = 1`
and `(q − qi) · d = 1`. -/
def qIntBalRing (q qi d : R) (n : ℕ) : R := (q ^ n - qi ^ n) * d

/-- `[n]_q = qⁿ · (1 − (q⁻ⁿ)²) · (q − q⁻¹)⁻¹` over any commutative ring with `q · qi = 1`. -/
theorem qInt_eq {q qi : R} (d : R) (hqi : q * qi = 1) (n : ℕ) :
    qIntBalRing q qi d n = q ^ n * (1 - (qi ^ n) ^ 2) * d := by
  have hqn : q ^ n * qi ^ n = 1 := by
    rw [← mul_pow, hqi, one_pow]
  unfold qIntBalRing
  have hsq : q ^ n * (qi ^ n) ^ 2 = qi ^ n := by
    calc q ^ n * (qi ^ n) ^ 2 = (q ^ n * qi ^ n) * qi ^ n := by ring
      _ = qi ^ n := by rw [hqn, one_mul]
  rw [mul_sub, mul_one, hsq]

/-- The C1-type recurrence with offset `k` for a `q`-integer sequence `Q`:
`Q (m + k) · b (m + 2) = b (m + 1) + b m`. -/
def IsC1SolutionRing (Q : ℕ → R) (k : ℕ) (b : ℕ → R) : Prop :=
  ∀ m, Q (m + k) * b (m + 2) = b (m + 1) + b m

/-- Shifting a solution by two indices shifts the recurrence offset by `2`. -/
theorem IsC1SolutionRing.shift {Q : ℕ → R} {k : ℕ} {b : ℕ → R}
    (hrec : IsC1SolutionRing Q k b) :
    IsC1SolutionRing Q (k + 2) (fun m => b (m + 2)) := by
  intro m
  have := hrec (m + 2)
  simpa [show m + 2 + k = m + (k + 2) by omega, add_assoc] using this

end RingQInt

section OrderedQInt

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem pos_of_mul_eq_one {a e : R} (ha : 0 < a) (he : a * e = 1) : 0 < e := by
  by_contra h
  push_neg at h
  have hle : a * e ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
  rw [he] at hle
  exact absurd hle (not_le.mpr zero_lt_one)

theorem inv_lt_one_of_one_lt {q qi : R} (hq : 1 < q) (hqi : q * qi = 1) : qi < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hprod : q * (1 - qi) = q - 1 := by
    calc q * (1 - qi) = q - q * qi := by ring
      _ = q - 1 := by rw [hqi]
  have h1qi : 0 < 1 - qi := by
    by_contra h
    push_neg at h
    have hle : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    rw [hprod] at hle
    linarith
  linarith

theorem sub_inv_pos {q qi : R} (hq : 1 < q) (hqi : q * qi = 1) : 0 < q - qi := by
  linarith [inv_lt_one_of_one_lt hq hqi]

theorem qInt_pos {q qi d : R} (hq : 1 < q) (hqi : q * qi = 1) (hd : (q - qi) * d = 1)
    {n : ℕ} (hn : 1 ≤ n) : 0 < qIntBalRing q qi d n := by
  have hn0 : n ≠ 0 := by omega
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := pos_of_mul_eq_one hq0 hqi
  have hqi1 : qi < 1 := inv_lt_one_of_one_lt hq hqi
  have hd0 : 0 < d := pos_of_mul_eq_one (sub_inv_pos hq hqi) hd
  have h1 : 1 < q ^ n := one_lt_pow₀ hq hn0
  have h2 : qi ^ n < 1 := pow_lt_one₀ hqi0.le hqi1 hn0
  exact mul_pos (by linarith) hd0

/-- `[n]_q · q ≤ [n+1]_q`: consecutive balanced `q`-integers grow by at least a factor `q`. -/
theorem qInt_mul_le_succ {q qi d : R} (hq : 1 < q) (hqi : q * qi = 1) (hd : (q - qi) * d = 1)
    (n : ℕ) : qIntBalRing q qi d n * q ≤ qIntBalRing q qi d (n + 1) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := pos_of_mul_eq_one hq0 hqi
  have hqi_le_q : qi ≤ q := by linarith [sub_inv_pos hq hqi]
  have hd0 : 0 < d := pos_of_mul_eq_one (sub_inv_pos hq hqi) hd
  have hpow : 0 ≤ qi ^ n := pow_nonneg hqi0.le n
  have hstep : qi ^ (n + 1) ≤ q * qi ^ n := by
    rw [pow_succ']
    exact mul_le_mul_of_nonneg_right hqi_le_q hpow
  have hnum : (q ^ n - qi ^ n) * q ≤ q ^ (n + 1) - qi ^ (n + 1) := by
    rw [pow_succ]
    linarith [show (q ^ n - qi ^ n) * q = q ^ n * q - q * qi ^ n by ring]
  unfold qIntBalRing
  calc (q ^ n - qi ^ n) * d * q = ((q ^ n - qi ^ n) * q) * d := by ring
    _ ≤ (q ^ (n + 1) - qi ^ (n + 1)) * d := mul_le_mul_of_nonneg_right hnum hd0.le

/-- Step 1 of the proof: `r_{m+2} ≤ 1/[m+k+1]_q + q⁻¹ r_m` for `r_m = b_{m+1} · b_m⁻¹`. -/
theorem ratio_two_step_le {q qi d : R} (hq : 1 < q) (hqi : q * qi = 1) (hd : (q - qi) * d = 1)
    {k : ℕ} (hk : 1 ≤ k) {b : ℕ → R} (hb : ∀ m, 0 < b m)
    (hrec : IsC1SolutionRing (qIntBalRing q qi d) k b) (m : ℕ)
    {eb0 eb2 eQ1 : R} (heb0 : b m * eb0 = 1) (heb2 : b (m + 2) * eb2 = 1)
    (heQ1 : qIntBalRing q qi d (m + k + 1) * eQ1 = 1) :
    b (m + 3) * eb2 ≤ eQ1 + qi * (b (m + 1) * eb0) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := pos_of_mul_eq_one hq0 hqi
  set Q := qIntBalRing q qi d (m + k)
  set Q' := qIntBalRing q qi d (m + k + 1)
  have hQ'p : 0 < Q' := qInt_pos hq hqi hd (by omega)
  have hQQ : Q * q ≤ Q' := qInt_mul_le_succ hq hqi hd (m + k)
  have heb0_pos : 0 < eb0 := pos_of_mul_eq_one (hb m) heb0
  have heb2_pos : 0 < eb2 := pos_of_mul_eq_one (hb (m + 2)) heb2
  have heQ1_pos : 0 < eQ1 := pos_of_mul_eq_one hQ'p heQ1
  have h0 := hrec m
  have h1 := hrec (m + 1)
  rw [show m + 1 + k = m + k + 1 by omega, show m + 1 + 2 = m + 3 by omega,
    show m + 1 + 1 = m + 2 by omega] at h1
  have hb3_eq : b (m + 3) * eb2 = eQ1 + eQ1 * (b (m + 1) * eb2) := by
    calc b (m + 3) * eb2 = (Q' * eQ1) * b (m + 3) * eb2 := by rw [heQ1, one_mul]
      _ = eQ1 * (Q' * b (m + 3)) * eb2 := by ring
      _ = eQ1 * (b (m + 2) + b (m + 1)) * eb2 := by rw [h1]
      _ = eQ1 * (b (m + 2) * eb2) + eQ1 * (b (m + 1) * eb2) := by ring
      _ = eQ1 + eQ1 * (b (m + 1) * eb2) := by rw [heb2, mul_one]
  have hr0 : 0 ≤ b (m + 1) * eb0 := mul_nonneg (hb (m + 1)).le heb0_pos.le
  have hkey : b (m + 1) * eb2 ≤ Q * (b (m + 1) * eb0) := by
    have hbm_le : b m ≤ Q * b (m + 2) := by linarith [hb (m + 1), h0]
    have hmul1 : b (m + 1) ≤ (Q * (b (m + 1) * eb0)) * b (m + 2) := by
      calc b (m + 1) = b (m + 1) * (b m * eb0) := by rw [heb0, mul_one]
        _ = (b (m + 1) * eb0) * b m := by ring
        _ ≤ (b (m + 1) * eb0) * (Q * b (m + 2)) := mul_le_mul_of_nonneg_left hbm_le hr0
        _ = (Q * (b (m + 1) * eb0)) * b (m + 2) := by ring
    calc b (m + 1) * eb2 ≤ ((Q * (b (m + 1) * eb0)) * b (m + 2)) * eb2 :=
          mul_le_mul_of_nonneg_right hmul1 heb2_pos.le
      _ = (Q * (b (m + 1) * eb0)) * (b (m + 2) * eb2) := by ring
      _ = Q * (b (m + 1) * eb0) := by rw [heb2, mul_one]
  have hcoef : eQ1 * Q ≤ qi := by
    have hmul1 : Q ≤ qi * Q' := by
      calc Q = Q * (q * qi) := by rw [hqi, mul_one]
        _ = qi * (Q * q) := by ring
        _ ≤ qi * Q' := mul_le_mul_of_nonneg_left hQQ hqi0.le
    calc eQ1 * Q = Q * eQ1 := mul_comm _ _
      _ ≤ (qi * Q') * eQ1 := mul_le_mul_of_nonneg_right hmul1 heQ1_pos.le
      _ = qi * (Q' * eQ1) := by ring
      _ = qi := by rw [heQ1, mul_one]
  rw [hb3_eq]
  have hterm : eQ1 * (b (m + 1) * eb2) ≤ qi * (b (m + 1) * eb0) := by
    calc eQ1 * (b (m + 1) * eb2) ≤ eQ1 * (Q * (b (m + 1) * eb0)) :=
          mul_le_mul_of_nonneg_left hkey heQ1_pos.le
      _ = (eQ1 * Q) * (b (m + 1) * eb0) := by ring
      _ ≤ qi * (b (m + 1) * eb0) := mul_le_mul_of_nonneg_right hcoef hr0
  linarith

/-- Initial data with `b₁ ≥ 0` and `b₀ + b₁ > 0` give a solution positive from `m = 2`
(offset `k ≥ 1`), over any strictly ordered commutative ring. -/
theorem pos_of_nonneg_init {Q : ℕ → R} (hQ : ∀ n, 1 ≤ n → 0 < Q n) {k : ℕ} (hk : 1 ≤ k)
    {b : ℕ → R} (hrec : IsC1SolutionRing Q k b)
    (h1 : 0 ≤ b 1) (h01 : 0 < b 0 + b 1) : ∀ m, 0 < b (m + 2) := by
  have hpos_step : ∀ m, 0 < b (m + 1) + b m → 0 < b (m + 2) := by
    intro m hsum
    have hQm : 0 < Q (m + k) := hQ (m + k) (by omega)
    have heq := hrec m
    by_contra hle
    push_neg at hle
    have hnp : Q (m + k) * b (m + 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hQm.le hle
    linarith
  have hb2 : 0 < b 2 := hpos_step 0 (by linarith)
  have hb3 : 0 < b 3 := hpos_step 1 (by linarith)
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rcases m with _ | _ | m
    · exact hb2
    · exact hb3
    · exact hpos_step (m + 2) (by
        have ha := ih m (by omega)
        have hb' := ih (m + 1) (by omega)
        simpa [add_assoc] using add_pos hb' ha)

end OrderedQInt

end QOU.Core.C1GevreyLinearCoeffAlgebra
