import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintPiece

/-!
# The integral of a potential along a curve: `lint_rev`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 lint_rev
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

lemma lint_rev (α : OneForm I M) (c : ℝ → M) : lint α (rev 1 c) = - lint α c := by
  have e : rev 1 c = fun s => c (-1 * s + 1) := funext fun s => congrArg c (by ring)
  rw [lint, e, integral_affine α c 1 0 1 (by norm_num), lint, intervalIntegral.integral_symm]
  norm_num

end defs

end

end MathlibExt.KhesinClosed
