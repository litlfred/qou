import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntegrableLint

/-!
# The integral of a potential along a curve: `lint_pieces`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 lint_pieces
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

lemma lint_pieces (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {K : ℕ}
    {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1)
    (hlt : ∀ j < K, t j < t (j + 1)) :
    lint α c = ∑ j ∈ Finset.range K, lint α (piece c (t j) (t (j + 1))) := by
  have h := integrable_lint hI hμ hξ hα hc
  rw [Finset.sum_congr rfl fun j hj => lint_piece α c (hlt j (Finset.mem_range.1 hj)).ne,
    intervalIntegral.sum_integral_adjacent_intervals fun j _ => h.mono_set ?_, t0, tK]
  · rfl
  · rw [uIcc_of_le zero_le_one]
    exact uIcc_subset_Icc (ht j) (ht (j + 1))

end

end MathlibExt.KhesinClosed
