import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound

/-!
# The integrand in a vertical strip

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 pow_strip_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The integrand decays like `e^{−2πA(Q/2 − x)y}` above the real axis and like `e^{−2πD(Q/2 − x)|y|}` below it**,
uniformly for `x` in a compact interval to the right of `0`. For `x > Q/2` this is a bound for the growth. -/
theorem pow_strip_bound (A D : ℕ) {b : ℝ} (hb : 0 < b) {x₀ x₁ : ℝ} (h0 : 0 < x₀) :
    ∃ K, 0 < K ∧ ∀ x y : ℝ, x₀ ≤ x → x ≤ x₁ →
      (0 ≤ y → ‖powKernel A D b 0 (x + y * I)‖ ≤ K * Real.exp (-(2 * Real.pi * (A * ((b + b⁻¹) / 2 - x)) * y))) ∧
      (y ≤ 0 → ‖powKernel A D b 0 (x + y * I)‖ ≤ K * Real.exp (2 * Real.pi * (D * ((b + b⁻¹) / 2 - x)) * y)) := by
  have Q : ((b : ℂ) + (b : ℂ)⁻¹) = ((b + b⁻¹ : ℝ) : ℂ) := by push_cast; rfl
  obtain ⟨C, hC, hE⟩ := extension_bound (b₀ := b) (by simpa using hb) (x₀ := x₀) (x₁ := x₁) h0
  replace hE := hE.self_of_nhds
  obtain ⟨g, hg⟩ : ∃ g : ℝ, g = ‖exp (Real.pi * I * ((b ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6))‖ := ⟨_, rfl⟩
  have g0 : 0 < g := hg ▸ norm_pos_iff.2 (exp_ne_zero _)
  -- the size of the Gaussian factor
  have G : ∀ x y : ℝ, ‖exp (Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + (b : ℂ)⁻¹) * (x + y * I)))‖ =
      Real.exp (2 * Real.pi * ((b + b⁻¹) / 2 - x) * y) := fun x y => by
    rw [norm_exp, Q, show (Real.pi * I * ((x + y * I : ℂ) ^ 2 - ((b + b⁻¹ : ℝ) : ℂ) * (x + y * I)) : ℂ) =
      ((2 * Real.pi * ((b + b⁻¹) / 2 - x) * y : ℝ) : ℂ) + ((Real.pi * (x ^ 2 - y ^ 2 - (b + b⁻¹) * x) : ℝ) : ℂ) * I by
        push_cast; linear_combination (2 * Real.pi * x * y - Real.pi * (b + (b : ℂ)⁻¹) * y + Real.pi * y ^ 2 * I) * I_sq,
      add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
  have K : ∀ x y : ℝ, ‖powKernel A D b 0 (x + y * I)‖ = ‖extension b (x + y * I)‖ ^ (A + D) *
      Real.exp (-(2 * Real.pi * (A * ((b + b⁻¹) / 2 - x)) * y)) := fun x y => by
    rw [powKernel, mul_zero, zero_mul, exp_zero, mul_one, norm_mul, norm_pow, exp_neg, exp_nat_mul, norm_inv, norm_pow, G,
      ← Real.exp_nat_mul, ← Real.exp_neg]
    congr 2; ring
  refine ⟨C ^ (A + D) * (1 + g) ^ (A + D), by positivity, fun x y x1 x2 => ?_⟩
  obtain ⟨e1, e2⟩ := hE (x + y * I) (by simpa using x1) (by simpa using x2)
  have o : 1 ≤ (1 + g) ^ (A + D) := one_le_pow₀ (by linarith)
  refine ⟨fun hy => ?_, fun hy => ?_⟩
  · rw [K]
    have h := e1 (by simpa using hy)
    gcongr
    calc _ ≤ C ^ (A + D) := by gcongr
      _ ≤ _ := le_mul_of_one_le_right (by positivity) o
  · rw [K]
    have h := e2 (by simpa using hy)
    have n : ‖gauss b (x + y * I)‖ = g * Real.exp (2 * Real.pi * ((b + b⁻¹) / 2 - x) * y) := by
      rw [← G x y, hg, ← norm_mul, ← exp_add, gauss]
      congr 2; ring
    rw [n] at h
    calc _ ≤ (C * (g * Real.exp (2 * Real.pi * ((b + b⁻¹) / 2 - x) * y))) ^ (A + D) *
          Real.exp (-(2 * Real.pi * (A * ((b + b⁻¹) / 2 - x)) * y)) := by gcongr
      _ = C ^ (A + D) * g ^ (A + D) * Real.exp (2 * Real.pi * (D * ((b + b⁻¹) / 2 - x)) * y) := by
          rw [mul_pow, mul_pow, ← Real.exp_nat_mul, ← mul_assoc, mul_assoc _ (Real.exp _), ← Real.exp_add]
          congr 2; push_cast; ring
      _ ≤ _ := by gcongr; linarith

end Complex.Faddeev
