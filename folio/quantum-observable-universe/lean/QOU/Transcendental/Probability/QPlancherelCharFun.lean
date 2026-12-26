import QOU.Transcendental.MathlibExt.TrigSumPower
import QOU.Transcendental.Probability.QPlancherelDefectLimit
import QOU.Transcendental.Probability.QPlancherelRowMean

/-!
# Characteristic functions of the rescaled rows

Let `0 < q < 1`, let `λ` have law `M_{n,q}`, and write `pᵢ = (1 - q) qⁱ`. For real `t₀, …, t_{k-1}`
put `X = ∑ᵢ tᵢ (λᵢ - n pᵢ)`. Then `E e^{i X / √n} → e^{-V/2}`, `V = ∑ pᵢ tᵢ² - (∑ pᵢ tᵢ)²`.

Archimedean step: T3 tendsto_mean_exp_rowDev

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

/-- `∑_{i < k} tᵢ (λᵢ - n (1 - q) qⁱ)`. -/
noncomputable def rowDev (q : ℝ) (k : ℕ) (t : ℕ → ℝ) {n : ℕ} (μ : Level n) : ℝ :=
  ∑ i ∈ range k, t i * ((μ.1.rowLen i : ℝ) - n * letterWeight q i)

/-- `∑_{i < k} pᵢ tᵢ² - (∑_{i < k} pᵢ tᵢ)²`, `pᵢ = (1 - q) qⁱ`. -/
def rowVar (q : ℝ) (k : ℕ) (t : ℕ → ℝ) : ℝ :=
  ∑ i ∈ range k, letterWeight q i * t i ^ 2 - (∑ i ∈ range k, letterWeight q i * t i) ^ 2

/-- The centred weight of a letter: `t_a - ∑ pᵢ tᵢ`, with `t_a = 0` for `a ≥ k`. -/
def centred (q : ℝ) (k : ℕ) (t : ℕ → ℝ) (a : ℕ) : ℝ :=
  (if a < k then t a else 0) - ∑ i ∈ range k, letterWeight q i * t i

/-- The weights of the letters below `k`, and of all others together. -/
def merged (q : ℝ) (k : ℕ) (a : ℕ) : ℝ := if a < k then letterWeight q a else q ^ k

theorem sum_range_letterWeight (q : ℝ) (k : ℕ) :
    ∑ a ∈ range k, letterWeight q a = 1 - q ^ k := by
  rw [← sum_letterWeight, Fin.sum_univ_eq_sum_range]

theorem sum_merged_mul (q : ℝ) (k : ℕ) (F : ℕ → ℝ) :
    ∑ a ∈ range (k + 1), merged q k a * F a =
      ∑ a ∈ range k, letterWeight q a * F a + q ^ k * F k := by
  rw [sum_range_succ, merged, if_neg (lt_irrefl k)]
  exact congrArg (· + _) (sum_congr rfl fun a ha => by rw [merged, if_pos (mem_range.mp ha)])

theorem sum_merged (q : ℝ) (k : ℕ) : ∑ a ∈ range (k + 1), merged q k a = 1 := by
  have h := sum_merged_mul q k fun _ => 1
  simp only [mul_one] at h
  rw [h, sum_range_letterWeight, sub_add_cancel]

theorem sum_merged_centred (q : ℝ) (k : ℕ) (t : ℕ → ℝ) :
    ∑ a ∈ range (k + 1), merged q k a * centred q k t a = 0 := by
  have h : ∑ a ∈ range k, letterWeight q a * centred q k t a = ∑ a ∈ range k,
      (letterWeight q a * t a - letterWeight q a * ∑ i ∈ range k, letterWeight q i * t i) :=
    sum_congr rfl fun a ha => by rw [centred, if_pos (mem_range.mp ha), mul_sub]
  rw [sum_merged_mul, h, sum_sub_distrib, ← sum_mul, sum_range_letterWeight, centred,
    if_neg (lt_irrefl k)]
  ring

theorem sum_merged_centred_sq (q : ℝ) (k : ℕ) (t : ℕ → ℝ) :
    ∑ a ∈ range (k + 1), merged q k a * centred q k t a ^ 2 = rowVar q k t := by
  rw [sum_merged_mul, rowVar, centred, if_neg (lt_irrefl k)]
  have h : ∑ a ∈ range k, letterWeight q a * centred q k t a ^ 2 = ∑ a ∈ range k,
      (letterWeight q a * t a ^ 2 -
        letterWeight q a * t a * (2 * ∑ i ∈ range k, letterWeight q i * t i) +
        letterWeight q a * (∑ i ∈ range k, letterWeight q i * t i) ^ 2) :=
    sum_congr rfl fun a ha => by rw [centred, if_pos (mem_range.mp ha)]; ring
  rw [h, sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, sum_range_letterWeight]
  ring

theorem rowVar_nonneg {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) :
    0 ≤ rowVar q k t := by
  rw [← sum_merged_centred_sq]
  refine sum_nonneg fun a _ => mul_nonneg ?_ (sq_nonneg _)
  rw [merged]
  split_ifs
  exacts [letterWeight_nonneg h0 h1 a, pow_nonneg h0.le k]

/-- The sum of the centred weights of the letters of a word. -/
theorem sum_centred (q : ℝ) (k : ℕ) (t : ℕ → ℝ) {n m : ℕ} (w : Fin n → Fin m) :
    ∑ j, centred q k t (w j) =
      ∑ i ∈ range k, t i * (((letters w).count i : ℝ) - n * letterWeight q i) := by
  have h : ∑ j, (if (w j : ℕ) < k then t (w j) else 0) =
      ∑ i ∈ range k, t i * ((letters w).count i : ℝ) := by
    simp only [count_letters, Nat.cast_sum, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun j _ => ?_
    simp only [Nat.cast_ite, Nat.cast_one, Nat.cast_zero, mul_ite, mul_one, mul_zero]
    rw [sum_ite_eq]
    simp only [mem_range]
  simp only [centred]
  rw [sum_sub_distrib, h, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  simp only [mul_sub, sum_sub_distrib]
  rw [mul_sum]
  exact congrArg _ (sum_congr rfl fun i _ => by ring)

theorem abs_rowDev_sub_le (q : ℝ) (k : ℕ) (t : ℕ → ℝ) {n m : ℕ} (w : Fin n → Fin m) :
    |rowDev q k t (wordShape w) - ∑ j, centred q k t (w j)| ≤
      (∑ i ∈ range k, |t i|) * defect w := by
  rw [sum_centred, rowDev, ← sum_sub_distrib, sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => ?_)
  rw [← mul_sub, sub_sub_sub_cancel_right, abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_rowLen_sub_count_le_defect w i) (abs_nonneg _)

theorem norm_exp_sub_exp_le (x y : ℝ) :
    ‖Complex.exp (x * Complex.I) - Complex.exp (y * Complex.I)‖ ≤ |x - y| := by
  have e : Complex.exp (x * Complex.I) - Complex.exp (y * Complex.I) =
      Complex.exp (y * Complex.I) * (Complex.exp ((x - y : ℝ) * Complex.I) - 1) := by
    rw [mul_sub, ← Complex.exp_add, mul_one]
    congr 2
    push_cast
    ring
  rw [e, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]
  generalize x - y = z
  refine abs_le_of_sq_le_sq' ?_ (abs_nonneg z) |>.2
  rw [Complex.sq_norm, Complex.normSq_apply, sq_abs, Complex.sub_re, Complex.sub_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Complex.one_re, Complex.one_im]
  nlinarith [Real.one_sub_sq_div_two_le_cos (x := z), Real.sin_sq_add_cos_sq z]

/-- The word means of a product over the letters, as the alphabet grows. -/
theorem tendsto_words_exp {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) (r : ℝ) :
    Tendsto (fun m => ∑ w : Fin n → Fin m, wordWeight q w •
      Complex.exp (((∑ j, centred q k t (w j)) / r : ℝ) * Complex.I)) atTop
      (𝓝 ((∑ a ∈ range (k + 1), (merged q k a : ℂ) *
        Complex.exp ((centred q k t a / r : ℝ) * Complex.I)) ^ n)) := by
  set F : ℕ → ℂ := fun a => Complex.exp ((centred q k t a / r : ℝ) * Complex.I) with hF
  have hw : ∀ m, ∑ w : Fin n → Fin m, wordWeight q w •
      Complex.exp (((∑ j, centred q k t (w j)) / r : ℝ) * Complex.I) =
        (∑ a ∈ range m, ((letterWeight q a : ℝ) : ℂ) * F a) ^ n := fun m => by
    rw [← Fin.sum_univ_eq_sum_range (fun a => ((letterWeight q a : ℝ) : ℂ) * F a) m,
      Fintype.sum_pow]
    refine sum_congr rfl fun w _ => ?_
    rw [prod_mul_distrib, wordWeight, Complex.real_smul, Complex.ofReal_prod, hF,
      ← Complex.exp_sum, sum_div, Complex.ofReal_sum, sum_mul]
  simp only [hw]
  refine Tendsto.pow ?_ n
  have hq : Tendsto (fun m : ℕ => ((q ^ m : ℝ) : ℂ)) atTop (𝓝 ((0 : ℝ) : ℂ)) :=
    (Complex.continuous_ofReal.tendsto 0).comp (tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1)
  have hs : ∑ a ∈ range (k + 1), (merged q k a : ℂ) * F a =
      ∑ a ∈ range k, ((letterWeight q a : ℝ) : ℂ) * F a + (((q ^ k : ℝ) : ℂ) - (0 : ℝ)) * F k := by
    rw [sum_range_succ, merged, if_neg (lt_irrefl k), Complex.ofReal_zero, sub_zero]
    exact congrArg (· + _) (sum_congr rfl fun a ha => by rw [merged, if_pos (mem_range.mp ha)])
  rw [hs]
  refine (((hq.const_sub ((q ^ k : ℝ) : ℂ)).mul_const (F k)).const_add _).congr' ?_
  filter_upwards [eventually_ge_atTop k] with m hm
  have hc : ∑ a ∈ Ico k m, ((letterWeight q a : ℝ) : ℂ) * F a =
      ∑ a ∈ Ico k m, ((letterWeight q a : ℝ) : ℂ) * F k := sum_congr rfl fun a ha => by
    simp only [hF, centred, if_neg (not_lt.mpr (mem_Ico.mp ha).1), if_neg (lt_irrefl k)]
  have hi : ∑ a ∈ Ico k m, letterWeight q a = q ^ k - q ^ m := by
    rw [sum_Ico_eq_sub _ hm, sum_range_letterWeight, sum_range_letterWeight]
    ring
  rw [← sum_range_add_sum_Ico _ hm, hc, ← sum_mul, ← Complex.ofReal_sum, hi, Complex.ofReal_sub]

/-- **The characteristic functions converge.** -/
-- Ref: [feray-meliot2012] Theorem 2
theorem tendsto_mean_exp_rowDev {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) :
    Tendsto (fun n : ℕ => ∑ μ : Level n, qPlancherel q μ.1 •
      Complex.exp ((rowDev q k t μ / √n : ℝ) * Complex.I)) atTop
      (𝓝 (Complex.exp (-(rowVar q k t / 2 : ℝ)))) := by
  have hT : 0 ≤ ∑ i ∈ range k, |t i| := sum_nonneg fun i _ => abs_nonneg _
  have hmain := Complex.tendsto_trigSum_pow (range (k + 1)) (merged q k) (centred q k t)
    (sum_merged q k) (sum_merged_centred q k t)
  rw [sum_merged_centred_sq] at hmain
  have hdiff := ((tendsto_defectMean_div_sqrt h0 h1).const_mul (∑ i ∈ range k, |t i|))
  rw [mul_zero] at hdiff
  have hz : Tendsto (fun n : ℕ => (∑ μ : Level n, qPlancherel q μ.1 •
      Complex.exp ((rowDev q k t μ / √n : ℝ) * Complex.I)) - (∑ a ∈ range (k + 1),
        (merged q k a : ℂ) * Complex.exp ((centred q k t a / √n : ℝ) * Complex.I)) ^ n)
      atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n => ?_) hdiff
    refine (norm_sum_qPlancherel_sub_le h0 h1 _ (fun m w => Complex.exp
      (((∑ j, centred q k t (w j)) / √n : ℝ) * Complex.I))
      (div_nonneg hT (Real.sqrt_nonneg n)) (fun m w => ?_)
      (tendsto_words_exp h0 h1 k t n √n)).trans (le_of_eq (by ring))
    refine (norm_exp_sub_exp_le _ _).trans ?_
    rw [← sub_div, abs_div, abs_of_nonneg (Real.sqrt_nonneg _), div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right (abs_rowDev_sub_le q k t w) (Real.sqrt_nonneg _)
  simpa only [sub_add_cancel, zero_add] using hz.add hmain

end QOU.QPlancherelProcess
