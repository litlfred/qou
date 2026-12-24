import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.SegPathMem

/-!
# `FlatGauge`, step 2 of 4: `isUnit_flatGauge`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isUnit_flatGauge
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false


namespace KZHolonomy

open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  {ω₁ ω₂ : E → E →L[ℝ] A} {ω₁' ω₂' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}
variable (hD : IsOpen D) (h₁ : IsFlatOn ω₁ ω₁' D) (h₂ : IsFlatOn ω₂ ω₂' D)
  [PathConnectedSpace D] (x₀ : D) (c : Aˣᵐᵒᵖ)
variable {hD h₁ h₂ x₀ c}


theorem isUnit_flatGauge {z : E} (hz : z ∈ D) : IsUnit (flatGauge hD h₁ h₂ x₀ c z) := by
  rw [flatGauge_of_mem hz]; exact Units.isUnit _


end KZHolonomy
