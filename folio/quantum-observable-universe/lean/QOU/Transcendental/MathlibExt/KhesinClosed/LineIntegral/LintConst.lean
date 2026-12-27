import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntervalIntegrableAffine

/-!
# The integral of a potential along a curve: `lint_const`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 lint_const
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

lemma lint_const (α : OneForm I M) (P : M) : lint α (fun _ => P) = 0 := by
  have h1 : ∀ t : ℝ, vel (I := I) (fun _ : ℝ => P) t = 0 := fun t => by
    unfold vel; rw [mfderiv_const]; rfl
  simp [lint, h1]

end defs

end

end MathlibExt.KhesinClosed
