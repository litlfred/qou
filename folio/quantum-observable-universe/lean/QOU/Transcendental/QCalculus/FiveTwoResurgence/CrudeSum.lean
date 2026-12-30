import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeTerm
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Crude bounds for weighted series

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_sum
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- The series with weights that grow at most quadratically. -/
theorem crude_sum {a : ℕ} {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q X : ℂ} {T W : ℝ} (T0 : 0 < T)
    (tm : ∀ m, ‖X ^ m * resCoef a q 1 m‖ ≤ T * Real.exp (-y) ^ m) (hW : W = 608 * T * (1 / y) ^ 5)
    (w : ℕ → ℂ) (hw : ∀ m : ℕ, ‖w m‖ ≤ 38 * (1 / y) ^ 2 * ((m : ℝ) + 1) ^ 2) :
    ‖∑' m, X ^ m * (resCoef a q 1 m * w m)‖ ≤ W := by
  have gp := (crude_term one_ne_zero hy hy1 (q := 0) (X := 0) (by simpa using (Real.exp_pos _).le) (by simp)).2.1
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = Real.exp (-y) := ⟨_, rfl⟩
  have r0 : 0 < ρ := hρ ▸ Real.exp_pos _
  rw [← hρ] at tm gp
  have r1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; linarith
  obtain ⟨Y, hY⟩ : ∃ Y, Y = 1 / y := ⟨_, rfl⟩
  have Y1 : 1 ≤ Y := by rw [hY, le_div_iff₀ hy]; linarith
  have e2 : 2 / y = 2 * Y := by rw [hY]; ring
  rw [e2] at gp
  rw [← hY] at hW hw
  -- the sum of `(m + 1)² ρᵐ`
  have nρ : ‖ρ‖ < 1 := by rwa [Real.norm_of_nonneg r0.le]
  have sq1 : HasSum (fun m : ℕ => ((m + 2).choose 2 : ℝ) * ρ ^ m) (1 / (1 - ρ) ^ (2 + 1)) :=
    hasSum_choose_mul_geometric_of_norm_lt_one 2 nρ
  have sq2 : HasSum (fun m : ℕ => 2 * (((m + 2).choose 2 : ℝ) * ρ ^ m)) (2 * (1 / (1 - ρ) ^ 3)) := sq1.mul_left 2
  have ch : ∀ m : ℕ, ((m : ℝ) + 1) ^ 2 ≤ 2 * ((m + 2).choose 2 : ℕ) := fun m => by
    rw [Nat.cast_choose_two]; push_cast; nlinarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  have bd : HasSum (fun m : ℕ => T * (38 * Y ^ 2) * (2 * (((m + 2).choose 2 : ℝ) * ρ ^ m)))
      (T * (38 * Y ^ 2) * (2 * (1 / (1 - ρ) ^ 3))) := sq2.mul_left _
  refine (tsum_of_norm_bounded bd fun m => ?_).trans ?_
  · rw [← mul_assoc, norm_mul]
    calc _ ≤ T * ρ ^ m * (38 * Y ^ 2 * ((m : ℝ) + 1) ^ 2) := mul_le_mul (tm m) (hw m) (norm_nonneg _) (by positivity)
      _ ≤ T * ρ ^ m * (38 * Y ^ 2 * (2 * ((m + 2).choose 2 : ℕ))) := by gcongr; exact ch m
      _ = _ := by ring
  · have i0 : 0 ≤ (1 - ρ)⁻¹ := inv_nonneg.2 (by linarith)
    rw [one_div, ← inv_pow]
    calc _ ≤ T * (38 * Y ^ 2) * (2 * (2 * Y) ^ 3) := by gcongr
      _ = W := by rw [hW]; ring

end QOU.QCalculus.FiveTwoResurgence
