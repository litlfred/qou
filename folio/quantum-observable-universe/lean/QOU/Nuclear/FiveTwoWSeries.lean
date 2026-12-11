import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic
import QOU.Nuclear.TetIndexTriality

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

end QOU.QBeta.FiveTwoWSeries
