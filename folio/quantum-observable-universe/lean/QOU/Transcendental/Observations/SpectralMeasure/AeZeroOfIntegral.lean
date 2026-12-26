import QOU.Transcendental.Observations.SpectralMeasure.CfcEqZero

/-!
# SpectralMeasure: `ae_zero_of_integral`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 ae_zero_of_integral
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
theorem ae_zero_of_integral (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f)
    (h0 : ∀ s, 0 ≤ f s) (hi : ∫ s, f s ∂ν ≤ 0) : ∀ᵐ s ∂ν, f s = 0 :=
  (integral_eq_zero_iff_of_nonneg h0 (h.integrable hf)).1 (le_antisymm hi (integral_nonneg h0))

end QOU.Transcendental.Observations.SpectralMeasure
