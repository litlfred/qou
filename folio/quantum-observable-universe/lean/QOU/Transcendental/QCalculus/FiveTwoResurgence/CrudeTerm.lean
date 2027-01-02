import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs
import QOU.Transcendental.QCalculus.FigureEightResurgence.InvPochFinLe

/-!
# The terms of the residue series are at most geometric

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_term
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- For `|q| ≤ e^{−y}` and `|X| |q| ≤ 1` the `m`-th term is at most `3 e^{6/y} e^{−my}`; the factors `1 − qʲ` are at least `y/2`. -/
theorem crude_term {a : ℕ} (ha : a ≠ 0) {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q X : ℂ} (hq : ‖q‖ ≤ Real.exp (-y))
    (hX : ‖X‖ * ‖q‖ ≤ 1) :
    (∀ m, ‖X ^ m * resCoef a q 1 m‖ ≤ 3 * Real.exp (6 / y) * Real.exp (-y) ^ m) ∧ (1 - Real.exp (-y))⁻¹ ≤ 2 / y ∧
      ∀ j : ℕ, ‖(1 - q ^ (j + 1))⁻¹‖ ≤ 2 / y := by
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = Real.exp (-y) := ⟨_, rfl⟩
  have r0 : 0 < ρ := hρ ▸ Real.exp_pos _
  have n0 := norm_nonneg q
  have h3 : ρ * Real.exp y = 1 := by rw [hρ, ← Real.exp_add]; simp
  have h4 : y / 2 ≤ 1 - ρ := by nlinarith [Real.add_one_le_exp y]
  have r3 : 1 ≤ 3 * ρ := by
    have : Real.exp y ≤ 3 := (Real.exp_le_exp.2 hy1).trans (by linarith [Real.exp_one_lt_d9])
    nlinarith
  rw [← hρ] at hq ⊢
  have r1 : ρ < 1 := by linarith
  have q1 : ‖q‖ ≤ 1 := hq.trans r1.le
  have gp : (1 - ρ)⁻¹ ≤ 2 / y := by rw [← inv_div]; exact inv_anti₀ (by positivity) h4
  have p : ∀ j : ℕ, 0 < 1 - ρ ^ (j + 1) := fun j => sub_pos.2 (pow_lt_one₀ r0.le r1 j.succ_ne_zero)
  have den : ∀ j : ℕ, 1 - ρ ^ (j + 1) ≤ ‖1 - q ^ (j + 1)‖ := fun j => by
    have h1 := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
    rw [norm_one, norm_pow] at h1
    have := pow_le_pow_left₀ n0 hq (j + 1)
    linarith
  refine ⟨fun m => ?_, gp, fun j => ?_⟩
  · have z2 : ∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 := by
      have h := (hasSum_nat_add_iff' 1).2 hasSum_zeta_two
      simp only [Finset.sum_range_one, Nat.cast_zero, Nat.cast_add, Nat.cast_one] at h
      rw [h.tsum_eq]
      nlinarith [Real.pi_gt_three, Real.pi_lt_d2]
    have P : (∏ i ∈ Finset.range m, (1 - ρ ^ (i + 1)))⁻¹ ≤ Real.exp (2 / y) := by
      rw [hρ]
      exact (FigureEightResurgence.inv_pochFin_le hy m).trans (Real.exp_le_exp.2 (div_le_div_of_nonneg_right z2 hy.le))
    have pw : ∏ j ∈ Finset.range m, ‖q‖ ^ j ≤ 3 * ρ ^ m := by
      induction m with
      | zero => simp
      | succ n ih =>
        rcases Nat.eq_zero_or_pos n with rfl | hn
        · simpa using r3
        · have P' : (∏ i ∈ Finset.range n, (1 - ρ ^ (i + 1)))⁻¹ ≤ Real.exp (2 / y) := by
            rw [hρ]
            exact (FigureEightResurgence.inv_pochFin_le hy n).trans (Real.exp_le_exp.2 (div_le_div_of_nonneg_right z2 hy.le))
          rw [Finset.prod_range_succ, pow_succ, ← mul_assoc]
          refine mul_le_mul (ih P') ((pow_le_of_le_one n0 q1 hn.ne').trans hq) (by positivity) (by positivity)
    have E6 : Real.exp (6 / y) = Real.exp (2 / y) ^ 3 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    have t : ‖X ^ m * resCoef a q 1 m‖ ≤
        (∏ j ∈ Finset.range m, ‖q‖ ^ j) * ((∏ i ∈ Finset.range m, (1 - ρ ^ (i + 1)))⁻¹) ^ 3 := by
      rw [resCoef, norm_mul, norm_pow, norm_prod, ← Finset.prod_inv_distrib, ← Finset.prod_pow, ← Finset.prod_mul_distrib,
        ← Finset.card_range m, ← Finset.prod_const, Finset.card_range, ← Finset.prod_mul_distrib]
      refine Finset.prod_le_prod₀ (fun j _ => by positivity) fun j _ => ?_
      rw [norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, mul_one, norm_pow, norm_pow, div_eq_mul_inv,
        ← mul_assoc, ← inv_pow]
      refine mul_le_mul ?_ (pow_le_pow_left₀ (by positivity) (inv_anti₀ (p j) (den j)) 3) (by positivity) (by positivity)
      calc ‖X‖ * ‖q‖ ^ ((j + 1) * a) ≤ ‖X‖ * ‖q‖ ^ (j + 1) := by
            gcongr ?_ * ?_
            exact pow_le_pow_of_le_one n0 q1 (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero ha))
        _ = ‖X‖ * ‖q‖ * ‖q‖ ^ j := by ring
        _ ≤ 1 * ‖q‖ ^ j := by gcongr
        _ = _ := one_mul _
    refine t.trans ?_
    calc _ ≤ 3 * ρ ^ m * Real.exp (2 / y) ^ 3 := by
          have := inv_nonneg.2 (Finset.prod_nonneg fun i (_ : i ∈ Finset.range m) => (p i).le)
          gcongr
      _ = _ := by rw [E6]; ring
  · rw [norm_inv]
    refine (inv_anti₀ (by linarith) ?_).trans gp
    refine le_trans ?_ (den j)
    have := pow_le_of_le_one r0.le r1.le j.succ_ne_zero
    rw [Nat.succ_eq_add_one] at this
    linarith

end QOU.QCalculus.FiveTwoResurgence
