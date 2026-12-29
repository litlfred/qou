import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.RightInv

/-!
# Charts onto `ℝ³`, and their orientation: `mdiff`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 mdiff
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

lemma mdiff {x : M} (hx : x ∈ k.source) : MDifferentiableAt I 𝓘(ℝ, R3) k x :=
  (hk.smooth.contMDiffAt (k.open_source.mem_nhds hx)).mdifferentiableAt one_ne_zero

end SmoothChart

end MathlibExt.KhesinClosed
