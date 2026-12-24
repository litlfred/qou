import QOU.Transcendental.Observations.SpectralMeasure.FirstMoment

/-!
# SpectralMeasure: `cfc_linear`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 cfc_linear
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

theorem cfc_linear (a b : ℝ) (v : V) :
    (cfc (fun s : ℝ => a + b * s) K : V →L[ℂ] V) v = a • v + b • K v := by
  rw [cfc_const_add a (fun s => b * s) K, cfc_const_mul_id b K]
  simp [Algebra.algebraMap_eq_smul_one]

end QOU.Transcendental.Observations.SpectralMeasure
