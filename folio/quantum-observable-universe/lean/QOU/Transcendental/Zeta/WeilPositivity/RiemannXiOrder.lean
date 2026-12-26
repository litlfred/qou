import QOU.Transcendental.Zeta.WeilPositivity.CompletedZetaBound
import QOU.Transcendental.Zeta.WeilPositivity.DifferentiableRiemannXi
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `ξ` has order at most two

The functional equation reduces the bound to `Re s ≥ 0`, where `Λ₀` is the Mellin transform of a
kernel that decays exponentially. The exact order is `1`; the bound `2` is what the convergence of
sums over the zeros needs.

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 riemannXi_order
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

/-- **Riemann's `ξ` is an entire function of order at most `2`.** -/
theorem riemannXi_order : HadamardFactorization.IsEntireOfOrderLE riemannXi 2 := by
  obtain ⟨A, C, hC, hA, h⟩ := completedZeta₀_bound
  have h' : ∀ s : ℂ, ‖completedRiemannZeta₀ s‖ ≤ A * Real.exp (2 * C) * Real.exp (2 * C * ‖s‖ ^ 2) := by
    intro s
    rcases le_total 0 s.re with hs | hs
    · refine (h s hs).trans ?_
      rw [mul_assoc, ← Real.exp_add]
      gcongr
      nlinarith [sq_nonneg ‖s‖]
    · rw [← completedRiemannZeta₀_one_sub]
      refine (h (1 - s) (by simp; linarith)).trans ?_
      rw [mul_assoc, ← Real.exp_add]
      gcongr
      have h1 : ‖1 - s‖ ≤ 1 + ‖s‖ := by simpa using norm_sub_le (1 : ℂ) s
      have h2 : ‖1 - s‖ ^ 2 ≤ 2 + 2 * ‖s‖ ^ 2 := by
        nlinarith [sq_nonneg (1 - ‖s‖), norm_nonneg s, norm_nonneg (1 - s)]
      nlinarith
  refine ⟨differentiable_riemannXi, A * Real.exp (2 * C) + 1, 2 * C + 1, by positivity, fun s => ?_⟩
  have h1 : ‖s * (s - 1)‖ ≤ 2 * Real.exp (‖s‖ ^ 2) := by
    have h2 : ‖s - 1‖ ≤ ‖s‖ + 1 := by simpa using norm_sub_le s (1 : ℂ)
    have h3 := Real.add_one_le_exp (‖s‖ ^ 2)
    rw [norm_mul]
    nlinarith [norm_nonneg s, sq_nonneg (‖s‖ - 1), mul_le_mul_of_nonneg_left h2 (norm_nonneg s)]
  have he : (1 : ℝ) ≤ Real.exp ((2 * C + 1) * ‖s‖ ^ 2) := Real.one_le_exp (by positivity)
  have h5 : ‖s * (s - 1) * completedRiemannZeta₀ s‖
      ≤ 2 * (A * Real.exp (2 * C)) * Real.exp ((2 * C + 1) * ‖s‖ ^ 2) := by
    rw [norm_mul]
    calc _ ≤ 2 * Real.exp (‖s‖ ^ 2) * (A * Real.exp (2 * C) * Real.exp (2 * C * ‖s‖ ^ 2)) := by
          gcongr; exact h' s
      _ = 2 * (A * Real.exp (2 * C)) * (Real.exp (2 * C * ‖s‖ ^ 2) * Real.exp (‖s‖ ^ 2)) := by ring
      _ = _ := by rw [← Real.exp_add]; ring_nf
  rw [Real.rpow_two, riemannXi, norm_div]
  have h6 := norm_add_le (s * (s - 1) * completedRiemannZeta₀ s) 1
  rw [norm_one] at h6
  rw [Complex.norm_two, div_le_iff₀ two_pos]
  nlinarith

end QOU.Transcendental.Zeta.Weil
