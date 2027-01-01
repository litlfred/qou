import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.LintegralKapCompLe

/-!
# The kernel `1/r²` against a spread measure: `chart_cseg`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 chart_cseg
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

/-- The segment from `p` to `q` in the chart `k`. -/
def cseg (k : OpenPartialHomeomorph M R3) (p q : R3) (t : ℝ) : M := k.symm (p + t • (q - p))

lemma chart_cseg {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (p q : R3) (t : ℝ) :
    k (cseg k p q t) = p + t • (q - p) := k.right_inv (by rw [hk]; trivial)

end

end MathlibExt.KhesinClosed
