import BraidKnotOctonion.QPlancherelHookRows
import BraidKnotOctonion.QPlancherelWordLaw

/-!
# Mean number of rows, mean size of the letters, and the hook sum

For words of length `n` with geometric letter weights, `0 < q < 1`:

* the mean of the sum of the letters is at most `n q / (1 - q)` (`sum_words_sum_le`);
* the mean number of rows of the insertion shape is at most `M + n q^M / (1 - q)` for every `M`
  (`sum_words_rows_le`);
* `∑_□ e(h(□)) ≥ n q / (1 - q) - ℓ(μ) q / (1 - q)³` for a diagram with `n` boxes and `ℓ(μ)` rows,
  `e(h) = ∑_{i < h} i qⁱ / {h}_q` (`le_sum_hook_mean`).
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted QOU.SchurWeyl

namespace QOU.QPlancherelProcess

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The arithmetic-geometric sum. -/
theorem sq_mul_sum_mul_pow (q : K) (m : ℕ) :
    (1 - q) ^ 2 * ∑ a ∈ range m, (a : K) * q ^ a = q - q ^ m * (m * (1 - q) + q) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

theorem sum_mul_pow_le (h0 : 0 < q) (h1 : q < 1) (m : ℕ) :
    ∑ a ∈ range m, (a : K) * q ^ a ≤ q / (1 - q) ^ 2 := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  rw [le_div_iff₀ (pow_pos hp 2), mul_comm, sq_mul_sum_mul_pow]
  exact sub_le_self _ (mul_nonneg (pow_nonneg h0.le _)
    (add_nonneg (mul_nonneg (Nat.cast_nonneg _) hp.le) h0.le))

/-- The mean of a letter. -/
theorem sum_letterWeight_mul_le (h0 : 0 < q) (h1 : q < 1) (m : ℕ) :
    ∑ a : Fin m, letterWeight q a * ((a : ℕ) : K) ≤ q / (1 - q) := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  rw [Fin.sum_univ_eq_sum_range (fun a => letterWeight q a * (a : K)) m]
  calc ∑ a ∈ range m, letterWeight q a * (a : K)
      = (1 - q) * ∑ a ∈ range m, (a : K) * q ^ a := by
        rw [mul_sum]; exact sum_congr rfl fun a _ => by rw [letterWeight]; ring
    _ ≤ (1 - q) * (q / (1 - q) ^ 2) := mul_le_mul_of_nonneg_left (sum_mul_pow_le h0 h1 m) hp.le
    _ = q / (1 - q) := by field_simp

/-- The mean excess of a letter over `M`. -/
theorem sum_letterWeight_excess_le (h0 : 0 < q) (h1 : q < 1) (m M : ℕ) :
    ∑ a : Fin m, letterWeight q a * (((a : ℕ) + 1 - M : ℕ) : K) ≤ q ^ M / (1 - q) := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  rw [Fin.sum_univ_eq_sum_range (fun a => letterWeight q a * ((a + 1 - M : ℕ) : K)) m]
  have hs : ∑ b ∈ range m, ((b + 1 : ℕ) : K) * q ^ b ≤ 1 / (1 - q) ^ 2 := by
    have h := sum_mul_pow_le h0 h1 (m + 1)
    rw [sum_range_succ'] at h
    refine le_of_mul_le_mul_left ?_ h0
    refine le_trans (le_of_eq ?_) (h.trans (le_of_eq (by ring)))
    rw [mul_sum]
    simp only [Nat.cast_zero, zero_mul, add_zero]
    exact sum_congr rfl fun b _ => by ring
  calc ∑ a ∈ range m, letterWeight q a * ((a + 1 - M : ℕ) : K)
      ≤ ∑ a ∈ range (M + m), letterWeight q a * ((a + 1 - M : ℕ) : K) :=
        sum_le_sum_of_subset_of_nonneg (range_mono (Nat.le_add_left m M)) fun a _ _ =>
          mul_nonneg (letterWeight_nonneg h0 h1 a) (Nat.cast_nonneg _)
    _ = (1 - q) * q ^ M * ∑ b ∈ range m, ((b + 1 : ℕ) : K) * q ^ b := by
        rw [sum_range_add, sum_eq_zero (s := range M) fun a ha => by
          rw [Nat.sub_eq_zero_of_le (mem_range.mp ha), Nat.cast_zero, mul_zero], zero_add, mul_sum]
        refine sum_congr rfl fun b _ => ?_
        rw [show M + b + 1 - M = b + 1 by omega, letterWeight, pow_add]
        ring
    _ ≤ (1 - q) * q ^ M * (1 / (1 - q) ^ 2) :=
        mul_le_mul_of_nonneg_left hs (mul_nonneg hp.le (pow_nonneg h0.le _))
    _ = q ^ M / (1 - q) := by field_simp

/-- A sum over the letters of a word. -/
theorem sum_map_letters {n m : ℕ} (w : Fin n → Fin m) (g : ℕ → ℕ) :
    ((letters w).map g).sum = ∑ i, g (w i) := by
  simp [letters, List.map_ofFn, List.sum_ofFn]

/-- The mean of the sum of the letters. -/
theorem sum_words_sum_le (h0 : 0 < q) (h1 : q < 1) (n m : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((letters w).sum : K) ≤ n * (q / (1 - q)) := by
  have h := WordMoments.sum_words_add_le (x := fun a : Fin m => letterWeight q a)
    (fun a => letterWeight_nonneg h0 h1 a) (sum_letterWeight_le h0 m)
    (g := fun a => ((a : ℕ) : K)) (fun a => Nat.cast_nonneg _) n
  refine le_trans (le_of_eq (sum_congr rfl fun w _ => ?_)) (h.trans
    (mul_le_mul_of_nonneg_left (sum_letterWeight_mul_le h0 h1 m) (Nat.cast_nonneg _)))
  have hs := sum_map_letters w id
  rw [List.map_id] at hs
  rw [hs, wordWeight]
  push_cast
  rfl

/-- **The mean number of rows** is at most `M + n q^M / (1 - q)`, for every `M`. -/
theorem sum_words_rows_le (h0 : 0 < q) (h1 : q < 1) (n m M : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((wordShape w).1.colLen 0 : K) ≤
      M + n * (q ^ M / (1 - q)) := by
  have h := WordMoments.sum_words_add_le (x := fun a : Fin m => letterWeight q a)
    (fun a => letterWeight_nonneg h0 h1 a) (sum_letterWeight_le h0 m)
    (g := fun a => (((a : ℕ) + 1 - M : ℕ) : K)) (fun a => Nat.cast_nonneg _) n
  have h' := h.trans (mul_le_mul_of_nonneg_left (sum_letterWeight_excess_le h0 h1 m M)
    (Nat.cast_nonneg n))
  have ht : ∑ w : Fin n → Fin m, wordWeight q w * (M : K) ≤ M := by
    rw [← sum_mul, sum_wordWeight]
    refine mul_le_of_le_one_left (Nat.cast_nonneg _) (pow_le_one₀ ?_ ?_)
    · exact sub_nonneg.mpr (pow_le_one₀ h0.le h1.le)
    · exact sub_le_self _ (pow_nonneg h0.le _)
  refine le_trans ?_ (add_le_add ht h')
  rw [← sum_add_distrib]
  refine sum_le_sum fun w _ => ?_
  rw [← wordWeight, ← mul_add]
  refine mul_le_mul_of_nonneg_left ?_ (wordWeight_nonneg h0 h1 w)
  have hc := colLen_le (letters w) M
  rw [sum_map_letters w fun a => a + 1 - M] at hc
  exact_mod_cast hc

/-- `e(h) ≥ q / (1 - q) - h q^h / (1 - q)`. -/
theorem le_hook_mean (h0 : 0 < q) (h1 : q < 1) {h : ℕ} (hh : 0 < h) :
    q / (1 - q) - h * q ^ h / (1 - q) ≤ (∑ i ∈ range h, (i : K) * q ^ i) / qnum q h := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have hn := qnum_pos h0 hh
  have e1 : (1 - q) * qnum q h = 1 - q ^ h := by rw [qnum, mul_neg_geom_sum]
  have e2 := sq_mul_sum_mul_pow q h
  rw [← sub_div, div_le_div_iff₀ hp hn]
  refine le_of_mul_le_mul_left ?_ hp
  have h3 : q ^ h * q ^ h ≤ q ^ h * q := by
    refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg h0.le _)
    simpa using pow_le_pow_of_le_one h0.le h1.le (show 1 ≤ h from hh)
  have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := K) h)
  calc (1 - q) * ((q - h * q ^ h) * qnum q h) = (q - h * q ^ h) * (1 - q ^ h) := by
        rw [← e1]; ring
    _ ≤ q - q ^ h * (h * (1 - q) + q) := by linarith
    _ = (1 - q) * ((∑ i ∈ range h, (i : K) * q ^ i) * (1 - q)) := by rw [← e2]; ring

/-- **The hook sum** against the number of boxes and the number of rows. -/
theorem le_sum_hook_mean (h0 : 0 < q) (h1 : q < 1) (μ : YoungDiagram) :
    μ.cells.card * (q / (1 - q)) - μ.colLen 0 * (q / (1 - q) ^ 3) ≤
      ∑ c ∈ μ.cells, (∑ i ∈ range (hookLength μ c), (i : K) * q ^ i) / qnum q (hookLength μ c) := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have hs := sum_hook_le (μ := μ) (g := fun h => (h : K) * q ^ h / (1 - q)) fun h =>
    div_nonneg (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg h0.le _)) hp.le
  have hb : ∑ h ∈ Icc 1 μ.cells.card, (h : K) * q ^ h / (1 - q) ≤ q / (1 - q) ^ 3 := by
    rw [← sum_div, div_le_iff₀ hp]
    refine le_trans (sum_le_sum_of_subset_of_nonneg (t := range (μ.cells.card + 1)) ?_ ?_)
      ((sum_mul_pow_le h0 h1 _).trans (le_of_eq (by field_simp)))
    · intro h hh; rw [mem_Icc] at hh; rw [mem_range]; omega
    · exact fun h _ _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg h0.le _)
  have hs' := hs.trans (mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg _))
  refine le_trans (sub_le_sub_left hs' _) ?_
  rw [← nsmul_eq_mul, ← sum_const, ← sum_sub_distrib]
  exact sum_le_sum fun c hc => le_hook_mean h0 h1 (hookLength_pos hc)

end QOU.QPlancherelProcess
