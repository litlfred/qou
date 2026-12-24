/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe

/-!
# The integral decays like `e^{-c Im w}`, uniformly in closed substrips

Archimedean step: T3 `KernelFamily.norm_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {w b₀ : ℂ} {H : ℂ → ℝ → ℂ} {ρ : ℂ → ℝ}

/-- The integral decays like `e^{-c Im w}`, uniformly in closed substrips. -/
theorem KernelFamily.norm_le (F : KernelFamily H ρ b₀) (c : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C, ∀ w : ℂ, ε ≤ w.re → w.re + ε ≤ ρ b₀ →
      ‖∫ x, exp (w * contour c x) * H b₀ x‖ ≤ C * Real.exp (-(w.im * c)) := by
  obtain ⟨κ, hκ, hb⟩ := F.bound
  have hb := hb.self_of_nhds
  refine ⟨κ * ∫ x : ℝ, Real.exp (-(ε * |x|)), fun w h1 h2 => ?_⟩
  refine (norm_integral_le_of_norm_le
    ((RamanujanMaster.integrable_exp_neg_mul_abs hε).const_mul (κ * Real.exp (-(w.im * c))))
    (Eventually.of_forall fun x => norm_integrand_le (hb x).1 (hb x).2 h1 h2 hκ)).trans (le_of_eq ?_)
  rw [integral_const_mul]; ring

end Complex.Faddeev
