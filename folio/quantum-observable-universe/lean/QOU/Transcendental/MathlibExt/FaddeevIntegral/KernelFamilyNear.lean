/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe

/-!
# A uniform exponential majorant near a point of the strip

Archimedean step: T3 `KernelFamily.near`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b b₀ w₀ : ℂ} {H : ℂ → ℝ → ℂ} {ρ : ℂ → ℝ}

/-- A uniform exponential majorant near a point of the strip. -/
theorem KernelFamily.near (F : KernelFamily H ρ b₀) (c : ℝ) (h0 : 0 < w₀.re) (h1 : w₀.re < ρ b₀) :
    ∃ ε > 0, ∃ C, ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), Continuous (H p.2) ∧
      (∀ x, DifferentiableAt ℂ (fun b => H b x) p.2) ∧
      ∀ x, ‖exp (p.1 * contour c x) * H p.2 x‖ ≤ C * Real.exp (-(ε * |x|)) := by
  obtain ⟨κ, hκ, hb⟩ := F.bound
  set ε := min w₀.re (ρ b₀ - w₀.re) / 2 with hε
  have hm : 0 < min w₀.re (ρ b₀ - w₀.re) := lt_min h0 (by linarith)
  have hε1 : ε < w₀.re := by have := min_le_left w₀.re (ρ b₀ - w₀.re); linarith
  have hε2 : ε < ρ b₀ - w₀.re := by have := min_le_right w₀.re (ρ b₀ - w₀.re); linarith
  have t1 : Tendsto (fun p : ℂ × ℂ => p.1) (𝓝 (w₀, b₀)) (𝓝 w₀) := continuous_fst.tendsto _
  have t2 : Tendsto (fun p : ℂ × ℂ => p.2) (𝓝 (w₀, b₀)) (𝓝 b₀) := continuous_snd.tendsto _
  refine ⟨ε, by positivity, κ * Real.exp (|w₀.im * c| + 1), ?_⟩
  have a1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), ε < p.1.re :=
    ((continuous_re.tendsto w₀).comp t1).eventually (lt_mem_nhds hε1)
  have a2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), ε < ρ p.2 - p.1.re :=
    ((F.rho.tendsto.comp t2).sub ((continuous_re.tendsto w₀).comp t1)).eventually (lt_mem_nhds hε2)
  have a3 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), -(p.1.im * c) < |w₀.im * c| + 1 := by
    have : Tendsto (fun p : ℂ × ℂ => -(p.1.im * c)) (𝓝 (w₀, b₀)) (𝓝 (-(w₀.im * c))) :=
      (((continuous_im.tendsto w₀).comp t1).mul_const c).neg
    exact this.eventually (gt_mem_nhds (by linarith [neg_abs_le (w₀.im * c)]))
  filter_upwards [a1, a2, a3, t2.eventually hb, t2.eventually F.cont, t2.eventually F.diff]
    with p h1 h2 h3 h4 h5 h6
  refine ⟨h5, h6, fun x => (norm_integrand_le (h4 x).1 (h4 x).2 h1.le (by linarith) hκ).trans ?_⟩
  gcongr

end Complex.Faddeev
