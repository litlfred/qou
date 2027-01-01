import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.ExistsUniformBox
import MathlibExt.CurvePieces.Times

/-!
# Liouville's theorem on a closed 3-manifold: `flow_iterate`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 flow_iterate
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
variable [CompactSpace M]

omit [CompactSpace M] in
lemma flow_iterate (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (t : ℝ) (n : ℕ) :
    g (n * t) = (g t)^[n] := by
  induction n with
  | zero => funext x; simp [hg.zero]
  | succ n ih =>
    funext x
    rw [Function.iterate_succ_apply', ← ih, ← flow_add_manifold h hg]
    congr 1
    push_cast; ring

end

end MathlibExt.KhesinClosed
