import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic
import QOU.Nuclear.TetIndexTriality
import Mathlib.RingTheory.LaurentSeries

/-!
# QOU.QBeta.FiveTwoWSeries — the 5₂ q-series `H⁺_{k,m}` and their q-difference equation

Bean `qou-vr3q`. GGM 2012.00062 §6 builds the matrix `W_m(q)` whose `3 × 3`
entries are `H^±_{k,m+i}(q)`. This file defines the three `+` columns

* `H⁺_{0,m} = Σ_n a_n(m)`,
* `H⁺_{1,m} = Σ_n a_n(m) (1 + 2n + m − 3 E₁^{(n)})`,
* `6 H⁺_{2,m} = Σ_n a_n(m) (6 (1 + 2n + m − 3 E₁^{(n)})² − 18 E₂^{(n)} − E₂)`,

with `a_n(m) = q^{n(n+1) + nm} / (q;q)_n³`,
`E_l^{(n)} = Σ_{s ≥ 1} s^{l−1} q^{s(n+1)} / (1 − q^s)` and `E₂ = 1 − 24 Σ σ₁(j) q^j`
(GGM eqs Hp0m, eq:Eln), and proves that each solves GGM eq (52qdiffp), for every
integer `m`:

`y_m − 3 y_{m+1} + (3 − q^{2+m}) y_{m+2} − y_{m+3} = 0`.

(`H⁺_{2,m}` is handled as `6 H⁺_{2,m}` so that everything stays over `ℤ`; the
equation is linear, so this is the same statement.)

## Coefficient form

`Hc k m j = [q^j]` of the `k`-th column (a Laurent coefficient). The recursion
reads, coefficientwise (`H_rec`, `k ≤ 2`),

`Hc k m j − 3 Hc k (m+1) j + 3 Hc k (m+2) j − Hc k (m+2) (j−2−m) − Hc k (m+3) j = 0`.

Proof: the `n+1` summands telescope against the `n`-th summand of
`q^{2+m} H⁺_{k,m+2}` through the identity `ser_id`, which uses
`(1 − q^{n+1})³ / (q)_{n+1}³ = 1/(q)_n³` together with
`E_l^{(n)} = E_l^{(n+1)} + q^{n+1}·(…)/(1 − q^{n+1})^l`. The `n = 0` combination
vanishes. No analysis, no measured value, no fit.

Not yet here: the `−` columns `H⁻`, `det W = 2` and the orthogonality relations
of GGM Theorem 6.

-- Ref: [garoufalidis-gu-marino2023peacock] GGM 2012.00062 eq (Hp0m), eq (52qdiffp), Thm thm.520
-/

namespace QOU.QBeta.FiveTwoWSeries

open PowerSeries Finset QOU.QBeta.TetIndexTriality

/-! ### The Eisenstein-type series of GGM eq (eq:Eln) -/

/-- `1/(1 - q^k)`. -/
noncomputable def ui (k : ℕ) : PowerSeries ℤ := invOfUnit (1 - X ^ k) 1

theorem ui_mul {k : ℕ} (hk : 0 < k) : (1 - X ^ k) * ui k = 1 :=
  mul_invOfUnit _ _ (by simp [map_sub, zero_pow hk.ne'])

/-- `E_1^{(n)}(q) = Σ_{s ≥ 1} q^{s(n+1)}/(1 - q^s)`, built from
`E_1^{(0)} = Σ_j d(j) q^j` by GGM's recursion `E_1^{(n)} = E_1^{(n-1)} - q^n/(1-q^n)`. -/
noncomputable def E1 : ℕ → PowerSeries ℤ
  | 0 => mk fun j => ((Nat.divisors j).card : ℤ)
  | n + 1 => E1 n - X ^ (n + 1) * ui (n + 1)

/-- `E_2^{(n)}(q) = Σ_{s ≥ 1} s q^{s(n+1)}/(1 - q^s)`, built from
`E_2^{(0)} = Σ_j σ₁(j) q^j` by `E_2^{(n)} = E_2^{(n-1)} - q^n/(1-q^n)²`. -/
noncomputable def E2n : ℕ → PowerSeries ℤ
  | 0 => mk fun j => ((∑ d ∈ Nat.divisors j, d : ℕ) : ℤ)
  | n + 1 => E2n n - X ^ (n + 1) * ui (n + 1) ^ 2

/-- The weight-2 Eisenstein series `E_2(q) = 1 - 24 Σ_j σ₁(j) q^j`. -/
noncomputable def Eis2 : PowerSeries ℤ := 1 - 24 * E2n 0

/-- `1 + 2n + m - 3 E_1^{(n)}(q)`. -/
noncomputable def L (n : ℕ) (m : ℤ) : PowerSeries ℤ :=
  ((1 + 2 * n + m : ℤ) : PowerSeries ℤ) - 3 * E1 n

/-- The summand factors of `H⁺_{0,m}`, `H⁺_{1,m}`, and `6 H⁺_{2,m}` (GGM eqs Hp0m–Hp2m;
the third column is scaled by 6 to stay over `ℤ`). -/
noncomputable def P : ℕ → ℕ → ℤ → PowerSeries ℤ
  | 0, _, _ => 1
  | 1, n, m => L n m
  | 2, n, m => 6 * L n m ^ 2 - 18 * E2n n - Eis2
  | _, _, _ => 0

/-! ### Coefficients of `H⁺_{k,m}` -/

/-- Exponent `n(n+1) + nm` of the `n`-th summand. -/
def eP (m : ℤ) (n : ℕ) : ℤ := (n : ℤ) * (n + 1) + n * m

/-- `[q^j]` of the `n`-th summand `q^{eP m n} P_k / (q)_n³`. -/
noncomputable def tH (k : ℕ) (m j : ℤ) (n : ℕ) : ℤ := cz (iqp n ^ 3 * P k n m) (j - eP m n)

/-- Cut-off for the `n`-sum. -/
def cutH (m j : ℤ) : ℕ := (|m| + |j| + 2).toNat

theorem eP_gt (m j : ℤ) (n : ℕ) (hn : cutH m j ≤ n) : j < eP m n := by
  have hc : |m| + |j| + 2 ≤ (n : ℤ) := by
    have := Int.self_le_toNat (|m| + |j| + 2); unfold cutH at hn; omega
  have h0 : (0 : ℤ) ≤ n := by positivity
  have h1 : -(↑n * |m|) ≤ ↑n * m := by
    have := neg_abs_le m
    nlinarith
  have hj := le_abs_self j
  have p1 := mul_le_mul_of_nonneg_left (show |j| + 2 ≤ (n : ℤ) - |m| by linarith) h0
  unfold eP; nlinarith [abs_nonneg m, abs_nonneg j]

theorem tH_far (k : ℕ) (m j : ℤ) (n : ℕ) (hn : cutH m j ≤ n) : tH k m j n = 0 := by
  unfold tH; rw [cz_neg _ (by have := eP_gt m j n hn; omega)]

/-- `Hc k m j = [q^j] H⁺_{k,m}(q)` for `k = 0, 1`, and `[q^j] 6 H⁺_{2,m}(q)` for `k = 2`. -/
noncomputable def Hc (k : ℕ) (m j : ℤ) : ℤ := ∑ n ∈ range (cutH m j), tH k m j n

theorem Hc_sum (k : ℕ) (m j : ℤ) (N : ℕ) (hN : cutH m j ≤ N) :
    Hc k m j = ∑ n ∈ range N, tH k m j n := by
  unfold Hc
  apply Finset.sum_subset (Finset.range_mono hN)
  intro n _ hn'
  exact tH_far k m j n (by simpa using hn')

/-! ### `cz` is linear and shifts with `X^a` -/

theorem cz_add (F G : PowerSeries ℤ) (i : ℤ) : cz (F + G) i = cz F i + cz G i := by
  unfold cz; split_ifs <;> simp

theorem cz_sub (F G : PowerSeries ℤ) (i : ℤ) : cz (F - G) i = cz F i - cz G i := by
  unfold cz; split_ifs <;> simp

theorem cz_int_mul (c : ℤ) (F : PowerSeries ℤ) (i : ℤ) :
    cz ((c : PowerSeries ℤ) * F) i = c * cz F i := by
  unfold cz
  split_ifs
  · rw [show ((c : PowerSeries ℤ)) = C c by simp, coeff_C_mul]
  · ring

theorem cz_X_pow_mul (a : ℕ) (G : PowerSeries ℤ) (i : ℤ) :
    cz (X ^ a * G) i = cz G (i - a) := by
  unfold cz
  rw [mul_comm, coeff_mul_X_pow']
  by_cases hi : 0 ≤ i
  · by_cases ha : (a : ℤ) ≤ i
    · rw [if_pos hi, if_pos (by omega), if_pos (by omega),
        show (i - (a : ℤ)).toNat = i.toNat - a by omega]
    · rw [if_pos hi, if_neg (by omega), if_neg (by omega)]
  · rw [if_neg hi, if_neg (by omega)]

/-! ### The summand identity -/

theorem L_shift (n : ℕ) (m c : ℤ) : L n (m + c) = L n m + (c : PowerSeries ℤ) := by
  unfold L; push_cast; ring

theorem L_down (n : ℕ) (m : ℤ) :
    L n (m + 2) = L (n + 1) m - 3 * (X ^ (n + 1) * ui (n + 1)) := by
  unfold L; simp only [E1]; push_cast; ring

theorem E2n_down (n : ℕ) : E2n n = E2n (n + 1) + X ^ (n + 1) * ui (n + 1) ^ 2 := by
  simp only [E2n]; ring

/-- Series form: `Σ_{k'} c_{k'} q^{k'(n+1)} a_{n+1}(m+k') = a_n(m+2)` up to the common
`q^{eP m (n+1)}`, with `c = (1, -3, 3, -1)`. -/
theorem ser_id (k : ℕ) (hk : k ≤ 2) (n : ℕ) (m : ℤ) :
    iqp (n + 1) ^ 3 * P k (n + 1) m - 3 * (X ^ (n + 1) * (iqp (n + 1) ^ 3 * P k (n + 1) (m + 1)))
      + 3 * (X ^ (2 * (n + 1)) * (iqp (n + 1) ^ 3 * P k (n + 1) (m + 2)))
      - X ^ (3 * (n + 1)) * (iqp (n + 1) ^ 3 * P k (n + 1) (m + 3))
      = iqp n ^ 3 * P k n (m + 2) := by
  have hu := ui_mul (show 0 < n + 1 by omega)
  set x := (X : PowerSeries ℤ) ^ (n + 1) with hx
  set u := ui (n + 1)
  set G := iqp (n + 1) ^ 3
  have h2 : (X : PowerSeries ℤ) ^ (2 * (n + 1)) = x ^ 2 := by rw [hx, ← pow_mul, mul_comm]
  have h3 : (X : PowerSeries ℤ) ^ (3 * (n + 1)) = x ^ 3 := by rw [hx, ← pow_mul, mul_comm]
  have hG : iqp n ^ 3 = G * (1 - x) ^ 3 := by rw [iqp_pred n]; ring
  rw [h2, h3, hG]
  interval_cases k
  · simp only [P]; ring
  · simp only [P]
    rw [L_shift (n + 1) m 1, L_shift (n + 1) m 2, L_shift (n + 1) m 3, L_down]
    push_cast
    linear_combination (3 * G * x * (x - 1) ^ 2) * hu
  · simp only [P]
    rw [L_shift (n + 1) m 1, L_shift (n + 1) m 2, L_shift (n + 1) m 3, L_down, E2n_down n]
    push_cast
    linear_combination (-18 * G * x * (x - 1) * (-2 * L (n + 1) m * x + 2 * L (n + 1) m
      + 3 * u * x ^ 2 - 4 * u * x + u - 3 * x + 1)) * hu

/-! ### GGM eq (52qdiffp) -/

theorem eP_shift (m : ℤ) (n : ℕ) (c : ℤ) : eP (m + c) n = eP m n + c * n := by
  unfold eP; ring

theorem eP_succ (m : ℤ) (n : ℕ) : eP (m + 2) n + 2 + m = eP m (n + 1) := by
  unfold eP; push_cast; ring

theorem tH_shift (k : ℕ) (m j : ℤ) (n : ℕ) (c : ℕ) :
    tH k (m + c) j (n + 1)
      = cz (X ^ (c * (n + 1)) * (iqp (n + 1) ^ 3 * P k (n + 1) (m + c))) (j - eP m (n + 1)) := by
  unfold tH
  rw [cz_X_pow_mul, eP_shift]
  congr 1; push_cast; ring

/-- The combination at `n = 0` vanishes. -/
theorem comb_zero (k : ℕ) (hk : k ≤ 2) (m j : ℤ) :
    tH k m j 0 - 3 * tH k (m + 1) j 0 + 3 * tH k (m + 2) j 0 - tH k (m + 3) j 0 = 0 := by
  unfold tH
  simp only [eP, Nat.cast_zero, zero_mul, add_zero, sub_zero, iqp_zero, one_pow, one_mul]
  interval_cases k
  · simp only [P]; ring
  · simp only [P]
    rw [L_shift 0 m 1, L_shift 0 m 2, L_shift 0 m 3]
    simp only [cz_add]
    rw [show ((1 : ℤ) : PowerSeries ℤ) = ((1 : ℤ) : PowerSeries ℤ) * 1 by ring,
      show ((2 : ℤ) : PowerSeries ℤ) = ((2 : ℤ) : PowerSeries ℤ) * 1 by ring,
      show ((3 : ℤ) : PowerSeries ℤ) = ((3 : ℤ) : PowerSeries ℤ) * 1 by ring,
      cz_int_mul, cz_int_mul, cz_int_mul]
    ring
  · simp only [P]
    rw [L_shift 0 m 1, L_shift 0 m 2, L_shift 0 m 3]
    have e : ∀ c : ℤ, 6 * (L 0 m + (c : PowerSeries ℤ)) ^ 2 - 18 * E2n 0 - Eis2
        = (6 * L 0 m ^ 2 - 18 * E2n 0 - Eis2) + ((12 * c : ℤ) : PowerSeries ℤ) * L 0 m
          + ((6 * c ^ 2 : ℤ) : PowerSeries ℤ) * 1 := by intro c; push_cast; ring
    rw [e 1, e 2, e 3]
    simp only [cz_add, cz_int_mul]
    ring

theorem comb_succ (k : ℕ) (hk : k ≤ 2) (m j : ℤ) (n : ℕ) :
    tH k m j (n + 1) - 3 * tH k (m + 1) j (n + 1) + 3 * tH k (m + 2) j (n + 1)
      - tH k (m + 3) j (n + 1) = tH k (m + 2) (j - 2 - m) n := by
  have h0 : tH k m j (n + 1) = cz (iqp (n + 1) ^ 3 * P k (n + 1) m) (j - eP m (n + 1)) := rfl
  rw [h0, show (m + 1) = m + ((1 : ℕ) : ℤ) by norm_num, tH_shift,
    show (m + 2) = m + ((2 : ℕ) : ℤ) by norm_num, tH_shift,
    show (m + 3) = m + ((3 : ℕ) : ℤ) by norm_num, tH_shift]
  have hR : tH k (m + ((2 : ℕ) : ℤ)) (j - 2 - m) n
      = cz (iqp n ^ 3 * P k n (m + 2)) (j - eP m (n + 1)) := by
    unfold tH
    rw [show m + ((2 : ℕ) : ℤ) = m + 2 by norm_num]
    congr 1
    have := eP_succ m n
    push_cast at this ⊢
    linarith
  rw [hR, ← ser_id k hk n m]
  simp only [cz_add, cz_sub, Nat.cast_ofNat, one_mul]
  rw [show (3 : PowerSeries ℤ) = ((3 : ℤ) : PowerSeries ℤ) by norm_num, cz_int_mul, cz_int_mul]
  push_cast
  ring

/-- **GGM eq (52qdiffp) for the columns `H⁺_{0,m}`, `H⁺_{1,m}`, `6 H⁺_{2,m}`, every `m ∈ ℤ`**,
coefficientwise: `[q^j] (y_m − 3 y_{m+1} + (3 − q^{2+m}) y_{m+2} − y_{m+3}) = 0`. -/
theorem H_rec (k : ℕ) (hk : k ≤ 2) (m j : ℤ) :
    Hc k m j - 3 * Hc k (m + 1) j + 3 * Hc k (m + 2) j - Hc k (m + 2) (j - 2 - m)
      - Hc k (m + 3) j = 0 := by
  set N := cutH m j + cutH (m + 1) j + cutH (m + 2) j + cutH (m + 3) j
    + cutH (m + 2) (j - 2 - m)
  rw [Hc_sum k m j (N + 1) (by omega), Hc_sum k (m + 1) j (N + 1) (by omega),
    Hc_sum k (m + 2) j (N + 1) (by omega), Hc_sum k (m + 3) j (N + 1) (by omega),
    Hc_sum k (m + 2) (j - 2 - m) N (by omega)]
  have key : ∑ n ∈ range (N + 1), (tH k m j n - 3 * tH k (m + 1) j n + 3 * tH k (m + 2) j n
      - tH k (m + 3) j n) = ∑ n ∈ range N, tH k (m + 2) (j - 2 - m) n := by
    rw [sum_range_succ', comb_zero k hk, add_zero]
    exact sum_congr rfl (fun n _ => comb_succ k hk m j n)
  rw [sum_sub_distrib, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum] at key
  linarith
section EveryItem

/-- The coefficients of `q^k/(1 - q^k)`. -/
theorem coeff_X_pow_mul_ui {k : ℕ} (hk : 0 < k) (j : ℕ) :
    coeff j (X ^ k * ui k) = if k ∣ j ∧ j ≠ 0 then 1 else 0 := by
  have hA : (1 - X ^ k) * (mk fun j => if k ∣ j ∧ j ≠ 0 then (1 : ℤ) else 0) = X ^ k := by
    ext i
    rw [sub_mul, one_mul, map_sub, coeff_X_pow_mul', coeff_X_pow]
    simp only [coeff_mk]
    rcases lt_trichotomy i k with h | h | h
    · have h1 : ¬ (k ∣ i ∧ i ≠ 0) := fun ⟨hd, h0⟩ =>
        absurd (Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hd) (by omega)
      rw [if_neg h1, if_neg (show ¬ k ≤ i by omega), if_neg (show ¬ i = k by omega), sub_zero]
    · subst h
      simp [hk.ne']
    · have : (k ∣ i ∧ i ≠ 0) ↔ (k ∣ i - k ∧ i - k ≠ 0) := by
        rw [Nat.dvd_sub_iff_left h.le (dvd_refl k)]
        constructor
        · rintro ⟨a, _⟩; exact ⟨a, by omega⟩
        · rintro ⟨a, _⟩; exact ⟨a, by omega⟩
      rw [if_pos h.le, if_neg (show ¬ i = k by omega)]
      simp only [this, sub_self]
  have : X ^ k * ui k = mk fun j => if k ∣ j ∧ j ≠ 0 then (1 : ℤ) else 0 := by
    calc _ = ((1 - X ^ k) * ui k) * (mk fun j => if k ∣ j ∧ j ≠ 0 then (1 : ℤ) else 0) := by
          nth_rewrite 1 [← hA]; ring
      _ = _ := by rw [ui_mul hk, one_mul]
  rw [this, coeff_mk]

/-- The coefficients of `q^k/(1 - q^k)²`. -/
theorem coeff_X_pow_mul_ui_sq {k : ℕ} (hk : 0 < k) (j : ℕ) :
    coeff j (X ^ k * ui k ^ 2) = if k ∣ j then ((j / k : ℕ) : ℤ) else 0 := by
  have hA : (1 - X ^ k) * (mk fun j => if k ∣ j then ((j / k : ℕ) : ℤ) else 0) = X ^ k * ui k := by
    ext i
    rw [sub_mul, one_mul, map_sub, coeff_X_pow_mul', coeff_X_pow_mul_ui hk]
    simp only [coeff_mk]
    by_cases h : k ≤ i
    · rw [if_pos h]
      by_cases hd : k ∣ i
      · obtain ⟨c, rfl⟩ := hd
        have hc : 1 ≤ c := by
          rcases Nat.eq_zero_or_pos c with rfl | h'
          · omega
          · exact h'
        obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le' hc
        have e : k * (c + 1) - k = k * c := by rw [Nat.mul_succ]; omega
        rw [e, if_pos (Dvd.intro _ rfl), if_pos (Dvd.intro _ rfl), if_pos ⟨Dvd.intro _ rfl,
          (Nat.mul_pos hk (Nat.succ_pos c)).ne'⟩, Nat.mul_div_cancel_left _ hk,
          Nat.mul_div_cancel_left _ hk]
        push_cast; ring
      · have h1 : ¬ k ∣ i - k := by rwa [Nat.dvd_sub_iff_left h (dvd_refl k)]
        rw [if_neg hd, if_neg h1, if_neg (fun x : k ∣ i ∧ i ≠ 0 => hd x.1), sub_zero]
    · rw [if_neg h]
      by_cases hd : k ∣ i
      · have : i = 0 := by
          by_contra h0
          exact h (Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hd)
        subst this; simp
      · rw [if_neg hd, if_neg (fun x : k ∣ i ∧ i ≠ 0 => hd x.1), sub_zero]
  have : X ^ k * ui k ^ 2 = mk fun j => if k ∣ j then ((j / k : ℕ) : ℤ) else 0 := by
    calc _ = ((1 - X ^ k) * ui k) * (mk fun j => if k ∣ j then ((j / k : ℕ) : ℤ) else 0) := by
          rw [mul_right_comm, hA]; ring
      _ = _ := by rw [ui_mul hk, one_mul]
  rw [this, coeff_mk]

/-- The step in `n` of one summand `q^{s(n+1)}/(1 - q^s)`. -/
theorem summand_step {s : ℕ} (hs : 0 < s) (n : ℕ) :
    X ^ (s * (n + 1)) * ui s - X ^ (s * (n + 1 + 1)) * ui s = X ^ (s * (n + 1)) := by
  have : X ^ (s * (n + 1)) * ui s - X ^ (s * (n + 1 + 1)) * ui s =
      X ^ (s * (n + 1)) * ((1 - X ^ s) * ui s) := by
    rw [show s * (n + 1 + 1) = s * (n + 1) + s by ring, pow_add]; ring
  rw [this, ui_mul hs, mul_one]

/-- **`E_1^{(n)} = Σ_{s ≥ 1} q^{s(n+1)}/(1 - q^s)`**, coefficient by coefficient: only `s ≤ j`
reaches the power `q^j`. -/
theorem coeff_E1 (n j : ℕ) :
    coeff j (E1 n) = ∑ s ∈ Finset.Icc 1 j, coeff j (X ^ (s * (n + 1)) * ui s) := by
  induction n with
  | zero =>
    simp only [E1, coeff_mk, zero_add, mul_one]
    rw [Finset.sum_congr rfl fun s hs => coeff_X_pow_mul_ui (Finset.mem_Icc.mp hs).1 j,
      Finset.sum_boole]
    congr 2
    ext s
    simp only [Nat.mem_divisors, Finset.mem_filter, Finset.mem_Icc]
    constructor
    · rintro ⟨a, b⟩
      exact ⟨⟨Nat.pos_of_dvd_of_pos a (Nat.pos_of_ne_zero b),
        Nat.le_of_dvd (Nat.pos_of_ne_zero b) a⟩, a, b⟩
    · exact fun h => h.2
  | succ n ih =>
    have key : ∑ s ∈ Finset.Icc 1 j, coeff j (X ^ (s * (n + 1)) * ui s) -
        ∑ s ∈ Finset.Icc 1 j, coeff j (X ^ (s * (n + 1 + 1)) * ui s) =
        coeff j (X ^ (n + 1) * ui (n + 1)) := by
      rw [← Finset.sum_sub_distrib, coeff_X_pow_mul_ui (Nat.succ_pos n)]
      rw [Finset.sum_congr rfl fun s hs => by
        rw [← map_sub, summand_step (Finset.mem_Icc.mp hs).1, coeff_X_pow]]
      by_cases h : (n + 1) ∣ j ∧ j ≠ 0
      · rw [if_pos h]
        obtain ⟨⟨c, rfl⟩, h0⟩ := h
        have hc : 0 < c := Nat.pos_of_ne_zero fun h => h0 (by rw [h, mul_zero])
        rw [Finset.sum_eq_single c]
        · rw [if_pos (mul_comm _ _)]
        · intro b _ hb
          rw [if_neg]
          intro e
          exact hb (Nat.eq_of_mul_eq_mul_right (Nat.succ_pos n) (by rw [← e, mul_comm]))
        · intro hn
          exact absurd (Finset.mem_Icc.mpr ⟨hc, Nat.le_mul_of_pos_left _ (Nat.succ_pos n)⟩) hn
      · rw [if_neg h]
        refine Finset.sum_eq_zero fun s hs => if_neg fun e => h ⟨⟨s, by rw [e, mul_comm]⟩, ?_⟩
        have := Finset.mem_Icc.mp hs
        omega
    simp only [E1, map_sub]
    rw [ih, ← key]; ring

/-- **`E_2^{(n)} = Σ_{s ≥ 1} s q^{s(n+1)}/(1 - q^s)`**, coefficient by coefficient. -/
theorem coeff_E2n (n j : ℕ) :
    coeff j (E2n n) = ∑ s ∈ Finset.Icc 1 j, (s : ℤ) * coeff j (X ^ (s * (n + 1)) * ui s) := by
  induction n with
  | zero =>
    simp only [E2n, coeff_mk, zero_add, mul_one]
    have e : ∑ s ∈ Finset.Icc 1 j, (s : ℤ) * coeff j (X ^ s * ui s) =
        ∑ s ∈ Finset.Icc 1 j, if s ∣ j ∧ j ≠ 0 then (s : ℤ) else 0 :=
      Finset.sum_congr rfl fun s hs => by
        rw [coeff_X_pow_mul_ui (Finset.mem_Icc.mp hs).1 j, mul_ite, mul_one, mul_zero]
    rw [e, ← Finset.sum_filter, Nat.cast_sum]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext s
    simp only [Nat.mem_divisors, Finset.mem_filter, Finset.mem_Icc]
    constructor
    · rintro ⟨a, b⟩
      exact ⟨⟨Nat.pos_of_dvd_of_pos a (Nat.pos_of_ne_zero b),
        Nat.le_of_dvd (Nat.pos_of_ne_zero b) a⟩, a, b⟩
    · exact fun h => h.2
  | succ n ih =>
    have key : ∑ s ∈ Finset.Icc 1 j, (s : ℤ) * coeff j (X ^ (s * (n + 1)) * ui s) -
        ∑ s ∈ Finset.Icc 1 j, (s : ℤ) * coeff j (X ^ (s * (n + 1 + 1)) * ui s) =
        coeff j (X ^ (n + 1) * ui (n + 1) ^ 2) := by
      rw [← Finset.sum_sub_distrib, coeff_X_pow_mul_ui_sq (Nat.succ_pos n)]
      rw [Finset.sum_congr rfl fun s hs => by
        rw [← mul_sub, ← map_sub, summand_step (Finset.mem_Icc.mp hs).1, coeff_X_pow]]
      by_cases h : (n + 1) ∣ j
      · rw [if_pos h]
        obtain ⟨c, rfl⟩ := h
        rw [Nat.mul_div_cancel_left _ (Nat.succ_pos n)]
        rcases Nat.eq_zero_or_pos c with rfl | hc
        · simp
        · rw [Finset.sum_eq_single c]
          · rw [if_pos (mul_comm _ _), mul_one]
          · intro b _ hb
            rw [if_neg, mul_zero]
            intro e
            exact hb (Nat.eq_of_mul_eq_mul_right (Nat.succ_pos n) (by rw [← e, mul_comm]))
          · intro hn
            exact absurd (Finset.mem_Icc.mpr ⟨hc, Nat.le_mul_of_pos_left _ (Nat.succ_pos n)⟩) hn
      · rw [if_neg h]
        exact Finset.sum_eq_zero fun s _ => by
          rw [if_neg fun e => h ⟨s, by rw [e, mul_comm]⟩, mul_zero]
    simp only [E2n, map_sub]
    rw [ih, ← key]; ring

/-- A lower bound for the exponent of every term of the `n`-sum. -/
theorem eP_ge (m : ℤ) (n : ℕ) : -(m ^ 2) ≤ eP m n := by
  unfold eP
  nlinarith [sq_nonneg (2 * (n : ℤ) + m), sq_nonneg m, Int.natCast_nonneg n]

/-- The coefficients of `y_m` vanish below `-m²`. -/
theorem Hc_neg (k : ℕ) (m j : ℤ) (hj : j < -(m ^ 2)) : Hc k m j = 0 :=
  Finset.sum_eq_zero fun n _ => by
    unfold tH; exact cz_neg _ (by have := eP_ge m n; omega)

/-- `y_m` as a Laurent series over `ℤ`. -/
noncomputable def yL (k : ℕ) (m : ℤ) : LaurentSeries ℤ :=
  HahnSeries.ofSuppBddBelow (Hc k m)
    ⟨-(m ^ 2), fun j hj => not_lt.mp fun h => hj (Hc_neg k m j h)⟩

/-- **Every item of the proposition on the three `5₂` series.** The series `E_1^{(n)}` and
`E_2^{(n)}` are the stated sums, `iqp n` is the inverse of `(q)_n`, the coefficient of `q^j` in `y_m`
is the sum over `n` of the coefficients of the stated terms, all but finitely many of which are zero,
`y_m` is a Laurent series over `ℤ`, and the recursion holds for every integer `m`. -/
theorem series_every_item :
    (∀ s : ℕ, 0 < s → (1 - X ^ s) * ui s = 1) ∧
    (∀ n j : ℕ, coeff j (E1 n) = ∑ s ∈ Finset.Icc 1 j, coeff j (X ^ (s * (n + 1)) * ui s) ∧
      (∀ s, j < s → coeff j (X ^ (s * (n + 1)) * ui s) = 0) ∧
      coeff j (E2n n) = ∑ s ∈ Finset.Icc 1 j, (s : ℤ) * coeff j (X ^ (s * (n + 1)) * ui s)) ∧
    Eis2 = 1 - 24 * E2n 0 ∧
    (∀ n m, L n m = ((1 + 2 * n + m : ℤ) : PowerSeries ℤ) - 3 * E1 n ∧ P 0 n m = 1 ∧
      P 1 n m = L n m ∧ P 2 n m = 6 * L n m ^ 2 - 18 * E2n n - Eis2) ∧
    (∀ n, (∏ i ∈ range n, (1 - X ^ (i + 1))) * iqp n = 1) ∧
    (∀ (k : ℕ) (m j : ℤ) (N : ℕ), cutH m j ≤ N →
      (yL k m).coeff j = ∑ n ∈ range N,
        cz (iqp n ^ 3 * P k n m) (j - ((n : ℤ) * (n + 1) + n * m)) ∧
      ∀ n, N ≤ n → cz (iqp n ^ 3 * P k n m) (j - ((n : ℤ) * (n + 1) + n * m)) = 0) ∧
    ∀ k ≤ 2, ∀ m : ℤ,
      yL k m - 3 * yL k (m + 1) + (3 - HahnSeries.single (2 + m) 1) * yL k (m + 2) -
        yL k (m + 3) = 0 := by
  refine ⟨fun s hs => ui_mul hs, fun n j => ⟨coeff_E1 n j, fun s hs => ?_, coeff_E2n n j⟩, rfl,
    fun n m => ⟨rfl, rfl, rfl, rfl⟩, fun n => ?_,
    fun k m j N hN => ⟨Hc_sum k m j N hN, fun n hn => tH_far k m j n (hN.trans hn)⟩,
    fun k hk m => ?_⟩
  · rw [coeff_X_pow_mul', if_neg]
    have : s ≤ s * (n + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos n)
    omega
  · have e : ∏ i ∈ range n, (1 - X ^ (i + 1)) = qp n := by
      induction n with
      | zero => rfl
      | succ n ih => rw [Finset.prod_range_succ, ih]; rfl
    rw [e, qp_mul_iqp]
  · ext j
    have h := H_rec k hk m j
    have e3 : ∀ y : LaurentSeries ℤ, (3 * y).coeff j = 3 * y.coeff j := fun y => by
      rw [show (3 : LaurentSeries ℤ) * y = y + y + y by ring, HahnSeries.coeff_add,
        HahnSeries.coeff_add]
      ring
    have es : (HahnSeries.single (2 + m) (1 : ℤ) * yL k (m + 2)).coeff j =
        Hc k (m + 2) (j - 2 - m) := by
      have := HahnSeries.coeff_single_mul_add (r := (1 : ℤ)) (x := yL k (m + 2))
        (a := j - 2 - m) (b := 2 + m)
      rw [show j - 2 - m + (2 + m) = j by ring, one_mul] at this
      exact this
    rw [sub_mul]
    simp only [HahnSeries.coeff_sub, HahnSeries.coeff_add, e3, es, HahnSeries.coeff_zero]
    change Hc k m j - 3 * Hc k (m + 1) j + (3 * Hc k (m + 2) j - Hc k (m + 2) (j - 2 - m)) -
      Hc k (m + 3) j = 0
    linear_combination h

end EveryItem


end QOU.QBeta.FiveTwoWSeries
