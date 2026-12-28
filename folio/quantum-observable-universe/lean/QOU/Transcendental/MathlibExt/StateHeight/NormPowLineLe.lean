import QOU.Transcendental.MathlibExt.StateHeight.ActionLine
import QOU.Transcendental.MathlibExt.StateHeight.NormPowKernelLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelLe

/-!
# The size of a state integral on the line through a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_powLine_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The state integral of a power of Faddeev's function over the line through a critical point `z₀` of the action**,
`−1 < Re z₀ < 0`, is at most a multiple of `e^{Re action(z₀)/b²}` for `0 < b ≤ 1`. -/
theorem norm_powLine_le {A D : ℕ} (hAD : 0 < A + D) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) : ∃ C : ℝ, ∀ b : ℝ, 0 < b → b ≤ 1 →
      ‖powLine A D ((1 + b ^ 2 + z₀.re) / (2 * b)) b (m / b)‖ ≤ C * Real.exp ((action A D m z₀).re / b ^ 2) := by
  obtain ⟨κ, κ0, hκ⟩ := action_line hAD h1 h2 crit
  obtain ⟨T, hT⟩ : ∃ T, T = ‖tan (Real.pi * (|z₀.re| : ℝ) / 2)‖ := ⟨_, rfl⟩
  obtain ⟨g, hg⟩ : ∃ g : ℝ → ℝ, ∀ y, g y = Real.exp ((A + D) / 2 * T + κ) * Real.exp (-(2 * κ * |y|)) := ⟨_, fun _ => rfl⟩
  have ig : Integrable g := by
    rw [funext hg]
    exact (RamanujanMaster.integrable_exp_neg_mul_abs (by positivity)).const_mul _
  refine ⟨∫ y, g y, fun b hb hb1 => ?_⟩
  have T0 : 0 ≤ T := hT ▸ norm_nonneg _
  rw [powLine, ← integral_mul_const, ← integral_sub_right_eq_self _ (-(z₀.im / (2 * b)))]
  refine norm_integral_le_of_norm_le (ig.mul_const _) (Eventually.of_forall fun y => ?_)
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have re : (z₀ + ((2 * b * y : ℝ) : ℂ) * I).re = z₀.re := by simp
  have k := norm_powKernel_le A D m hb (z := z₀ + ((2 * b * y : ℝ) : ℂ) * I)
    (w := (((1 + b ^ 2 + z₀.re) / (2 * b) : ℝ) : ℂ) + ((y - -(z₀.im / (2 * b)) : ℝ) : ℂ) * I)
    (by rw [re, abs_lt]; exact ⟨h1, by linarith⟩) (by
      conv_rhs => rw [← re_add_im z₀]
      push_cast; field_simp; ring)
  rw [re, ← hT] at k
  refine k.trans ?_
  rw [hg, ← Real.exp_add, ← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  have a := hκ (2 * b * y)
  have q : 2 * |y| - 1 ≤ min ((2 * b * y) ^ 2) |2 * b * y| / b ^ 2 := by
    rw [le_div_iff₀ (by positivity)]
    have y0 := abs_nonneg y
    have b2 : b ^ 2 ≤ b := by nlinarith
    refine le_min ?_ ?_
    · rw [mul_pow, mul_pow, ← sq_abs y]
      nlinarith [mul_nonneg (sq_nonneg b) (add_nonneg (sq_nonneg (2 * |y| - 1)) (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) y0))]
    · rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * b)]
      nlinarith [mul_le_mul_of_nonneg_right b2 y0, sq_nonneg b]
  have a' : (action A D m (z₀ + ((2 * b * y : ℝ) : ℂ) * I)).re / b ^ 2 ≤
      (action A D m z₀).re / b ^ 2 - κ * (min ((2 * b * y) ^ 2) |2 * b * y| / b ^ 2) := by
    rw [mul_div_assoc', ← sub_div]
    gcongr
  have q' := mul_le_mul_of_nonneg_left q κ0.le
  have t' : (A + D : ℝ) / 2 * (b ^ 2 * T) ≤ (A + D) / 2 * T := by
    have : b ^ 2 * T ≤ 1 * T := mul_le_mul_of_nonneg_right (by nlinarith) T0
    rw [one_mul] at this
    exact mul_le_mul_of_nonneg_left this (by positivity)
  linarith

end Complex.StateHeight
