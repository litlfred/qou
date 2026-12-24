/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CauchyExtension.InvSubLe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `IsBoundedExt.continuousAt`

A bounded analytic extension across the real points of a disc is given by Cauchy's integral, so it depends continuously and analytically on the parameters.

Archimedean step: T3 `IsBoundedExt.continuousAt`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] {G g : E → ℂ → ℂ} {τ₀ : ℂ} {d M : ℝ}

/-- The extension is jointly continuous. -/
theorem IsBoundedExt.continuousAt (h0 : τ₀.im = 0) (hd : 0 < d) {S : Set E} (hS : IsOpen S)
    (hG : ∀ x ∈ S, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → ContinuousAt (fun x => G x τ) x)
    (h : ∀ x ∈ S, IsBoundedExt G g τ₀ d M x) {x : E} (hx : x ∈ S) {τ : ℂ} (hτ : τ ∈ ball τ₀ d) :
    ContinuousAt (fun q : E × ℂ => g q.1 q.2) (x, τ) := by
  obtain ⟨η, hη, hηd⟩ : ∃ η > 0, dist τ τ₀ < d - η := ⟨(d - dist τ τ₀) / 2, by linarith [mem_ball.1 hτ], by linarith [mem_ball.1 hτ]⟩
  have hU : ∀ᶠ q : E × ℂ in 𝓝 (x, τ), q.1 ∈ S ∧ dist q.2 τ₀ < d - η :=
    prod_mem_nhds (hS.mem_nhds hx) (isOpen_ball.mem_nhds (mem_ball.2 hηd))
  have e : (fun q : E × ℂ => g q.1 q.2) =ᶠ[𝓝 (x, τ)] fun q => (2 * Real.pi * I)⁻¹ * ∫ θ in (0:ℝ)..2 * Real.pi,
      deriv (circleMap τ₀ d) θ * ((circleMap τ₀ d θ - q.2)⁻¹ * g q.1 (circleMap τ₀ d θ)) :=
    hU.mono fun q hq => (h q.1 hq.1).cauchy (mem_ball.2 (by linarith [hq.2]))
  refine ContinuousAt.congr ?_ e.symm
  refine continuousAt_const.mul ?_
  have hsp : ∀ θ, circleMap τ₀ d θ ∈ sphere τ₀ d := circleMap_mem_sphere _ hd.le
  have hsc : ∀ θ, circleMap τ₀ d θ ∈ closedBall τ₀ d := fun θ => sphere_subset_closedBall (hsp θ)
  have hc : ∀ q : E × ℂ, q.1 ∈ S ∧ dist q.2 τ₀ < d - η → Continuous fun θ : ℝ =>
      deriv (circleMap τ₀ d) θ * ((circleMap τ₀ d θ - q.2)⁻¹ * g q.1 (circleMap τ₀ d θ)) := fun q hq => by
    have c1 : Continuous fun θ => g q.1 (circleMap τ₀ d θ) :=
      (h q.1 hq.1).1.continuousOn_ball.comp_continuous (continuous_circleMap _ _) hsc
    have c2 : Continuous fun θ => (circleMap τ₀ d θ - q.2)⁻¹ :=
      ((continuous_circleMap _ _).sub continuous_const).inv₀ fun θ => (inv_sub_le (hsp θ) hη hq.2.le).1
    simp only [deriv_circleMap]
    exact ((continuous_circleMap _ _).mul continuous_const).mul (c2.mul c1)
  refine intervalIntegral.continuousAt_of_dominated_interval (F := fun (q : E × ℂ) θ =>
      deriv (circleMap τ₀ d) θ * ((circleMap τ₀ d θ - q.2)⁻¹ * g q.1 (circleMap τ₀ d θ))) (bound := fun _ => d * (η⁻¹ * M))
    (hU.mono fun q hq => (hc q hq).aestronglyMeasurable) (hU.mono fun q hq => Eventually.of_forall fun θ _ => ?_)
    intervalIntegrable_const ((ae_im_ne_zero h0 hd).mono fun θ hθ _ => ?_)
  · rw [norm_mul, norm_mul, deriv_circleMap]
    have h1 := (inv_sub_le (hsp θ) hη hq.2.le).2
    have h2 := (h q.1 hq.1).2.1 _ (hsc θ)
    have h3 : ‖circleMap 0 d θ * I‖ = d := by simp [abs_of_pos hd]
    rw [h3]
    exact mul_le_mul_of_nonneg_left (mul_le_mul h1 h2 (norm_nonneg _) (by positivity)) hd.le
  · have hx1 : ContinuousAt (fun q : E × ℂ => g q.1 (circleMap τ₀ d θ)) (x, τ) := by
      have : ContinuousAt (fun q : E × ℂ => G q.1 (circleMap τ₀ d θ)) (x, τ) :=
        ContinuousAt.comp (f := Prod.fst) (g := fun x => G x (circleMap τ₀ d θ)) (hG x hx _ (hsc θ) hθ) continuousAt_fst
      exact this.congr (hU.mono fun q hq => ((h q.1 hq.1).2.2 _ (hsc θ) hθ).symm)
    have hx2 : ContinuousAt (fun q : E × ℂ => (circleMap τ₀ d θ - q.2)⁻¹) (x, τ) :=
      (continuousAt_const.sub continuousAt_snd).inv₀ (inv_sub_le (hsp θ) hη hηd.le).1
    exact continuousAt_const.mul (hx2.mul hx1)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
