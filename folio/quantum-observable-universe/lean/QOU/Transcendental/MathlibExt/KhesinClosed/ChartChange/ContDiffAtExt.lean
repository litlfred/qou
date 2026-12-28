import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
# The change of two smooth charts: `contDiffAt_ext`

One step towards `exists_change`; see `ChartChange.lean`.

Archimedean step: T2 contDiffAt_ext
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The extended chart, in a smooth chart. -/
lemma contDiffAt_ext {k : OpenPartialHomeomorph M R3} {x₀ : M} (hx : InChart I k x₀) (x₁ : M)
    {z : R3} (hz : k.symm z ∈ (extChartAt I x₁).source) :
    ContDiffAt ℝ 2 (fun z => extChartAt I x₁ (k.symm z)) z := by
  haveI : IsManifold I 2 M := IsManifold.of_le (n := ∞) two_le_infty
  have h1 : ContMDiffAt 𝓘(ℝ, R3) I 2 (fun z => (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)))
      z := ((contMDiffOn_extChartAt_symm (n := 2) x₀).contMDiffAt (hx.nhds z)).comp z
        hx.smooth.contMDiff.contMDiffAt
  have h2 : ∀ z, (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)) = k.symm z := fun z =>
    (extChartAt I x₀).left_inv (hx.mem z)
  simp only [h2] at h1
  exact contMDiffAt_iff_contDiffAt.1 ((contMDiffAt_extChartAt' (n := 2)
    (by rwa [extChartAt_source] at hz)).comp z h1)

end MathlibExt.KhesinClosed
