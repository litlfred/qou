import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntegralCongrCurve

/-!
# The integral of a potential along a curve: `lint_jn`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 lint_jn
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

lemma lint_jn (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {e e' : ℝ → M} (h : PiecewiseC1 I e 1)
    (h' : PiecewiseC1 I e' 1) (he : e 1 = e' 0) : lint α (jn e e') = lint α e + lint α e' := by
  have h1 := integrable_lint hI hμ hξ hα (piecewiseC1_jn h h' he)
  have h2 : ∫ t in (0 : ℝ)..(1 / 2), α (jn e e' t) (vel (jn e e') t) = lint α e := by
    rw [integral_congr_curve α (c := fun t => e (2 * t + 0)) (by norm_num) fun t ht => by
      rw [jn_left _ _ ht.2.le]; congr 1; ring, integral_affine α e 0 0 (1 / 2) two_ne_zero, lint]
    norm_num
  have h3 : ∫ t in (1 / 2 : ℝ)..1, α (jn e e' t) (vel (jn e e') t) = lint α e' := by
    rw [integral_congr_curve α (c := fun t => e' (2 * t + -1)) (by norm_num) fun t ht => by
      rw [jn, if_neg (not_le.2 ht.1)]; congr 1, integral_affine α e' (-1) (1 / 2) 1 two_ne_zero,
          lint]
    norm_num
  rw [← h2, ← h3, lint, intervalIntegral.integral_add_adjacent_intervals] <;>
    refine h1.mono_set ?_ <;> rw [uIcc_of_le (by norm_num), uIcc_of_le (by norm_num)]
  · exact Icc_subset_Icc_right (by norm_num)
  · exact Icc_subset_Icc_left (by norm_num)

end

end MathlibExt.KhesinClosed
