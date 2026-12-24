import QOU.Transcendental.Observations.FormResolution.GreenInnerPrime

/-!
# FormResolution: `green_selfAdjoint`

One archimedean statement of `QOU.Transcendental.Observations.FormResolution`.

Archimedean step: T3 green_selfAdjoint
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.FormResolution

open MeasureTheory Filter Topology Set InnerProductSpace
open QOU.Transcendental.Observations.SpectralMeasure

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (j : V →L[ℂ] W)

theorem green_selfAdjoint : IsSelfAdjoint (green j) := by
  rw [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
  intro u v
  simp only [ContinuousLinearMap.coe_coe, green_inner, green_inner']

end QOU.Transcendental.Observations.FormResolution
