import QOU.Transcendental.QCalculus.FigureEightResurgence.InvPochFinLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.SummableEul

/-!
# The two solutions and `E₁` for `|q| ≤ e^{−y}`

One step of the chain in `FigureEightResurgence.lean`.

Bound every coefficient by `inv_pochFin_le` and sum geometric series.

Archimedean step: T3 series_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The three functions are close to `1`, `0`, `1` when `q` is small, with an explicit loss `K(y)`. -/
theorem series_bound {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q x : ℂ} (hq0 : q ≠ 0)
    (hq : ‖q‖ ≤ Real.exp (-y)) (hx : ‖x‖ ≤ 1) :
    ‖gA q x - 1‖ ≤ ‖q‖ * serK y ∧ ‖gB q x‖ ≤ ‖q‖ * serK y ∧ ‖E1 q - 1‖ ≤ ‖q‖ * serK y := by
  set ρ := Real.exp (-y) with hρ
  set E := Real.exp (2 / y) with hE
  have hK : serK y = 16 * E ^ 2 / y ^ 3 := rfl
  have r0 : 0 < ρ := Real.exp_pos _
  have hE1 : 1 ≤ E := Real.one_le_exp (by positivity)
  have n0 := norm_nonneg q
  have gap : (1 - ρ)⁻¹ ≤ 2 / y ∧ ρ < 1 := by
    have h2 := Real.add_one_le_exp y
    have h3 : ρ * Real.exp y = 1 := by rw [hρ, ← Real.exp_add]; simp
    have h4 : y / 2 ≤ 1 - ρ := by nlinarith
    refine ⟨?_, by linarith⟩
    rw [← inv_div]; exact inv_anti₀ (by positivity) h4
  obtain ⟨gp, r1⟩ := gap
  have hq1 : ‖q‖ < 1 := hq.trans_lt r1
  have p1 : 0 < 1 - ρ := by linarith
  have den : ∀ j : ℕ, 1 - ρ ≤ ‖1 - q ^ (j + 1)‖ := fun j => by
    have h1 := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
    rw [norm_one, norm_pow] at h1
    have h2 := pow_le_of_le_one n0 hq1.le (Nat.succ_ne_zero j)
    rw [Nat.succ_eq_add_one] at h2
    linarith
  have z2 : ∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 := by
    have h := (hasSum_nat_add_iff' 1).2 hasSum_zeta_two
    simp only [Finset.sum_range_one, Nat.cast_zero, Nat.cast_add, Nat.cast_one] at h
    rw [h.tsum_eq]
    nlinarith [Real.pi_gt_three, Real.pi_lt_d2]
  have hP : ∀ k, ‖(qPochFin q q k)⁻¹‖ ≤ E := fun k => by
    refine le_trans ?_ ((inv_pochFin_le hy k).trans (Real.exp_le_exp.2 (div_le_div_of_nonneg_right z2 hy.le)))
    rw [norm_inv]
    refine inv_anti₀ (Finset.prod_pos fun i _ => sub_pos.2 (pow_lt_one₀ r0.le r1 (Nat.succ_ne_zero i))) ?_
    unfold qPochFin
    rw [norm_prod]
    refine Finset.prod_le_prod₀ (fun i _ => (sub_pos.2 (pow_lt_one₀ r0.le r1 (Nat.succ_ne_zero i))).le)
      fun i _ => ?_
    have h1 := norm_sub_norm_le (1 : ℂ) (q * q ^ i)
    rw [norm_one, ← pow_succ', norm_pow] at h1
    have := pow_le_pow_left₀ n0 hq (i + 1)
    rw [← pow_succ']; linarith
  have ha : ∀ j : ℕ, ‖gCoef q (j + 1)‖ ≤ ‖q‖ * E ^ 2 * ρ ^ j := fun j => by
    have h1 : j + 1 ≤ (j + 1) * (j + 1 + 1) / 2 := by
      rw [Nat.le_div_iff_mul_le (by norm_num)]; nlinarith
    unfold gCoef
    rw [div_eq_mul_inv, norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow,
      ← inv_pow, norm_pow]
    calc _ ≤ ‖q‖ ^ (j + 1) * E ^ 2 := mul_le_mul (pow_le_pow_of_le_one n0 hq1.le h1)
          (pow_le_pow_left₀ (norm_nonneg _) (hP _) 2) (by positivity) (by positivity)
      _ = ‖q‖ * E ^ 2 * ‖q‖ ^ j := by ring
      _ ≤ _ := by gcongr
  have hh : ∀ j : ℕ, ‖harm q (j + 1)‖ ≤ 2 * (1 - ρ)⁻¹ * ((j : ℝ) + 1) := fun j => by
    unfold harm
    refine (norm_sum_le_of_le _ (fun i hi => ?_ : ∀ i ∈ Finset.Icc 1 (j + 1), _ ≤ 2 * (1 - ρ)⁻¹)).trans ?_
    · obtain ⟨i, rfl⟩ : ∃ l, i = l + 1 := ⟨i - 1, by have := (Finset.mem_Icc.1 hi).1; omega⟩
      rw [norm_div, div_eq_mul_inv]
      refine mul_le_mul ?_ (inv_anti₀ p1 (den i)) (by positivity) (by norm_num)
      refine (norm_add_le _ _).trans ?_
      rw [norm_one, norm_pow]
      have := pow_le_one₀ (n := i + 1) n0 hq1.le
      linarith
    · rw [Finset.sum_const, Nat.card_Icc, nsmul_eq_mul]
      apply le_of_eq; push_cast; ring
  have xp : ∀ k : ℕ, ‖x ^ k‖ ≤ 1 := fun k => by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hx
  obtain ⟨s1, s2⟩ := summable_g hq0 hq1 x
  have g1 : HasSum (fun j : ℕ => ρ ^ j) (1 - ρ)⁻¹ := hasSum_geometric_of_lt_one r0.le r1
  have g2 : HasSum (fun j : ℕ => ((j : ℝ) + 1) * ρ ^ j) ((1 - ρ)⁻¹ ^ 2) := by
    have := hasSum_choose_mul_geometric_of_norm_lt_one 1 (r := ρ) (by rwa [Real.norm_of_nonneg r0.le])
    rw [inv_pow]
    simpa using this
  have big : ∀ c : ℝ, 0 ≤ c → c ≤ 16 / y ^ 3 → ‖q‖ * E ^ 2 * c ≤ ‖q‖ * serK y := fun c h0 hc => by
    rw [hK]
    calc _ ≤ ‖q‖ * E ^ 2 * (16 / y ^ 3) := by gcongr
      _ = _ := by ring
  have yi : 1 ≤ 1 / y := by rw [le_div_iff₀ hy]; linarith
  have i0 : 0 ≤ (1 - ρ)⁻¹ := by positivity
  refine ⟨?_, ?_, ?_⟩
  · have e : gA q x - 1 = ∑' j : ℕ, gCoef q (j + 1) * x ^ (j + 1) := by
      rw [gA, s1.tsum_eq_zero_add]; simp [gCoef, qPochFin]
    rw [e]
    refine (tsum_of_norm_bounded (g1.mul_left (‖q‖ * E ^ 2)) fun j => ?_).trans (big _ i0 ?_)
    · rw [norm_mul]
      calc _ ≤ ‖q‖ * E ^ 2 * ρ ^ j * 1 := by gcongr; exacts [ha j, xp _]
        _ = _ := mul_one _
    · calc _ ≤ 2 / y := gp
        _ = 2 * (1 / y) * 1 := by ring
        _ ≤ 2 * (1 / y) * (1 / y) ^ 2 := by gcongr; nlinarith
        _ ≤ _ := by rw [show 16 / y ^ 3 = 16 * (1 / y) ^ 3 by ring]; nlinarith [pow_pos (zero_lt_one.trans_le yi) 3]
  · have e : gB q x = ∑' j : ℕ, harm q (j + 1) * gCoef q (j + 1) * x ^ (j + 1) := by
      rw [gB, s2.tsum_eq_zero_add]; simp [harm]
    rw [e]
    refine (tsum_of_norm_bounded (g2.mul_left (‖q‖ * E ^ 2 * (2 * (1 - ρ)⁻¹))) fun j => ?_).trans ?_
    · rw [norm_mul, norm_mul]
      calc _ ≤ 2 * (1 - ρ)⁻¹ * ((j : ℝ) + 1) * (‖q‖ * E ^ 2 * ρ ^ j) * 1 := by
            gcongr; exacts [hh j, ha j, xp _]
        _ = _ := by ring
    · rw [mul_assoc]
      refine big _ (by positivity) ?_
      calc _ ≤ 2 * (2 / y) * (2 / y) ^ 2 := by gcongr
        _ = _ := by ring
  · have e : E1 q - 1 = -4 * ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1)) := by
      unfold E1; ring
    rw [e, norm_mul, norm_neg, Complex.norm_ofNat]
    have b : ‖∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1))‖ ≤ ‖q‖ * (1 - ρ)⁻¹ * (1 - ρ)⁻¹ := by
      refine tsum_of_norm_bounded (g1.mul_left (‖q‖ * (1 - ρ)⁻¹)) fun j => ?_
      rw [norm_div, div_eq_mul_inv, norm_pow]
      calc _ ≤ ‖q‖ ^ (j + 1) * (1 - ρ)⁻¹ := by gcongr; exact den j
        _ = ‖q‖ * (1 - ρ)⁻¹ * ‖q‖ ^ j := by ring
        _ ≤ _ := by gcongr
    calc _ ≤ 4 * (‖q‖ * (2 / y) * (2 / y)) := by
          refine mul_le_mul_of_nonneg_left (b.trans ?_) (by norm_num); gcongr
      _ = ‖q‖ * 1 * (16 * (1 / y) ^ 2) := by ring
      _ ≤ ‖q‖ * E ^ 2 * (16 * (1 / y) ^ 3) := by
          gcongr
          · exact one_le_pow₀ hE1
          · exact yi
          · norm_num
      _ ≤ _ := big _ (by positivity) (by apply le_of_eq; ring)

end QOU.QCalculus.FigureEightResurgence
