/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticTsum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mean_removable`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `mean_removable`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- the mean of `S` over a circle in the direction `v` -/
noncomputable def circleMean (S : E → ℂ) (v : E) (r : ℝ) (p : E) : ℂ := (2 * Real.pi * I)⁻¹ * ∮ ζ in C(0, r), (ζ - 0)⁻¹ • S (p + ζ • v)

/-- the mean value property for a function with removable singularities -/
theorem mean_removable {φ : ℂ → ℂ} {r : ℝ} (hr : 0 < r) (h : ∀ ζ ∈ closedBall (0:ℂ) r, ∃ g, AnalyticAt ℂ g ζ ∧ ∀ᶠ t in 𝓝[≠] ζ, φ t = g t)
    (h0 : ContinuousAt φ 0) (h1 : ∀ ζ ∈ sphere (0:ℂ) r, ContinuousAt φ ζ) :
    (2 * Real.pi * I)⁻¹ * (∮ ζ in C(0, r), (ζ - 0)⁻¹ • φ ζ) = φ 0 := by
  set ψ : ℂ → ℂ := fun ζ => limUnder (𝓝[≠] ζ) φ
  have e1 : ∀ (g : ℂ → ℂ) (ζ : ℂ), ContinuousAt g ζ → (∀ᶠ t in 𝓝[≠] ζ, φ t = g t) → ψ ζ = g ζ := fun g ζ hg he =>
    ((hg.tendsto.mono_left nhdsWithin_le_nhds).congr' (he.mono fun _ h => h.symm)).limUnder_eq
  have e2 : ∀ ζ, ContinuousAt φ ζ → ψ ζ = φ ζ := fun ζ hc => e1 φ ζ hc (Eventually.of_forall fun _ => rfl)
  have e3 : ∀ ζ ∈ closedBall (0:ℂ) r, DifferentiableAt ℂ ψ ζ := fun ζ hζ => by
    obtain ⟨g, hg, he⟩ := h ζ hζ
    refine hg.differentiableAt.congr_of_eventuallyEq ?_
    have h2 : ∀ᶠ t in 𝓝 ζ, t ≠ ζ → ∀ᶠ s in 𝓝 t, φ s = g s := by
      have := eventually_nhdsWithin_iff.1 he
      filter_upwards [this.eventually_nhds] with t ht htζ
      filter_upwards [ht, isOpen_ne.mem_nhds htζ] with s hs hs' using hs hs'
    filter_upwards [h2, hg.eventually_analyticAt] with t h3 h4
    by_cases ht : t = ζ
    · subst ht; exact e1 g _ hg.continuousAt he
    · exact e1 g t h4.continuousAt ((h3 ht).filter_mono nhdsWithin_le_nhds)
  have key := (DifferentiableOn.diffContOnCl (f := ψ) (s := ball 0 r) (fun ζ hζ => (e3 ζ (closure_ball_subset_closedBall hζ)).differentiableWithinAt)).two_pi_i_inv_smul_circleIntegral_sub_inv_smul
    (mem_ball_self hr)
  rw [e2 0 h0] at key
  rw [← key, smul_eq_mul]
  congr 1
  refine circleIntegral.integral_congr hr.le fun ζ hζ => ?_
  rw [e2 ζ (h1 ζ hζ)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
