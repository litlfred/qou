import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.CsegZero

/-!
# The kernel `1/r²` against a spread measure: `cseg_one`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 cseg_one
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]

lemma cseg_one (k : OpenPartialHomeomorph M R3) (p q : R3) : cseg k p q 1 = k.symm q := by
  simp [cseg]

end

end MathlibExt.KhesinClosed
