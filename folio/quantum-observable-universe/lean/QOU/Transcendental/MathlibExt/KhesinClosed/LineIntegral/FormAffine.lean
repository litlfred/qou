import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.VelAffine

/-!
# The integral of a potential along a curve: `form_affine`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 form_affine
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

/-- The form along a curve that is run through at another speed. -/
lemma form_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d s : ℝ) (hk : k ≠ 0) :
    α (c (k * s + d)) (vel (fun s => c (k * s + d)) s) =
      k * α (c (k * s + d)) (vel c (k * s + d)) := by
  rw [vel_affine hk, map_smul, smul_eq_mul]

end defs

end

end MathlibExt.KhesinClosed
