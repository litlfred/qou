import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow

/-!
# Liouville's theorem on a closed 3-manifold: `flow_neg_cancel`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 flow_neg_cancel
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {μ : ThreeForm I M} {ξ : Field I M} {g : ℝ → M → M}

lemma flow_neg_cancel (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (t : ℝ) (x : M) :
    g (-t) (g t x) = x := by
  rw [← flow_add_manifold h hg, neg_add_cancel, hg.zero]

end

end MathlibExt.KhesinClosed
