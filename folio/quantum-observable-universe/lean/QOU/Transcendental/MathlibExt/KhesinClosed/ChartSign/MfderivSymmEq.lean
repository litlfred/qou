import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ToR3SymmSingle

/-!
# The sign of a chart, and small charts: `mfderiv_symm_eq`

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

/-- The derivative of the inverse chart, in the chart at `x₀`. -/
lemma mfderiv_symm_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (x₀ : M) {z : R3}
    (hz : k.symm z ∈ (extChartAt I x₀).source) (v : R3) :
    mfderiv 𝓘(ℝ, R3) I k.symm z v = mfderivWithin 𝓘(ℝ, KhesinCorrected.E3) I
      (extChartAt I x₀).symm (range I) (extChartAt I x₀ (k.symm z))
        (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) :=
    mdifferentiableAt_extChartAt (by rwa [extChartAt_source] at hz)
  have h2 := mfderiv_comp z h1 (hk.mdiff_symm z)
  have h3 : fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v =
      mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
    rw [← mfderiv_eq_fderiv_model]
    exact congrArg (fun T => T v) h2
  rw [h3]
  exact (congrArg (fun T => T (mfderiv 𝓘(ℝ, R3) I k.symm z v))
    (mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' hz)).symm

end

end MathlibExt.KhesinClosed
