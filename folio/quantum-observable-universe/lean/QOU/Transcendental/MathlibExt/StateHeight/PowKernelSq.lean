import QOU.Transcendental.MathlibExt.StateHeight.KernelHeight
import QOU.Transcendental.MathlibExt.StateHeight.Defs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The square of the integrand near zero

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 powKernel_sq
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence (nrm) in
open Complex.Faddeev in
/-- **The square of the integrand** is `e^{2 action(z)/b² + O(b²)}` times a number of absolute value `1` that does not depend on `z`. -/
theorem powKernel_sq (A D : ℕ) (m : ℝ) {μ R : ℝ} (μ0 : 0 < μ) (hR : 0 ≤ R) : ∃ C : ℝ, 0 ≤ C ∧ ∀ b : ℝ, 0 < b → ∀ z w : ℂ,
    |z.re| ≤ 1 - μ → ‖z‖ ≤ R → 2 * b * w = 1 + b ^ 2 + z → ∃ ε : ℂ, ‖ε‖ ≤ C * b ^ 2 ∧
      nrm b ^ (A + D) * powKernel A D b (m / b) w ^ 2 =
        exp (((Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) : ℝ) : ℂ) * I) *
          exp (2 * action A D m z / b ^ 2 + ε) := by
  obtain ⟨C, hC⟩ := kernel_height μ0 hR
  refine ⟨(A + D) * |C|, by positivity, fun b hb z w hz hn hw => ?_⟩
  obtain ⟨ε, h1, h2⟩ := hC b hb z w hz hn hw
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have w' : w = (1 + b ^ 2 + z) / (2 * b) := by rw [← hw]; field_simp
  refine ⟨(A + D) * ε, ?_, ?_⟩
  · rw [norm_mul, show ((A : ℂ) + D) = ((A + D : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_of_nonneg (by positivity), mul_assoc]
    have := le_abs_self C
    gcongr
    exact h1.trans (by gcongr)
  · have e : powKernel A D b (m / b) w ^ 2 = stateKernel b 0 w ^ (A + D) *
        exp (2 * ((-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z) / ((b ^ 2 : ℝ) : ℂ))) *
          exp (((Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) : ℝ) : ℂ) * I) := by
      have l : powKernel A D b (m / b) w ^ 2 = extension b w ^ (2 * (A + D)) *
          exp (2 * -(A * (Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w))) + 2 * (2 * Real.pi * I * (m / b) * w)) := by
        rw [powKernel]; simp only [exp_add, two_mul]; ring
      have r : stateKernel b 0 w ^ (A + D) = extension b w ^ (2 * (A + D)) *
          exp ((A + D) * -(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w))) := by
        rw [stateKernel, mul_zero, zero_mul, exp_zero, mul_one, mul_pow, ← pow_mul, ← exp_nat_mul, Nat.cast_add]
      rw [l, r, mul_assoc (extension b w ^ (2 * (A + D))), mul_assoc (extension b w ^ (2 * (A + D))), ← exp_add, ← exp_add]
      congr 2
      rw [w']; push_cast; field_simp; ring
    rw [e, ← mul_assoc, ← mul_assoc, ← mul_pow, h2, ← exp_nat_mul, ← exp_add, mul_comm]
    congr 2
    rw [action]; push_cast; ring

end Complex.StateHeight
