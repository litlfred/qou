import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The loss factor is of exponential type

One step of the chain in `FigureEightResurgence.lean`.

Constants and powers of `1/y` are absorbed by `e^{C/y}` for `y ≤ 1`.

Archimedean step: T3 serK_exp
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- A power of the loss factor is at most `e^{C/y}`. -/
theorem serK_exp : ∃ C : ℝ, 0 < C ∧ ∀ y : ℝ, 0 < y → y ≤ 1 → 13 * (1 + serK y) ^ 3 / y ≤ Real.exp (C / y) := by
  obtain ⟨Z, hZ⟩ : ∃ Z, Z = ∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ 2 := ⟨_, rfl⟩
  have Z0 : 0 ≤ Z := hZ ▸ tsum_nonneg fun n => by positivity
  refine ⟨13 + 3 * (102 + (2 * Z + 1)) + 1, by positivity, fun y y0 y1 => ?_⟩
  have cst : ∀ c : ℝ, 0 ≤ c → c ≤ Real.exp (c / y) := fun c hc => by
    have : c ≤ c / y := le_div_self hc y0 y1
    linarith [Real.add_one_le_exp (c / y)]
  have y3 : 1 / y ^ 3 ≤ 6 * Real.exp (1 / y) := by
    have := Real.pow_div_factorial_le_exp (1 / y) (by positivity) 3
    norm_num [Nat.factorial] at this ⊢
    linarith
  have E1 : 1 ≤ Real.exp ((2 * Z + 1) / y) := Real.one_le_exp (by positivity)
  have k : 1 + serK y ≤ 102 * Real.exp ((2 * Z + 1) / y) := by
    have e : serK y = 16 * Real.exp (2 * Z / y) * (1 / y ^ 3) := by
      rw [serK, ← hZ, ← Real.exp_nat_mul]; push_cast; ring_nf
    have : serK y ≤ 16 * Real.exp (2 * Z / y) * (6 * Real.exp (1 / y)) := by rw [e]; gcongr
    have e2 : Real.exp ((2 * Z + 1) / y) = Real.exp (2 * Z / y) * Real.exp (1 / y) := by
      rw [← Real.exp_add]; ring_nf
    nlinarith
  have k2 : 1 + serK y ≤ Real.exp ((102 + (2 * Z + 1)) / y) := by
    refine k.trans ?_
    rw [show (102 + (2 * Z + 1)) / y = 102 / y + (2 * Z + 1) / y by ring, Real.exp_add]
    exact mul_le_mul_of_nonneg_right (cst 102 (by norm_num)) (Real.exp_pos _).le
  have s0 : 0 ≤ serK y := by unfold serK; positivity
  have k3 : 1 / y ≤ Real.exp (1 / y) := by linarith [Real.add_one_le_exp (1 / y)]
  calc 13 * (1 + serK y) ^ 3 / y = 13 * (1 + serK y) ^ 3 * (1 / y) := by ring
    _ ≤ Real.exp (13 / y) * Real.exp ((102 + (2 * Z + 1)) / y) ^ 3 * Real.exp (1 / y) := by
        gcongr; exact cst _ (by norm_num)
    _ = _ := by rw [← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]; push_cast; ring_nf

end QOU.QCalculus.FigureEightResurgence
