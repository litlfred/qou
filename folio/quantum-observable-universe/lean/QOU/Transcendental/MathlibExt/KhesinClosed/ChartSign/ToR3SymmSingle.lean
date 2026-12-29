import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart

/-!
# The sign of a chart, and small charts: `toR3_symm_single`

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

/-- The two ways to write a vector of `ℝ³`. -/
noncomputable def toR3 : KhesinCorrected.E3 ≃L[ℝ] R3 := EuclideanSpace.equiv (Fin 3) ℝ

lemma toR3_symm_single (i : Fin 3) : toR3.symm (Pi.single i 1) = EuclideanSpace.single i 1 := rfl

end MathlibExt.KhesinClosed
