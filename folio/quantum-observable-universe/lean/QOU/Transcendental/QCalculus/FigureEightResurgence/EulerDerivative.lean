import QOU.Transcendental.QCalculus.FigureEightResurgence.SummableEul

/-!
# The Euler derivative of `(xq; q)_∞` at `x = q^k`

One step of the chain in `FigureEightResurgence.lean`.

Let `W_k` and `D_k` be the two series. Comparing coefficients gives `W_k = (1 − q^{k+1}) W_{k+1}` and
`D_k = (1 − q^{k+1}) D_{k+1} − q^{k+1} W_{k+1}`. So `(D_k − (S_k − S_∞) W_k)·(q;q)_k` does not depend on
`k`, and it tends to `0`.

Archimedean step: T3 euler_derivative
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∑ m eul(m) q^{km} = (S_k − S_∞) ∑ eul(m) q^{km}`, `S_k` the partial Lambert sum. -/
theorem euler_derivative {q : ℂ} (hq : ‖q‖ < 1) (k : ℕ) :
    ∑' m : ℕ, (m : ℂ) * (eul q m * (q ^ k) ^ m) =
      (∑ j ∈ Finset.range k, lamb q j - ∑' j, lamb q j) * ∑' m : ℕ, eul q m * (q ^ k) ^ m := by
  have s1 := summable_eul hq
  have qk : ∀ k m : ℕ, ‖(q ^ k) ^ m‖ ≤ 1 := fun k m => by
    rw [norm_pow, norm_pow]; exact pow_le_one₀ (by positivity) (pow_le_one₀ (norm_nonneg _) hq.le)
  have sW : ∀ k : ℕ, Summable fun m : ℕ => eul q m * (q ^ k) ^ m := fun k =>
    Summable.of_norm_bounded s1 fun m => by
      rw [norm_mul]
      calc _ ≤ ‖eul q m‖ * 1 := by gcongr; exact qk k m
        _ ≤ _ := by nlinarith [norm_nonneg (eul q m), (Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  have sD : ∀ k : ℕ, Summable fun m : ℕ => (m : ℂ) * (eul q m * (q ^ k) ^ m) := fun k =>
    Summable.of_norm_bounded s1 fun m => by
      rw [norm_mul, norm_mul, Complex.norm_natCast]
      calc _ ≤ (m : ℝ) * (‖eul q m‖ * 1) := by gcongr; exact qk k m
        _ ≤ _ := by nlinarith [norm_nonneg (eul q m)]
  let W : ℕ → ℂ := fun k => ∑' m : ℕ, eul q m * (q ^ k) ^ m
  let D : ℕ → ℂ := fun k => ∑' m : ℕ, (m : ℂ) * (eul q m * (q ^ k) ^ m)
  let S : ℕ → ℂ := fun k => ∑ j ∈ Finset.range k, lamb q j
  let T : ℂ := ∑' j, lamb q j
  have step : ∀ m : ℕ, eul q (m + 1) * (1 - q ^ (m + 1)) = -q ^ (m + 1) * eul q m := fun m => by
    have h : (m + 1) * (m + 1 + 1) / 2 = m * (m + 1) / 2 + (m + 1) := by
      rw [show (m + 1) * (m + 1 + 1) = m * (m + 1) + (m + 1) * 2 by ring,
        Nat.add_mul_div_right _ _ (by norm_num)]
    have h1 := one_sub_pow_ne hq m
    have h2 : qPochFin q q (m + 1) = qPochFin q q m * (1 - q ^ (m + 1)) := by
      rw [qPochFin, Finset.prod_range_succ, ← pow_succ']; rfl
    unfold eul
    rw [h, h2, div_mul_eq_mul_div, mul_div_mul_right _ _ h1]
    ring
  -- one step
  have hW : ∀ k, W k = (1 - q ^ (k + 1)) * W (k + 1) := fun k => by
    have e : W k - W (k + 1) = -q ^ (k + 1) * W (k + 1) := by
      simp only [W]
      rw [← (sW k).tsum_sub (sW (k + 1)), ((sW k).sub (sW (k + 1))).tsum_eq_zero_add, ← tsum_mul_left]
      simp only [pow_zero, sub_self, zero_add]
      refine tsum_congr fun m => ?_
      have := step m
      rw [show (q ^ (k + 1)) ^ (m + 1) = (q ^ k) ^ (m + 1) * q ^ (m + 1) by rw [pow_succ q k, mul_pow]]
      rw [show (q ^ (k + 1)) ^ m = (q ^ k) ^ m * q ^ m by rw [pow_succ q k, mul_pow]]
      linear_combination (q ^ k) ^ (m + 1) * this
    linear_combination e
  have hD : ∀ k, D k = (1 - q ^ (k + 1)) * D (k + 1) - q ^ (k + 1) * W (k + 1) := fun k => by
    have e : D k - D (k + 1) = -q ^ (k + 1) * (D (k + 1) + W (k + 1)) := by
      simp only [W, D]
      rw [← (sD k).tsum_sub (sD (k + 1)), ((sD k).sub (sD (k + 1))).tsum_eq_zero_add,
        ← (sD (k + 1)).tsum_add (sW (k + 1)), ← tsum_mul_left]
      simp only [Nat.cast_zero, zero_mul, sub_self, zero_add]
      refine tsum_congr fun m => ?_
      have := step m
      rw [show (q ^ (k + 1)) ^ (m + 1) = (q ^ k) ^ (m + 1) * q ^ (m + 1) by rw [pow_succ q k, mul_pow]]
      rw [show (q ^ (k + 1)) ^ m = (q ^ k) ^ m * q ^ m by rw [pow_succ q k, mul_pow]]
      push_cast
      linear_combination ((m : ℂ) + 1) * (q ^ k) ^ (m + 1) * this
    linear_combination e
  have sL : Summable (lamb q) := by
    have h0 : 0 < 1 - ‖q‖ := by linarith
    refine Summable.of_norm_bounded
      ((summable_geometric_of_lt_one (norm_nonneg _) hq).mul_right (1 - ‖q‖)⁻¹) fun j => ?_
    have b1 : 1 - ‖q‖ ≤ ‖1 - q ^ (j + 1)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
      rw [norm_one, norm_pow] at this
      have := pow_le_of_le_one (norm_nonneg q) hq.le (Nat.succ_ne_zero j)
      rw [Nat.succ_eq_add_one] at this
      linarith
    unfold lamb
    rw [norm_div, div_eq_mul_inv, norm_pow]
    exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le (Nat.le_succ j))
      (inv_anti₀ h0 b1) (by positivity) (by positivity)
  -- the defect, times `(q;q)_k`, does not depend on `k`
  let E : ℕ → ℂ := fun k => (D k - (S k - T) * W k) * qPochFin q q k
  have hE : ∀ k, E (k + 1) = E k := fun k => by
    have h1 := one_sub_pow_ne hq k
    have h2 : qPochFin q q (k + 1) = qPochFin q q k * (1 - q ^ (k + 1)) := by
      rw [qPochFin, Finset.prod_range_succ, ← pow_succ']; rfl
    have h3 : S (k + 1) = S k + lamb q k := Finset.sum_range_succ _ _
    simp only [E]
    rw [h2, h3, hD k, hW k, lamb]
    field_simp
    ring
  have hE' : ∀ n, E (k + n) = E k := fun n => by
    induction n with
    | zero => rfl
    | succ n ih => rw [← ih, ← hE (k + n)]; rfl
  have hp : ∀ m, qPochFin q q m = QOU.Core.QGammaTower.qPoch q m := fun m =>
    Finset.prod_congr rfl fun i _ => by rw [pow_succ']
  have tP : Tendsto (fun k => qPochFin q q k) atTop (𝓝 (MathlibExt.QEulerSeries.pochInf q q)) := by
    have h := (QOU.QCalculus.GaroufalidisWheelerConnection.tendsto_inv_qPoch hq).inv₀
      (inv_ne_zero (MathlibExt.QEulerSeries.pochInf_ne_zero hq hq))
    simpa only [inv_inv, ← hp] using h
  let M : ℝ := ∑' m : ℕ, ((m : ℝ) + 1) * ‖eul q m‖
  have bW : ∀ k, ‖W k‖ ≤ M := fun k => tsum_of_norm_bounded s1.hasSum fun m => by
    rw [norm_mul]
    calc _ ≤ ‖eul q m‖ * 1 := by gcongr; exact qk k m
      _ ≤ _ := by nlinarith [norm_nonneg (eul q m), (Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  have bD : ∀ k, ‖D k‖ ≤ M * ‖q‖ ^ k := fun k => by
    refine tsum_of_norm_bounded (s1.hasSum.mul_right _) fun m => ?_
    rcases m with _ | m
    · simp only [Nat.cast_zero, zero_mul, norm_zero]; positivity
    rw [norm_mul, norm_mul, Complex.norm_natCast]
    have : ‖(q ^ k) ^ (m + 1)‖ ≤ ‖q‖ ^ k := by
      rw [norm_pow, norm_pow]
      exact pow_le_of_le_one (by positivity) (pow_le_one₀ (norm_nonneg _) hq.le) (Nat.succ_ne_zero m)
    calc _ ≤ ((m + 1 : ℕ) : ℝ) * (‖eul q (m + 1)‖ * ‖q‖ ^ k) := by gcongr
      _ = (((m + 1 : ℕ) : ℝ) * ‖eul q (m + 1)‖) * ‖q‖ ^ k := by ring
      _ ≤ _ := by gcongr; linarith
  have tD : Tendsto D atTop (𝓝 0) := squeeze_zero_norm bD
    (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hq).const_mul M)
  have tS : Tendsto (fun k => S k - T) atTop (𝓝 0) := by
    have h := sL.hasSum.tendsto_sum_nat.sub_const T
    rwa [show ∑' j, lamb q j - T = 0 from sub_self _] at h
  have tSW : Tendsto (fun k => (S k - T) * W k) atTop (𝓝 0) :=
    tS.zero_mul_isBoundedUnder_le (isBoundedUnder_of ⟨M, bW⟩)
  have tE : Tendsto E atTop (𝓝 0) := by simpa using (tD.sub tSW).mul tP
  have e0 : E k = 0 := by
    refine tendsto_nhds_unique (f := fun n => E (k + n)) (l := atTop)
      (tendsto_const_nhds.congr fun n => (hE' n).symm) ?_
    exact tE.comp (tendsto_add_atTop_nat k |>.congr fun n => add_comm n k)
  have hne : qPochFin q q k ≠ 0 := by
    rw [hp]; exact MathlibExt.QEulerSeries.qPoch_ne_zero hq k
  exact sub_eq_zero.1 ((mul_eq_zero.1 e0).resolve_right hne)

end QOU.QCalculus.FigureEightResurgence
