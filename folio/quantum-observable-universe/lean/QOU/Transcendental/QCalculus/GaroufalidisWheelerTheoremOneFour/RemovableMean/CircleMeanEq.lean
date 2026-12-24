/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.ExtendsAtOfAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `circleMean_eq`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `circleMean_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- a circle mean reproduces the value when all singularities inside are removable and isolated along the line -/
theorem circleMean_eq {S : E → ℂ} {Bad : Set E} {p v : E} {r : ℝ} (hr : 0 < r) (hS : ∀ x ∉ Bad, x ∈ (fun ζ : ℂ => p + ζ • v) '' closedBall 0 r → MultiAnalytic S x)
    (h : ∀ ζ ∈ closedBall (0:ℂ) r, ExtendsAt S Bad (p + ζ • v)) (hiso : ∀ ζ ∈ closedBall (0:ℂ) r, ∀ᶠ t in 𝓝[≠] ζ, p + t • v ∉ Bad)
    (hp : p ∉ Bad) (hs : ∀ ζ ∈ sphere (0:ℂ) r, p + ζ • v ∉ Bad) : circleMean S v r p = S p := by
  have hl : ∀ ζ : ℂ, AnalyticAt ℂ (fun ζ : ℂ => p + ζ • v) ζ := fun ζ => analyticAt_const.add (analyticAt_id.smul analyticAt_const)
  have h0 : (0:ℂ) ∈ closedBall (0:ℂ) r := mem_closedBall_self hr.le
  have := mean_removable (φ := fun ζ => S (p + ζ • v)) hr (fun ζ hζ => ?_) ?_ fun ζ hζ => ?_
  · simpa [circleMean] using this
  · obtain ⟨G, hG, he⟩ := h ζ hζ
    refine ⟨fun ζ => G (p + ζ • v), hG.along (hl ζ) rfl, ?_⟩
    filter_upwards [hiso ζ hζ, ((hl ζ).continuousAt.eventually he).filter_mono nhdsWithin_le_nhds] with t h1 h2 using h2 h1
  · exact ((hS p hp ⟨0, h0, by simp⟩).along (hl 0) (by simp)).continuousAt
  · exact ((hS _ (hs ζ hζ) ⟨ζ, sphere_subset_closedBall hζ, rfl⟩).along (hl ζ) rfl).continuousAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
