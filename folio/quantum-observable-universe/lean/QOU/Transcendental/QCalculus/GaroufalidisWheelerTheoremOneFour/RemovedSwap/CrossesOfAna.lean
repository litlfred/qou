/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedSwap.SplitIntegralNEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `crosses_of_ana`

The state integral times this product, on both half planes.

Archimedean step: T3 `crosses_of_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- a jointly analytic function gives an extension across the real axis -/
theorem crosses_of_ana {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {G : E → ℂ → ℂ} {F : E × ℂ → ℂ} {x : E} {τ₀ : ℂ} (hF : MultiAnalytic F (x, τ₀))
    (he : ∀ᶠ q in 𝓝 (x, τ₀), q.2.im ≠ 0 → G q.1 q.2 = F q) : CrossesReal G τ₀ x := by
  have h1 : ∀ᶠ q in 𝓝 (x, τ₀), ‖F q‖ < ‖F (x, τ₀)‖ + 1 := hF.continuousAt.norm.eventually (gt_mem_nhds (by linarith))
  have h2 := (MultiAnalytic.eventually hF).and (he.and h1)
  rw [nhds_prod_eq] at h2
  obtain ⟨pa, ha, basePoint, hb, hab⟩ := Filter.eventually_prod_iff.1 h2
  obtain ⟨R, hR, hR'⟩ := Metric.eventually_nhds_iff_ball.1 ha
  obtain ⟨d, hd, hd'⟩ := Metric.eventually_nhds_iff_ball.1 hb
  have hsub : closedBall τ₀ (d / 2) ⊆ ball τ₀ d := closedBall_subset_ball (by linarith)
  refine ⟨fun x τ => F (x, τ), R, hR, d / 2, by positivity, ‖F (x, τ₀)‖ + 1, fun x' hx' => ⟨?_, fun τ hτ => ?_, fun τ hτ hi => ?_⟩⟩
  · refine DifferentiableOn.diffContOnCl fun τ hτ => ?_
    have hτ' := hsub (closure_ball_subset_closedBall hτ)
    exact ((hab (hR' x' hx') (hd' τ hτ')).1.along (u := fun τ => (x', τ)) (analyticAt_const.prod analyticAt_id) rfl).differentiableAt.differentiableWithinAt
  · exact (hab (hR' x' hx') (hd' τ (hsub hτ))).2.2.le
  · exact ((hab (hR' x' hx') (hd' τ (hsub hτ))).2.1 hi).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
