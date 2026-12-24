import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.TenMulExpLt

/-!
# `GaroufalidisWheelerStateTheorem`, step 2 of 7: `lineState_tail`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 lineState_tail
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- The decay of the integral over the left line, along `ζ + k(b⁻¹ − b)`. -/
theorem lineState_tail {b : ℂ} (hb : NearI b) (ζ : ℂ) :
    Tendsto (fun k : ℕ => (10 : ℂ) ^ k * lineState (-(b.re / 2)) b (ζ + k * (b⁻¹ - b))) atTop
      (𝓝 0) := by
  obtain ⟨h1, h2, h3, h4⟩ := hb
  have hinv : b⁻¹ - b = -(2 * b.im * I) := by
    have hn : normSq b = 1 := by rw [normSq_apply]; linarith
    rw [inv_def, hn]
    apply Complex.ext <;> simp
    ring
  set ρ := Real.exp (-(2 * Real.pi * (b.re * b.im)))
  have hρ : 10 * ρ < 1 := ten_mul_exp_lt h4
  set M := ∫ y : ℝ, ‖stateKernel b ζ ((-(b.re / 2) : ℝ) + y * I)‖
  have bd : ∀ k : ℕ, ‖lineState (-(b.re / 2)) b (ζ + k * (b⁻¹ - b))‖ ≤ M * ρ ^ k := by
    intro k
    refine (norm_integral_le_integral_norm _).trans_eq ?_
    rw [← integral_mul_const]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have : stateKernel b (ζ + k * (b⁻¹ - b)) ((-(b.re / 2) : ℝ) + y * I) =
        stateKernel b ζ ((-(b.re / 2) : ℝ) + y * I) *
          exp (k * (2 * Real.pi * I * (b⁻¹ - b) * ((-(b.re / 2) : ℝ) + y * I))) := by
      unfold stateKernel
      rw [mul_assoc _ (exp (2 * Real.pi * I * ζ * _)), ← exp_add]
      congr 2; ring
    dsimp only
    rw [this, norm_mul, exp_nat_mul, norm_pow, norm_exp, hinv]
    congr 3
    simp
    ring
  have ρ0 : 0 < ρ := Real.exp_pos _
  have t : Tendsto (fun k : ℕ => M * (10 * ρ) ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hρ).const_mul M
  refine squeeze_zero_norm (fun k => ?_) t
  rw [norm_mul, norm_pow, mul_pow]
  have h10 : ‖(10 : ℂ)‖ = 10 := by simp
  rw [h10]
  calc _ ≤ 10 ^ k * (M * ρ ^ k) := mul_le_mul_of_nonneg_left (bd k) (by positivity)
    _ = _ := by ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
