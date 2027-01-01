import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintPieces

/-!
# The integral of a potential along a curve: `integral_congr_curve`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 integral_congr_curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}

omit [T2Space M] [IsManifold I ∞ M] in
lemma integral_congr_curve (α : OneForm I M) {c c' : ℝ → M} {u v : ℝ} (h : u ≤ v)
    (he : ∀ t ∈ Ioo u v, c' t = c t) :
    ∫ t in u..v, α (c' t) (vel c' t) = ∫ t in u..v, α (c t) (vel c t) := by
  rw [intervalIntegral.integral_of_le h, intervalIntegral.integral_of_le h,
    integral_Ioc_eq_integral_Ioo, integral_Ioc_eq_integral_Ioo]
  refine setIntegral_congr_fun measurableSet_Ioo fun t ht => form_congr α ?_
  filter_upwards [isOpen_Ioo.mem_nhds ht] with r hr using he r hr

end

end MathlibExt.KhesinClosed
