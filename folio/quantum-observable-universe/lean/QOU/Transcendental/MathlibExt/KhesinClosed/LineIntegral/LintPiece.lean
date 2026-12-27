import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintConst

/-!
# The integral of a potential along a curve: `lint_piece`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 lint_piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma lint_piece (α : OneForm I M) (c : ℝ → M) {u v : ℝ} (h : u ≠ v) :
    lint α (piece c u v) = ∫ t in u..v, α (c t) (vel c t) := by
  have e : piece c u v = fun s => c ((v - u) * s + u) := funext fun s => congrArg c (by ring)
  rw [lint, e, integral_affine α c u 0 1 (sub_ne_zero.2 h.symm)]
  congr 1 <;> ring

end defs

end

end MathlibExt.KhesinClosed
