import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.CurlPullCovApply

/-!
# A potential of the field in a small chart: `fderiv_inChart`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 fderiv_inChart
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The derivative of the change of coordinates. -/
lemma fderiv_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (z v : R3) : fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v =
      mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) :=
    mdifferentiableAt_extChartAt (by simpa [extChartAt_source] using hx.mem z)
  rw [← mfderiv_eq_fderiv_model]
  exact congrArg (fun T => T v) (mfderiv_comp z h1 (hk.mdiff_symm z))

end

end MathlibExt.KhesinClosed
