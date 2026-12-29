import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.MfderivSymmEq

/-!
# The sign of a chart, and small charts: `chartDensity_eq`

One step towards `exists_smoothChart`; see `ChartSign.lean`.

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M]

lemma chartDensity_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (μ : ThreeForm I M)
    (x₀ : M) {z : R3} (hz : k.symm z ∈ (extChartAt I x₀).source) :
    chartDensity μ k z = det3
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 0 1)))
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 1 1)))
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 2 1))) *
        density μ x₀ (extChartAt I x₀ (k.symm z)) := by
  have key : ∀ y (hy : y = (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)))
      (a b c : KhesinCorrected.E3),
      (μ y : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] =
        (μ ((extChartAt I x₀).symm (extChartAt I x₀ (k.symm z))) :
          KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] := by
    rintro y rfl a b c; rfl
  let N : KhesinCorrected.E3 →L[ℝ] KhesinCorrected.E3 := mfderivWithin 𝓘(ℝ, KhesinCorrected.E3) I
      (extChartAt I x₀).symm (range I) (extChartAt I x₀ (k.symm z))
  let ψ := fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z
  have h2 := alternating_eq_det (V := KhesinCorrected.E3)
    (μ ((extChartAt I x₀).symm (extChartAt I x₀ (k.symm z))))
    (N.comp (toR3.symm : R3 →L[ℝ] KhesinCorrected.E3)) (toR3 (ψ (Pi.single 0 1)))
    (toR3 (ψ (Pi.single 1 1))) (toR3 (ψ (Pi.single 2 1)))
  have h3 : ∀ i, (N.comp (toR3.symm : R3 →L[ℝ] KhesinCorrected.E3)) (toR3 (ψ (Pi.single i 1))) =
      mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single i 1) := fun i => by
    rw [mfderiv_symm_eq hk x₀ hz]
    exact congrArg N (toR3.symm_apply_apply _)
  rw [h3, h3, h3] at h2
  exact (key _ ((extChartAt I x₀).left_inv hz).symm _ _ _).trans h2

end

end MathlibExt.KhesinClosed
