import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.FormCongr

/-!
# The integral of a potential along a curve: `integral_affine`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 integral_affine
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

lemma integral_affine (α : OneForm I M) (c : ℝ → M) {k : ℝ} (d u v : ℝ) (hk : k ≠ 0) :
    ∫ s in u..v, α (c (k * s + d)) (vel (fun s => c (k * s + d)) s) =
      ∫ t in (k * u + d)..(k * v + d), α (c t) (vel c t) := by
  simp only [form_affine α c d _ hk]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_comp_mul_add (fun t => α (c t) (vel c t)) hk d, smul_eq_mul,
    ← mul_assoc, mul_inv_cancel₀ hk, one_mul]

end defs

end

end MathlibExt.KhesinClosed
