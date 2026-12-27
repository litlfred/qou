import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.BrkEq

/-!
# Paths through a middle point: `rev_cseg`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 rev_cseg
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

section defs

variable {M : Type*} [TopologicalSpace M]

lemma rev_cseg (k : OpenPartialHomeomorph M R3) (p q : R3) : rev 1 (cseg k p q) = cseg k q p := by
  funext t
  simp only [rev, cseg]
  congr 1
  ext i
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

end defs

end

end MathlibExt.KhesinClosed
