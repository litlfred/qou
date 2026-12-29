import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.MapEdgeLe

/-!
# Random points of a chart: `cseg_swap`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] [MeasurableSpace M] [BorelSpace M] [ChartedSpace H M] [IsManifold I ∞ M] in
lemma cseg_swap (k : OpenPartialHomeomorph M R3) (p q : R3) (t : ℝ) :
    cseg k p q t = cseg k q p (1 - t) := by
  rw [cseg, cseg]; congr 1
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

end

end MathlibExt.KhesinClosed
