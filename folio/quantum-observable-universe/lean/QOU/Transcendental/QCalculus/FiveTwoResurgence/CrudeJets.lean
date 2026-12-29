import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeLam
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeSum
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Crude bounds for the three Taylor coefficients

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 crude_jets
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev

/-- The three Taylor coefficients are bounded by the same `W`. -/
theorem crude_jets {a : ℕ} (ha : a ≠ 0) (ha2 : a ≤ 2) {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) {q X : ℂ}
    (hq : ‖q‖ ≤ Real.exp (-y)) (hX : ‖X‖ * ‖q‖ ≤ 1) {T W : ℝ}
    (T0 : 0 < T) (tm : ∀ m, ‖X ^ m * resCoef a q 1 m‖ ≤ T * Real.exp (-y) ^ m) (hW : W = 608 * T * (1 / y) ^ 5) :
    ‖jetZero a q X‖ ≤ W ∧ ‖jetOne a q X‖ ≤ W ∧ ‖jetTwo a q X‖ ≤ W := by
  have hq0 := hq
  have hW0 := hW
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = Real.exp (-y) := ⟨_, rfl⟩
  have r0 : 0 < ρ := hρ ▸ Real.exp_pos _
  rw [← hρ] at hq
  have r1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; linarith
  have q1 : ‖q‖ ≤ 1 := hq.trans r1.le
  have n0 := norm_nonneg q
  obtain ⟨Y, hY⟩ : ∃ Y, Y = 1 / y := ⟨_, rfl⟩
  have Y1 : 1 ≤ Y := by rw [hY, le_div_iff₀ hy]; linarith
  rw [← hY] at hW
  obtain ⟨l1, l2, L1, L2⟩ := crude_lam ha hy hy1 hq0 hX
  rw [← hY] at l1 l2 L1 L2
  have jet := crude_sum hy hy1 T0 tm hW0
  rw [← hY] at jet
  have a2 : (a : ℝ) ≤ 2 := by exact_mod_cast ha2
  have lg : ∀ m : ℕ, ‖resLog a q m‖ ≤ 8 * Y * m := fun m => by
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul, Complex.norm_natCast, Complex.norm_natCast, Complex.norm_ofNat]
    have := l1 m
    have m0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    nlinarith [mul_le_mul_of_nonneg_right a2 m0, mul_le_mul_of_nonneg_right Y1 m0]
  have Y2 : Y ≤ Y ^ 2 := by nlinarith
  have j0 : ‖jetZero a q X‖ ≤ W := by
    have := jet (fun _ => 1) fun m => by
      rw [norm_one]
      have : (1 : ℝ) ≤ ((m : ℝ) + 1) ^ 2 := by nlinarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
      nlinarith
    simp only [mul_one] at this; exact this
  have j1 : ‖jetOne a q X‖ ≤ W := jet _ fun m => (lg m).trans (by
    have m0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    have : (m : ℝ) ≤ ((m : ℝ) + 1) ^ 2 := by nlinarith
    calc 8 * Y * m ≤ 38 * Y ^ 2 * m := by gcongr; norm_num
      _ ≤ _ := by gcongr)
  have j2 : ‖jetTwo a q X‖ ≤ W := jet _ fun m => by
    have m0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
    rw [norm_div, Complex.norm_ofNat, div_le_iff₀ (by norm_num)]
    refine (norm_add_le _ _).trans ?_
    rw [norm_pow, norm_mul, Complex.norm_ofNat]
    have h1 := pow_le_pow_left₀ (norm_nonneg _) (lg m) 2
    have h2 := l2 m
    have p1 : 0 ≤ Y ^ 2 * m := by positivity
    have p2 : 0 ≤ Y ^ 2 * m ^ 2 := by positivity
    have p3 : 0 ≤ Y ^ 2 := by positivity
    nlinarith
  exact ⟨j0, j1, j2⟩

end QOU.QCalculus.FiveTwoResurgence
