import BraidKnotOctonion.QPlancherelHookRows
import BraidKnotOctonion.QPlancherelMeanWeight
import BraidKnotOctonion.QPlancherelWordLaw

/-!
# Mean number of rows, mean size of the letters, and the hook sum

Let `0 < q < 1` in an ordered commutative ring and let `r (1 - q) = 1`. For words of length `n` with
geometric letter weights:

* the mean of the sum of the letters is at most `n q r` (`sum_words_sum_le`);
* the mean number of rows of the insertion shape is at most `M + n q^M r` for every `M`
  (`sum_words_rows_le`);
* `∑_□ e(h(□)) ≥ n q r - ℓ(μ) q r³` for a diagram with `n` boxes and `ℓ(μ)` rows, where
  `e(h) {h}_q = ∑_{i < h} i qⁱ` (`le_sum_hook_mean`).

The defect of a word is the sum of its letters minus `b(λ)`, `λ` its insertion shape. For words of
independent letters its mean `n q r - ∑_λ M_{n,q}(λ) b(λ)` is at most `q r³` times the mean number
of rows (`defectMean_le`).
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted QOU.SchurWeyl
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

/-- The arithmetic-geometric sum. -/
theorem sq_mul_sum_mul_pow {R : Type*} [CommRing R] (q : R) (m : ℕ) :
    (1 - q) ^ 2 * ∑ a ∈ range m, (a : R) * q ^ a = q - q ^ m * (m * (1 - q) + q) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q r : A}

theorem inv_one_sub_pos (h1 : q < 1) (hr : r * (1 - q) = 1) : 0 < r :=
  pos_of_mul_pos_left (by rw [hr]; exact one_pos) (sub_nonneg.mpr h1.le)

theorem sum_mul_pow_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) (m : ℕ) :
    ∑ a ∈ range m, (a : A) * q ^ a ≤ q * r ^ 2 := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  calc ∑ a ∈ range m, (a : A) * q ^ a
      = r ^ 2 * ((1 - q) ^ 2 * ∑ a ∈ range m, (a : A) * q ^ a) := by
        rw [← mul_assoc, ← mul_pow, hr, one_pow, one_mul]
    _ ≤ r ^ 2 * q := by
        rw [sq_mul_sum_mul_pow]
        refine mul_le_mul_of_nonneg_left (sub_le_self _ (mul_nonneg (pow_nonneg h0.le _) ?_))
          (sq_nonneg r)
        exact add_nonneg (mul_nonneg (Nat.cast_nonneg _) hp.le) h0.le
    _ = q * r ^ 2 := mul_comm _ _

/-- The mean of a letter. -/
theorem sum_letterWeight_mul_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) (m : ℕ) :
    ∑ a : Fin m, letterWeight q a * ((a : ℕ) : A) ≤ q * r := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  rw [Fin.sum_univ_eq_sum_range (fun a => letterWeight q a * (a : A)) m]
  calc ∑ a ∈ range m, letterWeight q a * (a : A)
      = (1 - q) * ∑ a ∈ range m, (a : A) * q ^ a := by
        rw [mul_sum]; exact sum_congr rfl fun a _ => by rw [letterWeight]; ring
    _ ≤ (1 - q) * (q * r ^ 2) := mul_le_mul_of_nonneg_left (sum_mul_pow_le h0 h1 hr m) hp.le
    _ = q * r := by linear_combination q * r * hr

/-- The mean excess of a letter over `M`. -/
theorem sum_letterWeight_excess_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) (m M : ℕ) :
    ∑ a : Fin m, letterWeight q a * (((a : ℕ) + 1 - M : ℕ) : A) ≤ q ^ M * r := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  rw [Fin.sum_univ_eq_sum_range (fun a => letterWeight q a * ((a + 1 - M : ℕ) : A)) m]
  have hs : ∑ b ∈ range m, ((b + 1 : ℕ) : A) * q ^ b ≤ r ^ 2 := by
    have h := sum_mul_pow_le h0 h1 hr (m + 1)
    rw [sum_range_succ'] at h
    refine le_of_mul_le_mul_left ?_ h0
    refine le_trans (le_of_eq ?_) h
    rw [mul_sum]
    simp only [Nat.cast_zero, zero_mul, add_zero]
    exact sum_congr rfl fun b _ => by ring
  calc ∑ a ∈ range m, letterWeight q a * ((a + 1 - M : ℕ) : A)
      ≤ ∑ a ∈ range (M + m), letterWeight q a * ((a + 1 - M : ℕ) : A) :=
        sum_le_sum_of_subset_of_nonneg (range_mono (Nat.le_add_left m M)) fun a _ _ =>
          mul_nonneg (letterWeight_nonneg h0 h1 a) (Nat.cast_nonneg _)
    _ = (1 - q) * q ^ M * ∑ b ∈ range m, ((b + 1 : ℕ) : A) * q ^ b := by
        rw [sum_range_add, sum_eq_zero (s := range M) fun a ha => by
          rw [Nat.sub_eq_zero_of_le (mem_range.mp ha), Nat.cast_zero, mul_zero], zero_add, mul_sum]
        refine sum_congr rfl fun b _ => ?_
        rw [show M + b + 1 - M = b + 1 by omega, letterWeight, pow_add]
        ring
    _ ≤ (1 - q) * q ^ M * r ^ 2 :=
        mul_le_mul_of_nonneg_left hs (mul_nonneg hp.le (pow_nonneg h0.le _))
    _ = q ^ M * r := by linear_combination q ^ M * r * hr

/-- A sum over the letters of a word. -/
theorem sum_map_letters {n m : ℕ} (w : Fin n → Fin m) (g : ℕ → ℕ) :
    ((letters w).map g).sum = ∑ i, g (w i) := by
  simp [letters, List.map_ofFn, List.sum_ofFn]

/-- The mean of the sum of the letters. -/
theorem sum_words_sum_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) (n m : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((letters w).sum : A) ≤ n * (q * r) := by
  have h := WordMoments.sum_words_add_le (x := fun a : Fin m => letterWeight q a)
    (fun a => letterWeight_nonneg h0 h1 a) (sum_letterWeight_le h0 m)
    (g := fun a => ((a : ℕ) : A)) (fun a => Nat.cast_nonneg _) n
  refine le_trans (le_of_eq (sum_congr rfl fun w _ => ?_)) (h.trans
    (mul_le_mul_of_nonneg_left (sum_letterWeight_mul_le h0 h1 hr m) (Nat.cast_nonneg _)))
  have hs := sum_map_letters w id
  rw [List.map_id] at hs
  rw [hs, wordWeight]
  push_cast
  rfl

/-- **The mean number of rows** is at most `M + n q^M r`, for every `M`. -/
theorem sum_words_rows_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1)
    (n m M : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * ((wordShape w).1.colLen 0 : A) ≤
      M + n * (q ^ M * r) := by
  have h := WordMoments.sum_words_add_le (x := fun a : Fin m => letterWeight q a)
    (fun a => letterWeight_nonneg h0 h1 a) (sum_letterWeight_le h0 m)
    (g := fun a => (((a : ℕ) + 1 - M : ℕ) : A)) (fun a => Nat.cast_nonneg _) n
  have h' := h.trans (mul_le_mul_of_nonneg_left (sum_letterWeight_excess_le h0 h1 hr m M)
    (Nat.cast_nonneg n))
  have ht : ∑ w : Fin n → Fin m, wordWeight q w * (M : A) ≤ M := by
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

/-- `e(h) ≥ q r - h q^h r`. -/
theorem le_hook_mean (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) {h : ℕ} (hh : 0 < h) {e : A}
    (he : e * qnum q h = ∑ i ∈ range h, (i : A) * q ^ i) : q * r - h * q ^ h * r ≤ e := by
  have hp : 0 < 1 - q := sub_pos.mpr h1
  have e1 : (1 - q) * qnum q h = 1 - q ^ h := by rw [qnum, mul_neg_geom_sum]
  have e2 := sq_mul_sum_mul_pow q h
  rw [← he] at e2
  refine le_of_mul_le_mul_right ?_ (mul_pos (pow_pos hp 2) (qnum_pos h0 hh))
  have h3 : q ^ h * q ^ h ≤ q ^ h * q := by
    refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg h0.le _)
    simpa using pow_le_pow_of_le_one h0.le h1.le (show 1 ≤ h from hh)
  have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := A) h)
  calc (q * r - h * q ^ h * r) * ((1 - q) ^ 2 * qnum q h)
      = (q - h * q ^ h) * (1 - q ^ h) := by
        rw [← e1]; linear_combination (q - h * q ^ h) * (1 - q) * qnum q h * hr
    _ ≤ q - q ^ h * (h * (1 - q) + q) := by linarith
    _ = e * ((1 - q) ^ 2 * qnum q h) := by rw [← e2]; ring

/-- **The hook sum** against the number of boxes and the number of rows. -/
theorem le_sum_hook_mean (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) {e : ℕ → A}
    (he : ∀ h, 0 < h → e h * qnum q h = ∑ i ∈ range h, (i : A) * q ^ i) (μ : YoungDiagram) :
    μ.cells.card * (q * r) - μ.colLen 0 * (q * r ^ 3) ≤
      ∑ c ∈ μ.cells, e (hookLength μ c) := by
  have hr0 := inv_one_sub_pos h1 hr
  have hs := sum_hook_le (μ := μ) (g := fun h => (h : A) * q ^ h * r) fun h =>
    mul_nonneg (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg h0.le _)) hr0.le
  have hb : ∑ h ∈ Icc 1 μ.cells.card, (h : A) * q ^ h * r ≤ q * r ^ 3 := by
    rw [← sum_mul, pow_succ, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right (le_trans
      (sum_le_sum_of_subset_of_nonneg (t := range (μ.cells.card + 1)) ?_ ?_)
      (sum_mul_pow_le h0 h1 hr _)) hr0.le
    · intro h hh; rw [mem_Icc] at hh; rw [mem_range]; omega
    · exact fun h _ _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg h0.le _)
  have hs' := hs.trans (mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg _))
  refine le_trans (sub_le_sub_left hs' _) ?_
  rw [← nsmul_eq_mul, ← sum_const, ← sum_sub_distrib]
  exact sum_le_sum fun c hc => le_hook_mean h0 h1 hr (hookLength_pos hc) (he _ (hookLength_pos hc))

/-- The mean defect of a word of `n` geometric letters, with `r = 1 / (1 - q)`. -/
noncomputable def defectMean {R : Type*} [CommRing R] (q r : R) (n : ℕ) : R :=
  n * (q * r) - ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : R)

/-- **The mean defect** is at most `q r³` times the mean number of rows. -/
theorem defectMean_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1)
    (hq : ∀ k, 0 < k → IsUnit (qnum q k)) (n : ℕ) :
    defectMean q r n ≤
      q * r ^ 3 * ∑ μ : Level n, qPlancherel q μ.1 * (μ.1.colLen 0 : A) := by
  let e : ℕ → A := fun h => (∑ i ∈ range h, (i : A) * q ^ i) * Ring.inverse (qnum q h)
  have he : ∀ h, 0 < h → e h * qnum q h = ∑ i ∈ range h, (i : A) * q ^ i := fun h hh => by
    rw [mul_assoc, Ring.inverse_mul_cancel _ (hq h hh), mul_one]
  have h2 : ∑ μ : Level n, qPlancherel q μ.1 * (n * (q * r) - μ.1.colLen 0 * (q * r ^ 3)) ≤
      ∑ μ : Level n, qPlancherel q μ.1 * (nPart μ.1 : A) := by
    rw [sum_qPlancherel_mul_nPart hq he]
    refine sum_le_sum fun μ _ => mul_le_mul_of_nonneg_left ?_
      (QPlancherelLowerRows.qPlancherel_nonneg h0 hq μ.1)
    have := le_sum_hook_mean h0 h1 hr he μ.1
    rwa [μ.2] at this
  have h3 : ∑ μ : Level n, qPlancherel q μ.1 * (n * (q * r) - μ.1.colLen 0 * (q * r ^ 3)) =
      n * (q * r) - q * r ^ 3 * ∑ μ : Level n, qPlancherel q μ.1 * (μ.1.colLen 0 : A) := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, (feray_meliot_proposition_2_1 hq n).2.2,
      one_mul, mul_sum]
    exact congrArg _ (sum_congr rfl fun μ _ => by ring)
  rw [defectMean]
  linarith

/-- The defect of a word: the sum of its letters minus `b(λ)`. -/
noncomputable def defect (R : Type*) [CommRing R] {n m : ℕ} (w : Fin n → Fin m) : R :=
  ((letters w).sum : R) - nPart (wordShape w).1

theorem defect_nonneg {n m : ℕ} (w : Fin n → Fin m) : 0 ≤ defect A w :=
  sub_nonneg.mpr (Nat.cast_le.mpr (nPart_le_sum _))

theorem sum_words_defect_le (h0 : 0 < q) (h1 : q < 1) (hr : r * (1 - q) = 1) (n m : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * defect A w ≤
      n * (q * r) - ∑ w : Fin n → Fin m, wordWeight q w * (nPart (wordShape w).1 : A) := by
  simp only [defect, mul_sub, sum_sub_distrib]
  exact sub_le_sub_right (sum_words_sum_le h0 h1 hr n m) _

end QOU.QPlancherelProcess
