import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs

/-!
# The decay of the integral along the antidiagonal

One step of `PowerStateIntegral.lean`.

For `|b| = 1` the difference `b⁻¹ − b` is purely imaginary, so the integrand gains a fixed factor on the whole line.

Archimedean step: T3 powLine_tail
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerFigureEight (NearI)

/-- The decay of the integral over the left line, along `ζ + k(b⁻¹ − b)`. -/
theorem powLine_tail (A D : ℕ) {b : ℂ} (hb : NearI b) (ζ : ℂ) :
    Tendsto (fun k : ℕ => (20 : ℝ) ^ k * ‖powLine A D (-(3 / 4 * b.re)) b (ζ + k * (b⁻¹ - b))‖) atTop (𝓝 0) := by
  obtain ⟨h1, h2, h3, h4⟩ := hb
  have hinv : b⁻¹ - b = -(2 * b.im * I) := by
    have hn : normSq b = 1 := by rw [normSq_apply]; linarith
    rw [inv_def, hn]
    apply Complex.ext <;> simp
    ring
  set ρ := Real.exp (-(3 * Real.pi * (b.re * b.im)))
  have ρ0 : 0 < ρ := Real.exp_pos _
  have hρ : 20 * ρ < 1 := by
    have e3 : 20 < Real.exp 3 := by
      have h := Real.exp_one_gt_d9
      have : Real.exp 3 = Real.exp 1 ^ 3 := by rw [← Real.exp_nat_mul]; norm_num
      rw [this]
      calc (20 : ℝ) < 2.7182818283 ^ 3 := by norm_num
        _ ≤ _ := pow_le_pow_left₀ (by norm_num) h.le 3
    have : ρ ≤ (Real.exp 3)⁻¹ := by
      rw [← Real.exp_neg]
      refine Real.exp_le_exp.2 ?_
      have := Real.pi_gt_three
      nlinarith
    calc 20 * ρ ≤ 20 * (Real.exp 3)⁻¹ := by gcongr
      _ < 1 := by rw [← div_eq_mul_inv, div_lt_one (Real.exp_pos _)]; exact e3
  set M := ∫ y : ℝ, ‖powKernel A D b ζ ((-(3 / 4 * b.re) : ℝ) + y * I)‖
  have bd : ∀ k : ℕ, ‖powLine A D (-(3 / 4 * b.re)) b (ζ + k * (b⁻¹ - b))‖ ≤ M * ρ ^ k := by
    intro k
    refine (norm_integral_le_integral_norm _).trans_eq ?_
    rw [← integral_mul_const]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have : powKernel A D b (ζ + k * (b⁻¹ - b)) ((-(3 / 4 * b.re) : ℝ) + y * I) =
        powKernel A D b ζ ((-(3 / 4 * b.re) : ℝ) + y * I) *
          exp (k * (2 * Real.pi * I * (b⁻¹ - b) * ((-(3 / 4 * b.re) : ℝ) + y * I))) := by
      unfold powKernel
      rw [mul_assoc _ (exp (2 * Real.pi * I * ζ * _)), ← exp_add]
      congr 2; ring
    dsimp only
    rw [this, norm_mul, exp_nat_mul, norm_pow, norm_exp, hinv]
    congr 3
    simp
    ring
  have t : Tendsto (fun k : ℕ => M * (20 * ρ) ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hρ).const_mul M
  refine squeeze_zero (fun k => by positivity) (fun k => ?_) t
  rw [mul_pow]
  calc _ ≤ 20 ^ k * (M * ρ ^ k) := mul_le_mul_of_nonneg_left (bd k) (by positivity)
    _ = _ := by ring

end Complex.Faddeev
