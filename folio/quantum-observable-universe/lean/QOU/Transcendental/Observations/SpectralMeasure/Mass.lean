import QOU.Transcendental.Observations.SpectralMeasure.NormCfcSq

/-!
# SpectralMeasure: `mass`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 mass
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

/-- **Total mass**: nothing is missing from the resolution of `x`. -/
theorem mass (h : IsSpectral K x ν) : ν.real univ = ‖x‖ ^ 2 := by
  have := norm_cfc_sq h (f := fun _ => 1) continuous_const
  rw [cfc_const_one ℝ K] at this
  simpa using this.symm

end QOU.Transcendental.Observations.SpectralMeasure
