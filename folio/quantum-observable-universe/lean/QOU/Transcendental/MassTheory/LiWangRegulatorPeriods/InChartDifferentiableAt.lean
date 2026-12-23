import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Geometry.Manifold.MFDeriv.Basic

/-!
# `LiWangRegulatorPeriods`, step 48 of 51: `inChart_differentiableAt`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 inChart_differentiableAt
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff TensorProduct

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- A holomorphic function on an open subset is differentiable in the charts of the surface. -/
theorem inChart_differentiableAt {U : TopologicalSpace.Opens M} {l : U → ℂ} (h : MDifferentiable 𝓘(ℂ) 𝓘(ℂ)
    l) {l' : M → ℂ}
    (e : ∀ y : U, l' y = l y) (y : U) : DifferentiableAt ℂ (inChart (y : M) l') (chartPoint (y : M)) := by
  have h1 := ((mdifferentiableAt_iff _ _).1 (h y)).2
  simp only [mfld_simps, writtenInExtChartAt, differentiableWithinAt_univ] at h1
  have se := U.chartAt_subtype_val_symm_eventuallyEq (H := ℂ) (x := y)
  refine DifferentiableAt.congr_of_eventuallyEq (f := l ∘ (chartAt ℂ y).symm) h1 ?_
  filter_upwards [se] with w h2
  simp only [inChart]; rw [h2]; exact e _

end QOU.MassTheory.LiWangRegulatorPeriods
