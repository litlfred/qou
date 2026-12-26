/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CauchyExtension.IsBoundedExtContinuousAt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `IsBoundedExt.differentiableAt`

A bounded analytic extension across the real points of a disc is given by Cauchy's integral, so it depends continuously and analytically on the parameters.

Archimedean step: T3 `IsBoundedExt.differentiableAt`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] {G g : E → ℂ → ℂ} {τ₀ : ℂ} {d M : ℝ}

/-- The extension is differentiable along every curve on which `G` is, off the real axis. -/
theorem IsBoundedExt.differentiableAt (h0 : τ₀.im = 0) (hd : 0 < d) {X : ℂ → E} {T : ℂ → ℂ} {s₀ : ℂ}
    (hG : ∀ᶠ s in 𝓝 s₀, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → DifferentiableAt ℂ (fun s => G (X s) τ) s)
    (h : ∀ᶠ s in 𝓝 s₀, IsBoundedExt G g τ₀ d M (X s)) (hT : ∀ᶠ s in 𝓝 s₀, DifferentiableAt ℂ T s) (hτ : T s₀ ∈ ball τ₀ d) :
    DifferentiableAt ℂ (fun s => g (X s) (T s)) s₀ := by
  obtain ⟨η, hη, hηd⟩ : ∃ η > 0, dist (T s₀) τ₀ < d - η := ⟨(d - dist (T s₀) τ₀) / 2, by linarith [mem_ball.1 hτ], by linarith [mem_ball.1 hτ]⟩
  have hU2 : ∀ᶠ s in 𝓝 s₀, dist (T s) τ₀ < d - η :=
    hT.self_of_nhds.continuousAt.eventually ((isOpen_lt (by fun_prop : Continuous fun t : ℂ => dist t τ₀) continuous_const).mem_nhds hηd)
  obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (hG.and (h.and (hT.and hU2)))
  have e : (fun s => g (X s) (T s)) =ᶠ[𝓝 s₀] fun s => (2 * Real.pi * I)⁻¹ * ∫ θ in (0:ℝ)..2 * Real.pi,
      deriv (circleMap τ₀ d) θ * ((circleMap τ₀ d θ - T s)⁻¹ * (if (circleMap τ₀ d θ).im = 0 then 0 else G (X s) (circleMap τ₀ d θ))) := by
    filter_upwards [ball_mem_nhds s₀ hr] with s hs
    obtain ⟨-, h1, -, h3⟩ := hU s hs
    rw [h1.cauchy (mem_ball.2 (by linarith))]
    congr 1
    refine intervalIntegral.integral_congr_ae ((ae_im_ne_zero h0 hd).mono fun θ hθ _ => ?_)
    rw [if_neg hθ, h1.2.2 _ (circleMap_mem_closedBall _ hd.le θ) hθ]
  refine DifferentiableAt.congr_of_eventuallyEq ?_ e
  refine (differentiableAt_const _).mul ?_
  have hsp : ∀ θ, circleMap τ₀ d θ ∈ sphere τ₀ d := circleMap_mem_sphere _ hd.le
  have hsc : ∀ θ, circleMap τ₀ d θ ∈ closedBall τ₀ d := fun θ => sphere_subset_closedBall (hsp θ)
  simp only [intervalIntegral.integral_of_le Real.two_pi_pos.le]
  have hM : 0 ≤ M := (norm_nonneg _).trans ((hU s₀ (mem_ball_self hr)).2.1.2.1 _ (hsc 0))
  refine differentiableAt_integral_of_dominated (g := fun _ => d * (η⁻¹ * M)) hr (fun s hs => ?_) (fun θ s hs => ?_) (fun s hs θ => ?_)
    (integrable_const _)
  · obtain ⟨-, h1, -, h3⟩ := hU s hs
    have c1 : Continuous fun θ => g (X s) (circleMap τ₀ d θ) :=
      h1.1.continuousOn_ball.comp_continuous (continuous_circleMap _ _) hsc
    have c2 : Continuous fun θ => (circleMap τ₀ d θ - T s)⁻¹ :=
      ((continuous_circleMap _ _).sub continuous_const).inv₀ fun θ => (inv_sub_le (hsp θ) hη h3.le).1
    have c3 : Continuous fun θ => deriv (circleMap τ₀ d) θ := by
      simp only [deriv_circleMap]; exact (continuous_circleMap _ _).mul continuous_const
    refine (c3.fun_mul (c2.fun_mul c1)).aestronglyMeasurable.congr ((ae_restrict_of_ae (ae_im_ne_zero h0 hd)).mono fun θ hθ => ?_)
    simp only [if_neg hθ, h1.2.2 _ (hsc θ) hθ]
  · obtain ⟨h4, h1, h5, h3⟩ := hU s hs
    refine DifferentiableAt.differentiableWithinAt ((differentiableAt_const _).mul (DifferentiableAt.mul ?_ ?_))
    · exact DifferentiableAt.inv ((differentiableAt_const _).sub h5) (inv_sub_le (hsp θ) hη h3.le).1
    · by_cases hθ : (circleMap τ₀ d θ).im = 0
      · simp [hθ]
      · simp only [if_neg hθ]; exact h4 _ (hsc θ) hθ
  · obtain ⟨-, h1, -, h3⟩ := hU s hs
    rw [norm_mul, norm_mul, deriv_circleMap]
    have h2 := (inv_sub_le (hsp θ) hη h3.le).2
    have h6 : ‖(if (circleMap τ₀ d θ).im = 0 then 0 else G (X s) (circleMap τ₀ d θ))‖ ≤ M := by
      split_ifs with hθ
      · simpa using hM
      · rw [← h1.2.2 _ (hsc θ) hθ]; exact h1.2.1 _ (hsc θ)
    have h7 : ‖circleMap 0 d θ * I‖ = d := by simp [abs_of_pos hd]
    rw [h7]
    exact mul_le_mul_of_nonneg_left (mul_le_mul h2 h6 (norm_nonneg _) (by positivity)) hd.le

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
