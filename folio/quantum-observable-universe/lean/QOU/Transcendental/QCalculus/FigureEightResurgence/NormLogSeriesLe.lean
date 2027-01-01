import QOU.Transcendental.QCalculus.FigureEightResurgence.SummableEul
import QOU.Transcendental.MathlibExt.QEulerSeries.InvPochInf

/-!
# The logarithmic derivative of `1/(y; q)_∞`

One step of the chain in `FigureEightResurgence.lean`.

Let `R(y) = ∑ yᵐ/(q;q)_m` and `G(y) = ∑ m yᵐ/(q;q)_m`. Then `(1 − y) R(y) = R(qy)` and
`(1 − y) G(y) = G(qy) + y R(y)`, so `G/R` at `y` is `y/(1 − y)` plus its value at `qy`. Iterate.

Archimedean step: T3 norm_logSeries_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∑ m yᵐ/(q;q)_m` against `∑ yᵐ/(q;q)_m`. -/
theorem norm_logSeries_le {q y : ℂ} (hq : ‖q‖ < 1) (hy : ‖y‖ < 1) :
    ‖∑' m : ℕ, (m : ℂ) * (y ^ m / qPochFin q q m)‖ ≤
      ‖∑' m : ℕ, y ^ m / qPochFin q q m‖ * (‖y‖ / ((1 - ‖y‖) * (1 - ‖q‖))) := by
  obtain ⟨K, hK1, hK⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.exists_inv_bound hq
  have hp : ∀ m, qPochFin q q m = QOU.Core.QGammaTower.qPoch q m := fun m =>
    Finset.prod_congr rfl fun i _ => by rw [pow_succ']
  let c : ℕ → ℂ := fun m => (qPochFin q q m)⁻¹
  have hc : ∀ m, ‖c m‖ ≤ K := fun m => by simp only [c, hp]; exact hK m
  let R : ℂ → ℂ := fun z => ∑' m : ℕ, c m * z ^ m
  let G : ℂ → ℂ := fun z => ∑' m : ℕ, (m : ℂ) * (c m * z ^ m)
  have s0 : ∀ z : ℂ, ‖z‖ < 1 → Summable fun m : ℕ => (m : ℝ) * ‖z‖ ^ m := fun z hz =>
    (summable_pow_mul_geometric_of_norm_lt_one 1
      (by rwa [Real.norm_of_nonneg (norm_nonneg z)] : ‖(‖z‖ : ℝ)‖ < 1)).congr fun m => by rw [pow_one]
  have sR : ∀ z : ℂ, ‖z‖ < 1 → Summable fun m : ℕ => c m * z ^ m := fun z hz =>
    Summable.of_norm_bounded ((summable_geometric_of_lt_one (norm_nonneg z) hz).mul_left K) fun m => by
      rw [norm_mul, norm_pow]; gcongr; exact hc m
  have sG : ∀ z : ℂ, ‖z‖ < 1 → Summable fun m : ℕ => (m : ℂ) * (c m * z ^ m) := fun z hz =>
    Summable.of_norm_bounded ((s0 z hz).mul_left K) fun m => by
      rw [norm_mul, norm_mul, norm_pow, Complex.norm_natCast]
      calc _ ≤ (m : ℝ) * (K * ‖z‖ ^ m) := by gcongr; exact hc m
        _ = _ := by ring
  have cs : ∀ m, c (m + 1) * (1 - q ^ (m + 1)) = c m := fun m => by
    have h1 := one_sub_pow_ne hq m
    have h2 : qPochFin q q (m + 1) = qPochFin q q m * (1 - q ^ (m + 1)) := by
      rw [qPochFin, Finset.prod_range_succ, ← pow_succ']; rfl
    simp only [c]
    rw [h2, mul_inv, mul_assoc, inv_mul_cancel₀ h1, mul_one]
  have qz : ∀ z : ℂ, ‖z‖ < 1 → ‖q * z‖ < 1 := fun z hz => by
    rw [norm_mul]; nlinarith [norm_nonneg q, norm_nonneg z]
  have stR : ∀ z : ℂ, ‖z‖ < 1 → (1 - z) * R z = R (q * z) := fun z hz => by
    have e : R z - R (q * z) = z * R z := by
      simp only [R]
      rw [← (sR z hz).tsum_sub (sR _ (qz z hz)), ((sR z hz).sub (sR _ (qz z hz))).tsum_eq_zero_add,
        ← tsum_mul_left]
      simp only [pow_zero, sub_self, zero_add]
      refine tsum_congr fun m => ?_
      rw [mul_pow, ← cs m]; ring
    linear_combination e
  have stG : ∀ z : ℂ, ‖z‖ < 1 → (1 - z) * G z = G (q * z) + z * R z := fun z hz => by
    have e : G z - G (q * z) = z * (G z + R z) := by
      simp only [R, G]
      rw [← (sG z hz).tsum_sub (sG _ (qz z hz)), ((sG z hz).sub (sG _ (qz z hz))).tsum_eq_zero_add,
        ← (sG z hz).tsum_add (sR z hz), ← tsum_mul_left]
      simp only [Nat.cast_zero, zero_mul, sub_self, zero_add]
      refine tsum_congr fun m => ?_
      rw [mul_pow, ← cs m]; push_cast; ring
    linear_combination e
  have hR : ∀ z : ℂ, ‖z‖ < 1 → R z = (MathlibExt.QEulerSeries.pochInf q z)⁻¹ := fun z hz => by
    rw [MathlibExt.QEulerSeries.inv_pochInf hq hz]
    refine tsum_congr fun m => ?_
    simp only [c, MathlibExt.QEulerSeries.recTerm, Ring.inverse_eq_inv', hp]; ring
  have R0 : ∀ z : ℂ, ‖z‖ < 1 → R z ≠ 0 := fun z hz => by
    rw [hR z hz]; exact inv_ne_zero (MathlibExt.QEulerSeries.pochInf_ne_zero hq hz)
  let g : ℂ → ℂ := fun z => G z / R z
  have h1y : 0 < 1 - ‖y‖ := by linarith
  have h1q : 0 < 1 - ‖q‖ := by linarith
  have nz : ∀ n : ℕ, ‖q ^ n * y‖ ≤ ‖q‖ ^ n * ‖y‖ := fun n => by rw [norm_mul, norm_pow]
  have nz1 : ∀ n : ℕ, ‖q ^ n * y‖ ≤ ‖y‖ := fun n => (nz n).trans
    (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hq.le))
  have st : ∀ n : ℕ, ‖g y‖ ≤ (∑ i ∈ Finset.range n, ‖q‖ ^ i) * (‖y‖ / (1 - ‖y‖)) + ‖g (q ^ n * y)‖ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hz := (nz1 n).trans_lt hy
      set z := q ^ n * y with hzd
      have e1 : (1 : ℂ) - z ≠ 0 := fun h => by
        rw [← sub_eq_zero.1 h, norm_one] at hz; exact lt_irrefl _ hz
      have e2 : g z = g (q * z) + z / (1 - z) := by
        have r1 := R0 z hz
        simp only [g]
        rw [← stR z hz, eq_div_of_mul_eq e1 ((mul_comm _ _).trans (stG z hz))]
        field_simp
      have e3 : ‖z / (1 - z)‖ ≤ ‖q‖ ^ n * (‖y‖ / (1 - ‖y‖)) := by
        have : 1 - ‖y‖ ≤ ‖1 - z‖ := by
          have := norm_sub_norm_le (1 : ℂ) z
          rw [norm_one] at this; linarith [nz1 n]
        rw [norm_div, ← mul_div_assoc]
        exact div_le_div₀ (by positivity) (nz n) h1y this
      rw [Finset.sum_range_succ, add_mul, pow_succ', mul_assoc, ← hzd]
      have := norm_add_le (g (q * z)) (z / (1 - z))
      rw [← e2] at this
      linarith
  have tq : Tendsto (fun n : ℕ => q ^ n * y) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).mul_const y
  have tG : Tendsto (fun n : ℕ => G (q ^ n * y)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (a := fun n => ‖q‖ ^ n * ∑' m : ℕ, K * ((m : ℝ) * ‖y‖ ^ m)) (fun n => ?_)
      (by simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hq).mul_const _)
    refine tsum_of_norm_bounded (((s0 y hy).mul_left K).hasSum.mul_left _) fun m => ?_
    rcases m with _ | m
    · simp
    rw [norm_mul, norm_mul, norm_pow, Complex.norm_natCast, norm_mul, norm_pow, mul_pow]
    have : (‖q‖ ^ n) ^ (m + 1) ≤ ‖q‖ ^ n :=
      pow_le_of_le_one (by positivity) (pow_le_one₀ (norm_nonneg _) hq.le) (Nat.succ_ne_zero m)
    calc _ ≤ ((m + 1 : ℕ) : ℝ) * (K * (‖q‖ ^ n * ‖y‖ ^ (m + 1))) := by gcongr; exact hc _
      _ = _ := by ring
  have tg : Tendsto (fun n : ℕ => g (q ^ n * y)) atTop (𝓝 0) := by
    have cp := (MathlibExt.QGamma.differentiable_pochInf hq).continuous.tendsto 0
    have h := tG.mul (cp.comp tq)
    rw [zero_mul] at h
    refine h.congr fun n => ?_
    simp only [g, Function.comp]
    rw [hR _ ((nz1 n).trans_lt hy), div_inv_eq_mul]
  have fin : ‖g y‖ ≤ ‖y‖ / ((1 - ‖y‖) * (1 - ‖q‖)) := by
    refine le_of_tendsto_of_tendsto' tendsto_const_nhds (tg.norm.const_add (‖y‖ / ((1 - ‖y‖) * (1 - ‖q‖))))
      (fun n => (st n).trans (add_le_add ?_ le_rfl)) |>.trans (by simp)
    have h := (summable_geometric_of_lt_one (norm_nonneg q) hq).sum_le_tsum (Finset.range n)
      fun i _ => by positivity
    rw [tsum_geometric_of_lt_one (norm_nonneg q) hq] at h
    calc _ ≤ (1 - ‖q‖)⁻¹ * (‖y‖ / (1 - ‖y‖)) := by gcongr
      _ = _ := by field_simp
  have c1 : (∑' m : ℕ, (m : ℂ) * (y ^ m / qPochFin q q m)) = G y :=
    tsum_congr fun m => by simp only [c]; ring
  have c2 : (∑' m : ℕ, y ^ m / qPochFin q q m) = R y := tsum_congr fun m => by simp only [c]; ring
  rw [c1, c2, show G y = R y * g y by simp only [g]; rw [mul_div_cancel₀ _ (R0 y hy)], norm_mul]
  gcongr

end QOU.QCalculus.FigureEightResurgence
