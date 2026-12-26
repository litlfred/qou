import QOU.Transcendental.Observations.SpectralMeasure.CfcAdj

/-!
# SpectralMeasure: `cfc_mul_apply`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 cfc_mul_apply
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

theorem cfc_mul_apply {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) (u : V) :
    cfc f K (cfc g K u) = cfc (fun s => f s * g s) K u := by
  rw [cfc_mul f g K hf.continuousOn hg.continuousOn]; rfl

end QOU.Transcendental.Observations.SpectralMeasure
