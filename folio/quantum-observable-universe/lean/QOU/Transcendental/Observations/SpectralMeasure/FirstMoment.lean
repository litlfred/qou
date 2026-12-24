import QOU.Transcendental.Observations.SpectralMeasure.Mass

/-!
# SpectralMeasure: `first_moment`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 first_moment
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

theorem first_moment (h : IsSpectral K x ν) : ∫ s, s ∂ν = (⟪x, K x⟫).re := by
  rw [h.integral_eq _ continuous_id', cfc_id' ℝ K]

end QOU.Transcendental.Observations.SpectralMeasure
