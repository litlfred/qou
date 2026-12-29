import QOU.Transcendental.QCalculus.FigureEightResurgence.SeriesBound
import QOU.Transcendental.QCalculus.FigureEightResurgence.RealBound

/-!
# The series on the imaginary axis

One step of the chain in `FigureEightResurgence.lean`.

For `b² = it` the nomes are `e^{−2πt}` and `e^{−2π/t}`.

Archimedean step: T3 axis_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **On the imaginary axis `b² = it`** the two nomes are real. One is small, and the series in the other grow
like a power of `1/t`. -/
theorem axis_series : ∃ K : ℝ, 0 < K ∧ ∀ t : ℝ, 0 < t → t ≤ 1 →
    e (-1 / (t * I)) = (Real.exp (-(2 * Real.pi / t)) : ℂ) ∧ Real.exp (-(2 * Real.pi / t)) < 1 ∧
    ‖gA (e (t * I)) 1‖ ≤ 4 ∧ ‖gW (e (t * I))‖ ≤ 68 / t ^ 2 ∧
    ‖gA (e (-1 / (t * I))) 1 - 1‖ ≤ Real.exp (-(2 * Real.pi / t)) * K ∧
    ‖gA (e (-1 / (t * I))) (e (-1 / (t * I))) - 1‖ ≤ Real.exp (-(2 * Real.pi / t)) * K ∧
    ‖gB (e (-1 / (t * I))) 1‖ ≤ Real.exp (-(2 * Real.pi / t)) * K ∧
    ‖gB (e (-1 / (t * I))) (e (-1 / (t * I)))‖ ≤ Real.exp (-(2 * Real.pi / t)) * K ∧
    ‖E1 (e (-1 / (t * I))) - 1‖ ≤ Real.exp (-(2 * Real.pi / t)) * K := by
  refine ⟨serK 1, by unfold serK; positivity, fun t t0 t1 => ?_⟩
  have pi := Real.pi_gt_three
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
  have p : e (-1 / (t * I)) = (Real.exp (-(2 * Real.pi / t)) : ℂ) := by
    unfold e; rw [ofReal_exp]; congr 1; push_cast
    rw [show (-1 : ℂ) / (t * I) = I / t by field_simp; rw [I_sq]; ]
    linear_combination (2 * Real.pi / t : ℂ) * I_sq
  have q : e (t * I) = ((Real.exp (-(2 * Real.pi * t)) : ℝ) : ℂ) := by
    unfold e; rw [ofReal_exp]; congr 1; push_cast
    linear_combination (2 * Real.pi * t : ℂ) * I_sq
  have big : 1 ≤ 2 * Real.pi / t := by rw [one_le_div t0]; linarith
  have p1 : Real.exp (-(2 * Real.pi / t)) < 1 := Real.exp_lt_one_iff.2 (by linarith)
  have np : ‖(Real.exp (-(2 * Real.pi / t)) : ℂ)‖ = Real.exp (-(2 * Real.pi / t)) := by
    rw [norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  have p0 : (Real.exp (-(2 * Real.pi / t)) : ℂ) ≠ 0 := by exact_mod_cast (Real.exp_pos _).ne'
  have pe : ‖(Real.exp (-(2 * Real.pi / t)) : ℂ)‖ ≤ Real.exp (-1) := by
    rw [np]; exact Real.exp_le_exp.2 (by linarith)
  obtain ⟨b1, b2, b3⟩ := series_bound one_pos le_rfl p0 pe (x := 1) (by simp)
  obtain ⟨c1, c2, -⟩ := series_bound one_pos le_rfl p0 pe (by rw [np]; exact p1.le)
  have x0 : 0 < 2 * Real.pi * t := by positivity
  have q1 : Real.exp (-(2 * Real.pi * t)) < 1 := Real.exp_lt_one_iff.2 (by linarith)
  obtain ⟨a1, a2⟩ := real_bound (Real.exp_pos _) q1
  have gap : t / 2 ≤ 1 - Real.exp (-(2 * Real.pi * t)) := by
    have h : Real.exp (-(2 * Real.pi * t)) ≤ (1 + 2 * Real.pi * t)⁻¹ := by
      rw [Real.exp_neg]; exact inv_anti₀ (by positivity) (by linarith [Real.add_one_le_exp (2 * Real.pi * t)])
    have h2 : (1 + 2 * Real.pi * t)⁻¹ ≤ 1 - t / 2 := by
      rw [inv_le_iff_one_le_mul₀ (by positivity)]; nlinarith
    linarith
  rw [np] at b1 b2 b3 c1 c2
  rw [p, q]
  refine ⟨rfl, p1, a1, a2.trans ?_, b1, c1, b2, c2, b3⟩
  calc 17 / (1 - Real.exp (-(2 * Real.pi * t))) ^ 2 ≤ 17 / (t / 2) ^ 2 := by gcongr
    _ = _ := by field_simp; ring

end QOU.QCalculus.FigureEightResurgence
