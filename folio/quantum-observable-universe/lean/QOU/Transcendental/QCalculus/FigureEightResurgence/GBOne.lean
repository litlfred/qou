import QOU.Transcendental.QCalculus.FigureEightResurgence.EulerDerivative

/-!
# The logarithmic solution at the symmetric point `x = 1`

One step of the chain in `FigureEightResurgence.lean`.

The double series `∑ m (−1)^{k+m} q^{(k+m)(k+m+1)/2}/((q;q)_k (q;q)_m)` is symmetric up to the factor `m`.
Summed over `k` first it is `(q;q)_∞ ∑ m a_m`. Summed over `m` first it is
`(q;q)_∞ ∑ (S_k − S_∞) a_k` by `euler_derivative`. Since `h_k = k + 2 S_k` and `E₁ = 1 − 4 S_∞`, this is
the claim.

Archimedean step: T3 gB_one
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The symmetric point `x = 1`**: `B(1) + E₁ A(1)/2 = A(1)/2 + 3 ∑ k a_k`. -/
theorem gB_one {q : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    gB q 1 + E1 q / 2 * gA q 1 = gA q 1 / 2 + 3 * ∑' k : ℕ, (k : ℂ) * (gCoef q k * 1 ^ k) := by
  have s1 := summable_eul hq
  let P : ℂ := ∑' m : ℕ, eul q m * (q ^ 0) ^ m
  let S : ℕ → ℂ := fun k => ∑ j ∈ Finset.range k, lamb q j
  let T : ℂ := ∑' j, lamb q j
  let W : ℕ → ℂ := fun k => ∑' m : ℕ, eul q m * (q ^ k) ^ m
  let α : ℕ → ℂ := eul q
  have hne : ∀ k, qPochFin q q k ≠ 0 := fun k => by
    rw [show qPochFin q q k = QOU.Core.QGammaTower.qPoch q k from
      Finset.prod_congr rfl fun i _ => by rw [pow_succ']]
    exact MathlibExt.QEulerSeries.qPoch_ne_zero hq k
  have qk : ∀ k m : ℕ, ‖(q ^ k) ^ m‖ ≤ 1 := fun k m => by
    rw [norm_pow, norm_pow]; exact pow_le_one₀ (by positivity) (pow_le_one₀ (norm_nonneg _) hq.le)
  -- `(q;q)_k W_k = P`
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
  have sW : ∀ k : ℕ, Summable fun m : ℕ => eul q m * (q ^ k) ^ m := fun k =>
    Summable.of_norm_bounded s1 fun m => by
      rw [norm_mul]
      calc _ ≤ ‖eul q m‖ * 1 := by gcongr; exact qk k m
        _ ≤ _ := by nlinarith [norm_nonneg (eul q m), (Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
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
  have hP : ∀ k, qPochFin q q k * W k = P := fun k => by
    induction k with
    | zero => simp [qPochFin, W, P]
    | succ k ih =>
      have h2 : qPochFin q q (k + 1) = qPochFin q q k * (1 - q ^ (k + 1)) := by
        rw [qPochFin, Finset.prod_range_succ, ← pow_succ']; rfl
      rw [h2, mul_assoc, ← hW k, ih]
  have aW : ∀ k, α k * W k = P * gCoef q k := fun k => by
    rw [← hP k]
    simp only [α, eul, gCoef]
    field_simp [hne k]
  -- the double series
  let M : ℕ → ℕ → ℂ := fun k m => (m : ℂ) * (α k * (α m * (q ^ k) ^ m))
  have sM : Summable (Function.uncurry M) := by
    refine Summable.of_norm_bounded
      ((s1.mul_of_nonneg s1 (fun m => by positivity) fun m => by positivity)) fun p => ?_
    simp only [Function.uncurry, M]
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_natCast]
    calc _ ≤ (p.2 : ℝ) * (‖eul q p.1‖ * (‖eul q p.2‖ * 1)) := by gcongr; exact qk _ _
      _ ≤ _ := by
        have h1 : ‖eul q p.1‖ ≤ ((p.1 : ℝ) + 1) * ‖eul q p.1‖ := by
          nlinarith [norm_nonneg (eul q p.1), (Nat.cast_nonneg p.1 : (0 : ℝ) ≤ p.1)]
        have h2 : (p.2 : ℝ) * ‖eul q p.2‖ ≤ ((p.2 : ℝ) + 1) * ‖eul q p.2‖ := by
          gcongr; linarith
        calc _ = ‖eul q p.1‖ * ((p.2 : ℝ) * ‖eul q p.2‖) := by ring
          _ ≤ _ := by gcongr
  have e1 : ∀ k, ∑' m, M k m = P * ((S k - T) * gCoef q k) := fun k => by
    have h : ∑' m, M k m = α k * ∑' m : ℕ, (m : ℂ) * (α m * (q ^ k) ^ m) := by
      rw [← tsum_mul_left]; exact tsum_congr fun m => by simp only [M]; ring
    rw [h, euler_derivative hq k]
    linear_combination (S k - T) * aW k
  have e2 : ∀ m, ∑' k, M k m = P * ((m : ℂ) * gCoef q m) := fun m => by
    have h : ∑' k, M k m = (m : ℂ) * (α m * W m) := by
      simp only [W]
      rw [← tsum_mul_left, ← tsum_mul_left]
      exact tsum_congr fun k => by simp only [M, α]; rw [pow_right_comm]; ring
    rw [h, aW m]; ring
  have hP0 : P ≠ 0 := by
    have : P = MathlibExt.QEulerSeries.pochInf q q := by
      rw [MathlibExt.QEulerSeries.pochInf_eq_tsum_eulerTerm hq]
      refine tsum_congr fun m => ?_
      have h1 : m * (m + 1) / 2 = QOU.Core.QRothe.tri m + m := by
        rw [← QOU.Core.QRothe.tri_succ, QOU.Core.QRothe.tri, Finset.sum_range_id, Nat.add_sub_cancel, mul_comm]
      unfold eul MathlibExt.QEulerSeries.eulerTerm
      rw [Ring.inverse_eq_inv', h1, pow_add, show QOU.Core.QGammaTower.qPoch q m = qPochFin q q m from
        Finset.prod_congr rfl fun i _ => by rw [pow_succ']]
      simp only [pow_zero, one_pow, mul_one, div_eq_mul_inv]
      ring
    rw [this]; exact MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
  have key : ∑' k, (S k - T) * gCoef q k = ∑' m : ℕ, (m : ℂ) * gCoef q m := by
    have := sM.tsum_comm
    rw [tsum_congr e1, tsum_congr e2, tsum_mul_left, tsum_mul_left] at this
    exact mul_left_cancel₀ hP0 this.symm
  obtain ⟨g1, g2⟩ := summable_g hq0 hq 1
  simp only [one_pow, mul_one] at g1 g2
  have g3 : Summable fun m : ℕ => (m : ℂ) * gCoef q m := by
    have h := sM.prod_symm.prod
    simp only [Function.uncurry, Prod.swap, Prod.fst_swap, Prod.snd_swap] at h
    have h2 := (h.congr e2).mul_left P⁻¹
    exact h2.congr fun m => by rw [inv_mul_cancel_left₀ hP0]
  have hh : ∀ k, harm q k = k + 2 * S k := fun k => by
    induction k with
    | zero => simp [harm, S]
    | succ k ih =>
      have h1 := one_sub_pow_ne hq k
      have a1 : harm q (k + 1) = harm q k + (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) :=
        Finset.sum_Icc_succ_top (by omega) _
      have a2 : S (k + 1) = S k + lamb q k := Finset.sum_range_succ _ _
      rw [a1, a2, ih, lamb]
      push_cast
      field_simp
      ring
  have k1 : ∑' k, (S k - T) * gCoef q k =
      (∑' k, harm q k * gCoef q k - ∑' m : ℕ, (m : ℂ) * gCoef q m) / 2 - T * ∑' k, gCoef q k := by
    rw [← g2.tsum_sub g3, ← tsum_div_const, ← tsum_mul_left,
      ← ((g2.sub g3).div_const 2).tsum_sub (g1.mul_left T)]
    exact tsum_congr fun k => by rw [hh k]; ring
  have hE : E1 q = 1 - 4 * T := rfl
  rw [key] at k1
  simp only [gB, gA, one_pow, mul_one, hE]
  linear_combination -2 * k1

end QOU.QCalculus.FigureEightResurgence
