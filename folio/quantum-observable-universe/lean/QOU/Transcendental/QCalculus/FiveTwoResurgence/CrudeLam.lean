import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeTerm
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Crude bounds for the Lambert series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_lam
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- Bounds for the finite and the infinite Lambert series. -/
theorem crude_lam {a : ℕ} (ha : a ≠ 0) {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q X : ℂ}
    (hq : ‖q‖ ≤ Real.exp (-y)) (hX : ‖X‖ * ‖q‖ ≤ 1) :
    (∀ m : ℕ, ‖lamOne q m‖ ≤ m * (2 * (1 / y))) ∧ (∀ m : ℕ, ‖lamTwo q m‖ ≤ m * (2 * (1 / y)) ^ 2) ∧
      ‖lamOneInf q‖ ≤ (2 * (1 / y)) ^ 2 ∧ ‖lamTwoInf q‖ ≤ (2 * (1 / y)) ^ 3 := by
  obtain ⟨tm, gp, den⟩ := crude_term ha hy hy1 hq hX
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = Real.exp (-y) := ⟨_, rfl⟩
  have r0 : 0 < ρ := hρ ▸ Real.exp_pos _
  rw [← hρ] at hq tm gp
  have r1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; linarith
  have q1 : ‖q‖ ≤ 1 := hq.trans r1.le
  have n0 := norm_nonneg q
  obtain ⟨Y, hY⟩ : ∃ Y, Y = 1 / y := ⟨_, rfl⟩
  have Y1 : 1 ≤ Y := by rw [hY, le_div_iff₀ hy]; linarith
  have e2 : 2 / y = 2 * Y := by rw [hY]; ring
  rw [e2] at gp den
  rw [← hY] at ⊢
  have qj : ∀ j : ℕ, ‖q ^ (j + 1)‖ ≤ 1 := fun j => by rw [norm_pow]; exact pow_le_one₀ n0 q1
  have l1 : ∀ m : ℕ, ‖lamOne q m‖ ≤ m * (2 * Y) := fun m => by
    refine (norm_sum_le_of_le (Finset.range m) (f := fun j => q ^ (j + 1) / (1 - q ^ (j + 1))) (n := fun _ => 2 * Y)
      fun j _ => ?_).trans (by simp)
    beta_reduce; rw [div_eq_mul_inv, norm_mul]
    exact (mul_le_mul (qj j) (den j) (norm_nonneg _) zero_le_one).trans (one_mul _).le
  have l2 : ∀ m : ℕ, ‖lamTwo q m‖ ≤ m * (2 * Y) ^ 2 := fun m => by
    refine (norm_sum_le_of_le (Finset.range m) (f := fun j => q ^ (j + 1) / (1 - q ^ (j + 1)) ^ 2)
      (n := fun _ => (2 * Y) ^ 2) fun j _ => ?_).trans (by simp)
    beta_reduce; rw [div_eq_mul_inv, norm_mul, ← inv_pow, norm_pow _ 2]
    exact (mul_le_mul (qj j) (pow_le_pow_left₀ (norm_nonneg _) (den j) 2) (by positivity) zero_le_one).trans (one_mul _).le
  have geo : HasSum (fun j : ℕ => ρ ^ j) (1 - ρ)⁻¹ := hasSum_geometric_of_lt_one r0.le r1
  have qr : ∀ j : ℕ, ‖q ^ (j + 1)‖ ≤ ρ ^ j := fun j => by
    rw [norm_pow]
    exact (pow_le_pow_left₀ n0 hq _).trans (pow_le_pow_of_le_one r0.le r1.le j.le_succ)
  have L1 : ‖lamOneInf q‖ ≤ (2 * Y) ^ 2 := by
    refine (tsum_of_norm_bounded (geo.mul_right (2 * Y)) fun j => ?_).trans ?_
    · rw [div_eq_mul_inv, norm_mul]; exact mul_le_mul (qr j) (den j) (norm_nonneg _) (by positivity)
    · rw [sq]; gcongr
  have L2 : ‖lamTwoInf q‖ ≤ (2 * Y) ^ 3 := by
    refine (tsum_of_norm_bounded (geo.mul_right ((2 * Y) ^ 2)) fun j => ?_).trans ?_
    · rw [div_eq_mul_inv, norm_mul, ← inv_pow, norm_pow _ 2]
      exact mul_le_mul (qr j) (pow_le_pow_left₀ (norm_nonneg _) (den j) 2) (by positivity) (by positivity)
    · rw [pow_succ' _ 2]; gcongr
  exact ⟨l1, l2, L1, L2⟩

end QOU.QCalculus.FiveTwoResurgence
