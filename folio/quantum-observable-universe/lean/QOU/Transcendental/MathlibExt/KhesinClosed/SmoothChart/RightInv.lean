import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.SymmMem

/-!
# Charts onto `ℝ³`, and their orientation: `right_inv`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 right_inv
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

lemma right_inv (z : R3) : k (k.symm z) = z :=
  k.right_inv (by rw [hk.target]; exact mem_univ _)

end SmoothChart

end MathlibExt.KhesinClosed
