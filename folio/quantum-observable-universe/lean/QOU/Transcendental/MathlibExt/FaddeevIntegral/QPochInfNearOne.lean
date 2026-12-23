/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousQPochInf
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulSmall

/-!
# The product tends to `1` upwards, uniformly in closed substrips

Archimedean step: T3 `qPochInf_near_one`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

variable {w : ℂ}

/-- The product tends to `1` upwards, uniformly in closed substrips. -/
theorem qPochInf_near_one {β q r : ℂ} (hβ : 0 < β.re) (hq : ‖q‖ < 1) (M : ℝ) : ∀ δ > (0:ℝ), ∀ ε > 0, ∃ Y : ℝ,
    ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ M → Y ≤ w.im → ‖qPochInf (r * expMul β w) q - 1‖ < ε := by
  intro δ hδ ε hε
  obtain ⟨η, hη, hηε⟩ := Metric.continuousAt_iff.1 ((continuous_qPochInf hq).continuousAt (x := 0)) ε hε
  obtain ⟨Y, hY⟩ := expMul_small hβ M (η := η / (‖r‖ + 1)) (by positivity)
  refine ⟨Y, fun w h0 h1 h2 => ?_⟩
  have h3 := hY w (by linarith) (by linarith) h2
  rw [lt_div_iff₀ (by positivity)] at h3
  have := @hηε (r * expMul β w) (by
    rw [dist_zero_right, norm_mul]; nlinarith [norm_nonneg (expMul β w), norm_nonneg r])
  rwa [show qPochInf 0 q = 1 by simp [qPochInf], dist_eq_norm] at this

end Complex.Faddeev
