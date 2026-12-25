import QOU.Transcendental.Observations.SpectralMeasure.Gap

/-!
# SpectralMeasure: `bump_continuous`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 bump_continuous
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

omit hK in
theorem bump_continuous (t : ℝ) (n : ℕ) : Continuous (bump t n) := by unfold bump; fun_prop

end QOU.Transcendental.Observations.SpectralMeasure
