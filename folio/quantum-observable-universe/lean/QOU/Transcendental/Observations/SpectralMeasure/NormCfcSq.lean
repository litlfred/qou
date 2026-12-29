import QOU.Transcendental.Observations.SpectralMeasure.IsSpectralIntegrable

/-!
# SpectralMeasure: `norm_cfc_sq`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 norm_cfc_sq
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
/-- `‖f(K) x‖² = ∫ f² dν`. -/
theorem norm_cfc_sq (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f) :
    ‖cfc f K x‖ ^ 2 = ∫ s, f s ^ 2 ∂ν := by
  have hi := h.integral_eq _ (hf.pow 2)
  simp only [Pi.pow_apply] at hi
  rw [hi, ← inner_self_eq_norm_sq (𝕜 := ℂ), cfc_adj, cfc_mul_apply hf hf]
  simp only [pow_two]; rfl

end QOU.Transcendental.Observations.SpectralMeasure
