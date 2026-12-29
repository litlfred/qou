import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.Mdiff

/-!
# Charts onto `ℝ³`, and their orientation: `mdiff_symm`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 mdiff_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {I} {k : OpenPartialHomeomorph M R3}

namespace SmoothChart

variable (hk : SmoothChart I k)
include hk

lemma mdiff_symm (z : R3) : MDifferentiableAt 𝓘(ℝ, R3) I k.symm z :=
  hk.smooth_symm.contMDiffAt.mdifferentiableAt one_ne_zero

end SmoothChart

end MathlibExt.KhesinClosed
