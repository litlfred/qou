import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath

/-!
# The loops of a closed orbit as families: `nrm_tip`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 nrm_tip
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

/-- A bound for all points of the chart that occur. -/
def bd (A B z : R3) : ℝ := 1 + nrm A + nrm B + nrm z

section points

variable (hρ : Legs I ν k ρ)

include hρ

omit [IsManifold I ∞ M] [BorelSpace M]

lemma nrm_tip (A B z : R3) (x : M) : nrm (tip k ρ x) ≤ bd A B z := by
  have := (hρ.src x).2
  unfold tip bd
  linarith [nrm_nonneg A, nrm_nonneg B, nrm_nonneg z]

end points

end

end MathlibExt.KhesinClosed
