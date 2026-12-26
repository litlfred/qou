import QOU.Transcendental.Observations.SpectralMeasure.CfcLinear

/-!
# SpectralMeasure: `cfc_eq_zero`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 cfc_eq_zero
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
/-- If `f = 0` almost everywhere then `f(K) x = 0`. -/
theorem cfc_eq_zero (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f)
    (h0 : ∀ᵐ s ∂ν, f s = 0) : cfc f K x = 0 := by
  have := norm_cfc_sq h hf
  rw [integral_eq_zero_of_ae (h0.mono fun s hs => by simp [hs])] at this
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)

end QOU.Transcendental.Observations.SpectralMeasure
