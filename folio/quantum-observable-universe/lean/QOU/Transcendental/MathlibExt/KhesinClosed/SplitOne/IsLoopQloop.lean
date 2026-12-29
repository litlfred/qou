import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.MemTrc
import MathlibExt.CurvePieces.Times

/-!
# The linking number of a loop with a closed orbit: `isLoop_qloop`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 isLoop_qloop
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The quadrilateral as a loop. -/
def qloop (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (x' x : M) : ℝ → M :=
  bdry (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1) (quad k ρ A B z x' x 2)
    (quad k ρ A B z x' x 3)

variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [MeasurableSpace M] in
lemma isLoop_qloop (hk : SmoothChart I k) (A B z : R3) (x' x : M) :
    IsLoop I (qloop k ρ A B z x' x) :=
  isLoop_bdry (quad_ends A B z x' x) (quad_smooth hk A B z x' x 0) (quad_smooth hk A B z x' x 1)
    (quad_smooth hk A B z x' x 2) (quad_smooth hk A B z x' x 3)

end

end MathlibExt.KhesinClosed
