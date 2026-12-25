/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.CompactUnif

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `circleMean_ana`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `circleMean_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem circleMean_ana {S : E → ℂ} {x v : E} {r : ℝ} (hr : 0 < r) (h : ∀ ζ ∈ sphere (0:ℂ) r, MultiAnalytic S (x + ζ • v)) :
    MultiAnalytic (circleMean S v r) x := by
  obtain ⟨M, hM⟩ := compact_unif (isCompact_sphere _ _) h
  refine (MultiAnalytic.const _).mul ?_
  simp only [circleIntegral, intervalIntegral.integral_of_le Real.two_pi_pos.le]
  have hcm := fun θ => circleMap_mem_sphere (0:ℂ) hr.le θ
  have hr0 : ∀ θ, circleMap 0 r θ - 0 ≠ 0 := fun θ => by rw [sub_zero]; exact ne_zero_of_mem_sphere hr.ne' ⟨_, hcm θ⟩
  have hcont : Continuous fun θ => deriv (circleMap 0 r) θ * (circleMap 0 r θ - 0)⁻¹ := by
    simp only [deriv_circleMap]
    exact ((continuous_circleMap 0 r).mul continuous_const).mul (((continuous_circleMap 0 r).sub continuous_const).inv₀ hr0)
  refine MultiAnalytic.integral (b := fun _ => M) ?_ ?_ ?_ (integrable_const _)
  · filter_upwards [hM] with p hp θ
    have h1 := (hp _ (hcm θ)).1
    simp only [smul_eq_mul]
    have h2 : CurveAnalytic (fun y => S (y + circleMap 0 r θ • v)) p := by
      refine ⟨ContinuousAt.comp (g := S) h1.1 (by fun_prop), fun u s hu hs => ?_⟩
      exact h1.2 (fun s => u s + circleMap 0 r θ • v) s (hu.add analyticAt_const) (by simp only [hs])
    exact ⟨continuousAt_const.mul (continuousAt_const.mul h2.1), fun u s hu hs => ((h2.2 u s hu hs).const_mul _).const_mul _⟩
  · filter_upwards [hM] with p hp
    refine Continuous.aestronglyMeasurable ?_
    simp only [smul_eq_mul, ← mul_assoc]
    refine hcont.mul (continuous_iff_continuousAt.2 fun θ => ?_)
    exact ContinuousAt.comp (g := S) (hp _ (hcm θ)).1.1 (by have := continuous_circleMap (0:ℂ) r; fun_prop)
  · filter_upwards [hM] with p hp θ
    have h1 := (hp _ (hcm θ)).2
    rw [smul_eq_mul, smul_eq_mul, ← mul_assoc, norm_mul]
    have h2 : ‖deriv (circleMap 0 r) θ * (circleMap 0 r θ - 0)⁻¹‖ = 1 := by
      rw [deriv_circleMap, sub_zero, mul_right_comm, mul_inv_cancel₀ (by simpa using hr0 θ), one_mul, norm_I]
    rw [h2, one_mul]; exact h1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
