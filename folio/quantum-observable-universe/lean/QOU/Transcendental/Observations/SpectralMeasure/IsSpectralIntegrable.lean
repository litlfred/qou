import QOU.Transcendental.Observations.SpectralMeasure.ExistsIsSpectral

/-!
# SpectralMeasure: `IsSpectral.integrable`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 IsSpectral.integrable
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

theorem IsSpectral.integrable (h : IsSpectral K x ν) {f : ℝ → ℝ} (hf : Continuous f) :
    Integrable f ν := by
  haveI := h.finite
  obtain ⟨M, hM⟩ := h.bounded
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -M) (b := M)).exists_bound_of_continuousOn hf.continuousOn
  exact Integrable.of_bound hf.aestronglyMeasurable C
    (hM.mono fun s hs => hC s (abs_le.1 hs))

end QOU.Transcendental.Observations.SpectralMeasure
