import QOU.Transcendental.QCalculus.FigureEightResurgence.NormKernelLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.SaddlePointwise
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralTwoThirds

/-!
# The integrand on the line through the saddle

One step of the chain in `FigureEightResurgence.lean`.

On this line the largest value is at `y = 0`, where the exponent is `−V/(2πb²)`. Away from `y = 0` the
factor `1 − cos ωs` on a short interval gives decay, at a rate that does not depend on `b`.

Archimedean step: T3 kernel_saddle_line
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The line through the saddle: `|e^{…}| ≤ 2 e^{−V/(2πb²)} e^{−|y|/15}`. -/
theorem kernel_saddle_line {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1) (y : ℝ) {w : ℂ}
    (hw : 2 * b * w = 1 + b ^ 2 - 2 / 3 + (2 * b * y : ℝ) * I) :
    ‖nrm b * Complex.Faddeev.stateKernel b 0 w‖ ≤
      2 * Real.exp (-(volR / b ^ 2)) * Real.exp (-(|y| / 15)) := by
  have hτ : 0 < b ^ 2 := by positivity
  have hτ1 : b ^ 2 ≤ 1 := pow_le_one₀ hb.le hb1
  -- a window `0 < s ≤ m` on which `ωs` stays small, for `ω = 2by`: take `m = 1` or `m = 1/|ω|`
  obtain ⟨m, hm0, hm1, hm2, hm3⟩ : ∃ m : ℝ, 0 < m ∧ m ≤ 1 ∧ |2 * b * y| * m ≤ 1 ∧
      b ^ 2 * (2 * |y| - 1) ≤ (2 * b * y) ^ 2 * m := by
    have hωy : |2 * b * y| = 2 * b * |y| := by rw [abs_mul, abs_of_pos (by positivity)]
    have hω2 : (2 * b * y) ^ 2 = |2 * b * y| ^ 2 := (sq_abs _).symm
    rcases le_total |2 * b * y| 1 with h | h
    · refine ⟨1, one_pos, le_rfl, by linarith, ?_⟩
      rw [mul_one, hω2, hωy, show (2 * b * |y|) ^ 2 = b ^ 2 * (4 * |y| ^ 2) by ring]
      exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (2 * |y| - 1 / 2)]) (sq_nonneg b)
    · have h0 : 0 < |2 * b * y| := by linarith
      refine ⟨|2 * b * y|⁻¹, by positivity, inv_le_one_of_one_le₀ h, (mul_inv_cancel₀ h0.ne').le, ?_⟩
      rw [hω2, sq |2 * b * y|, mul_assoc, mul_inv_cancel₀ h0.ne', mul_one, hωy]
      have : b * (b * |y|) ≤ 1 * (b * |y|) := by gcongr
      nlinarith [sq_nonneg b]
  generalize 2 * b * y = ω at *
  obtain ⟨i1, v1⟩ := integral_two_thirds
  obtain ⟨c, hc⟩ : ∃ c, c = ω ^ 2 / (30 * b ^ 2) := ⟨_, rfl⟩
  have pt := fun s (hs : 0 < s) => saddle_pointwise (ω := ω) hτ hτ1 hs hm1 hm2 hc
  generalize hf : (fun s : ℝ => (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2) = f at i1 v1
  replace pt : ∀ s : ℝ, 0 < s → -(2 / 3) / (b ^ 2 * s ^ 2) - Real.sinh (-(2 / 3) * s) * Real.cos (ω * s) /
      (s * Real.sinh (b ^ 2 * s) * Real.sinh s) ≤ -((1 / b ^ 2) * f s) - (Ioc 0 m).indicator (fun _ => c) s :=
    fun s hs => by rw [← hf]; exact pt s hs
  clear hf
  have im : IntegrableOn (fun s : ℝ => (Ioc 0 m).indicator (fun _ => c) s) (Ioi 0) :=
    ((integrable_indicator_iff measurableSet_Ioc).2 (integrableOn_const (by simp))).integrableOn
  have key := norm_kernel_le hb (y := -(2 / 3)) (ω := ω) (w := w) (by rw [abs_neg, abs_of_pos] <;> linarith)
    (by rw [hw]; push_cast; ring) ((i1.const_mul _).neg.sub im) pt
  refine key.trans ?_
  have e1 : ∫ s in Ioi (0 : ℝ), (Ioc 0 m).indicator (fun _ => c) s = m * c := by
    rw [setIntegral_indicator measurableSet_Ioc, inter_eq_right.2 fun s hs => hs.1, setIntegral_const]
    simp [hm0.le]
  have e0 : ∫ s in Ioi (0 : ℝ), (-((1 / b ^ 2) * f s) - (Ioc 0 m).indicator (fun _ => c) s) =
      -(1 / b ^ 2 * volR) - m * c := by
    refine (integral_sub (f := fun s => -((1 / b ^ 2) * f s)) (i1.const_mul _).neg im).trans ?_
    rw [integral_neg, integral_const_mul, v1, e1]
  have e2 : |y| / 15 - 1 / 30 ≤ m * c := by
    rw [hc, ← mul_div_assoc, le_div_iff₀ (by positivity)]
    nlinarith
  have e3 : Real.exp (1 / 30) ≤ 2 := by
    refine (Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans (by norm_num)
  calc _ ≤ Real.exp (1 / 30 + (-(volR / b ^ 2) + -(|y| / 15))) := by
        refine Real.exp_le_exp.2 (e0.le.trans ?_)
        rw [one_div_mul_eq_div]; linarith
    _ = Real.exp (1 / 30) * (Real.exp (-(volR / b ^ 2)) * Real.exp (-(|y| / 15))) := by
        rw [Real.exp_add, Real.exp_add]
    _ ≤ 2 * (Real.exp (-(volR / b ^ 2)) * Real.exp (-(|y| / 15))) := by gcongr
    _ = _ := (mul_assoc _ _ _).symm

end QOU.QCalculus.FigureEightResurgence
