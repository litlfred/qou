import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.CsegOne

/-!
# The kernel `1/r²` against a spread measure: `deriv_cseg`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 deriv_cseg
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

lemma deriv_cseg {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (p q : R3) (t : ℝ) :
    deriv (fun t => k (cseg k p q t)) t = q - p := by
  simp_rw [chart_cseg hk]
  have := ((hasDerivAt_id t).smul_const (q - p)).const_add p
  simpa using this.deriv

end

end MathlibExt.KhesinClosed
