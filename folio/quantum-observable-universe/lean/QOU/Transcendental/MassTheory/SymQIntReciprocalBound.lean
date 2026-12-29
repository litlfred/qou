import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The reciprocal symmetric `q`-integer is `1/n + O(n · log² q)`, uniformly in `n`

Content sibling of `prop:q-rogers-pentagon-archimedean` (its uniform
coefficient bound). For real `q > 0` the symmetric `q`-integer is

    [n]_q = q^{1-n} + q^{3-n} + ⋯ + q^{n-1} = (q^n - q^{-n}) / (q - q^{-1}),   [n]_1 = n,

written here as `(Σ_{k<n} (q²)^k) / q^{n-1}` (`symQInt`). With `h = log q`,
`[n]_q · sinh h = sinh (n h)`, and for every `n ≥ 1`

    0 < 1/[n]_q ≤ 1/n,      1/n - 1/[n]_q ≤ n · h²        (`inv_symQInt_bound`).

The constant is `1` and the bound holds for every `q > 0`, not only near `1`.
Why: put `t = |h|` and `P = sinh (n t)`. Superadditivity of `sinh` on `[0, ∞)`
gives `P ≥ n sinh t ≥ n t`, so `1/[n]_q = sinh t / P ≤ 1/n`, and the claim is
`P - n sinh t ≤ n² t² P`. If `n t ≥ 1` this is `P ≤ n² t² P`. If `n t < 1`, then
`P - n sinh t ≤ sinh (n t) - n t ≤ (n t)³ ≤ n² t² P`, the middle step being the
cubic Taylor bound for `exp` on `[-1, 1]`.

Archimedean step: T2 `inv_symQInt_bound` (the uniform second-order bound on the
reciprocal symmetric `q`-integers at a real point `q = exp h`).

Ref: [leitner2026] prop:q-rogers-pentagon-archimedean
-/

namespace QOU.Transcendental.MassTheory.SymQIntReciprocalBound

open Finset

/-- The symmetric `q`-integer `[n]_q = q^{1-n} + q^{3-n} + ⋯ + q^{n-1}`, written as
`(Σ_{k<n} (q²)^k) / q^{n-1}`; it equals `(q^n - q^{-n})/(q - q^{-1})` for `q ≠ ±1`
and `n` at `q = 1`. -/
noncomputable def symQInt (q : ℝ) (n : ℕ) : ℝ :=
  (∑ k ∈ range n, (q ^ 2) ^ k) / q ^ (n - 1)

/-- **Uniform reciprocal bound.** For real `q > 0` and `n ≥ 1`,
`0 < 1/[n]_q ≤ 1/n` and `1/n - 1/[n]_q ≤ n · (log q)²`. Hence
`|1/[n]_q - 1/n| ≤ n · (log q)²` with constant `1`, uniformly in `n` and `q`. -/
theorem inv_symQInt_bound {q : ℝ} (hq : 0 < q) {n : ℕ} (hn : 1 ≤ n) :
    0 < (symQInt q n)⁻¹ ∧ (symQInt q n)⁻¹ ≤ (n : ℝ)⁻¹ ∧
      (n : ℝ)⁻¹ - (symQInt q n)⁻¹ ≤ n * Real.log q ^ 2 := by
  set h := Real.log q with hh
  have hqe : Real.exp h = q := Real.exp_log hq
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  -- Step 1: `[n]_q · sinh h = sinh (n h)`.
  have hkey : symQInt q n * Real.sinh h = Real.sinh (n * h) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    set qi := q⁻¹ with hqi_def
    have hqi : q * qi = 1 := mul_inv_cancel₀ (ne_of_gt hq)
    have hP : (q * qi) ^ (m + 1) = 1 := by rw [hqi, one_pow]
    have hgeom := geom_sum_mul (q ^ 2) (m + 1)
    have hsh : Real.sinh h = (q - qi) / 2 := by
      rw [Real.sinh_eq, Real.exp_neg, hqe]
    have hshn : Real.sinh (((m + 1 : ℕ) : ℝ) * h) = (q ^ (m + 1) - qi ^ (m + 1)) / 2 := by
      rw [Real.sinh_eq, Real.exp_neg, Real.exp_nat_mul, hqe, hqi_def, inv_pow]
    rw [hsh, hshn, symQInt, Nat.add_sub_cancel, div_eq_mul_inv, ← inv_pow, ← hqi_def]
    set S := ∑ k ∈ range (m + 1), (q ^ 2) ^ k
    linear_combination (qi ^ (m + 1) / 2) * hgeom + (q ^ (m + 1) / 2) * hP
      + (- S * qi ^ m * q / 2) * hqi
  -- Step 2: the case `q = 1`.
  rcases eq_or_ne h 0 with h0 | h0
  · have hq1 : q = 1 := by rw [← hqe, h0, Real.exp_zero]
    have hs : symQInt q n = n := by
      rw [symQInt, hq1]; simp
    rw [hs, h0]
    refine ⟨inv_pos.mpr hnpos, le_rfl, by simp⟩
  -- Step 3: reduce to `t = |h| > 0`.
  set t := |h| with ht_def
  have ht : 0 < t := abs_pos.mpr h0
  have hkey' : symQInt q n * Real.sinh t = Real.sinh (n * t) := by
    rcases le_or_gt 0 h with hpos | hneg
    · rw [ht_def, abs_of_nonneg hpos]; exact hkey
    · rw [ht_def, abs_of_neg hneg]
      simp only [Real.sinh_neg, mul_neg, hkey]
  have hsht : 0 < Real.sinh t := Real.sinh_pos_iff.mpr ht
  have hsup : ∀ m : ℕ, (m : ℝ) * Real.sinh t ≤ Real.sinh (m * t) := by
    intro m
    induction m with
    | zero => simp
    | succ k ih =>
      have hk0 : 0 ≤ Real.sinh ((k : ℝ) * t) :=
        Real.sinh_nonneg_iff.mpr (mul_nonneg (Nat.cast_nonneg k) ht.le)
      have hc1 := Real.one_le_cosh t
      have hc2 := Real.one_le_cosh ((k : ℝ) * t)
      rw [show ((k + 1 : ℕ) : ℝ) * t = k * t + t by push_cast; ring, Real.sinh_add]
      push_cast
      nlinarith [mul_le_mul_of_nonneg_left hc1 hk0, mul_le_mul_of_nonneg_right hc2 hsht.le]
  have hcubic : ∀ x : ℝ, 0 ≤ x → x ≤ 1 → Real.sinh x - x ≤ x ^ 3 := by
    intro x hx0 hx1
    have hb1 := Real.exp_bound (x := x) (by rw [abs_of_nonneg hx0]; exact hx1) (n := 3) (by norm_num)
    have hb2 := Real.exp_bound (x := -x) (by rw [abs_neg, abs_of_nonneg hx0]; exact hx1) (n := 3)
      (by norm_num)
    simp only [sum_range_succ, sum_range_zero, Nat.factorial, abs_neg, abs_of_nonneg hx0] at hb1 hb2
    rw [Real.sinh_eq]
    norm_num at hb1 hb2
    have h1 := (abs_le.mp hb1).2
    have h2 := (abs_le.mp hb2).1
    nlinarith [pow_nonneg hx0 3]
  set P := Real.sinh (n * t) with hP_def
  have hntpos : 0 < (n : ℝ) * t := mul_pos hnpos ht
  have hPge : n * Real.sinh t ≤ P := hsup n
  have hPpos : 0 < P := lt_of_lt_of_le (mul_pos hnpos hsht) hPge
  have hsym : symQInt q n = P / Real.sinh t := by
    rw [eq_div_iff (ne_of_gt hsht)]; exact hkey'
  have hinv : (symQInt q n)⁻¹ = Real.sinh t / P := by rw [hsym, inv_div]
  -- the single inequality `P - n sinh t ≤ n² t² P`
  have hmain : P - n * Real.sinh t ≤ (n * t) ^ 2 * P := by
    rcases le_or_gt 1 ((n : ℝ) * t) with hbig | hsmall
    · have : 1 ≤ ((n : ℝ) * t) ^ 2 := by nlinarith
      nlinarith [mul_nonneg hnpos.le hsht.le]
    · have hst : t ≤ Real.sinh t := Real.self_le_sinh_iff.mpr ht.le
      have hc := hcubic ((n : ℝ) * t) hntpos.le hsmall.le
      have hPnt : (n : ℝ) * t ≤ P := Real.self_le_sinh_iff.mpr hntpos.le
      nlinarith [mul_le_mul_of_nonneg_left hPnt (sq_nonneg ((n : ℝ) * t)),
        mul_le_mul_of_nonneg_left hst hnpos.le]
  refine ⟨?_, ?_, ?_⟩
  · rw [hinv]; exact div_pos hsht hPpos
  · rw [hinv, div_le_iff₀ hPpos, ← div_eq_inv_mul, le_div_iff₀ hnpos]
    linarith
  · rw [hinv, ← sq_abs h, ← ht_def]
    have e1 : (n : ℝ)⁻¹ * n = 1 := inv_mul_cancel₀ (ne_of_gt hnpos)
    have e2 : P⁻¹ * P = 1 := inv_mul_cancel₀ (ne_of_gt hPpos)
    rw [show (n : ℝ)⁻¹ - Real.sinh t / P = (P - n * Real.sinh t) / (n * P) by
      rw [eq_div_iff (ne_of_gt (mul_pos hnpos hPpos)), div_eq_mul_inv]
      linear_combination P * e1 - Real.sinh t * n * e2]
    rw [div_le_iff₀ (mul_pos hnpos hPpos)]
    nlinarith

end QOU.Transcendental.MassTheory.SymQIntReciprocalBound
