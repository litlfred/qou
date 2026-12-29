import QOU.Transcendental.MathlibExt.KhesinClosed.Fill.FillOfEdges

/-!
# Filling a loop by small cells: `piecewiseC1_bent`

One step towards `exists_cells`; see `Fill.lean`.

Archimedean step: T2 piecewiseC1_bent
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

lemma piecewiseC1_bent {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p m q : R3) :
    PiecewiseC1 I (fun t => k.symm (bent p m q t)) 1 := by
  refine ⟨{1 / 2}, fun s t _ hst _ hd => ?_⟩
  have h1 : t ≤ 1 / 2 ∨ 1 / 2 ≤ s := by
    by_contra h
    rw [not_or, not_le, not_le] at h
    exact disjoint_left.1 hd ⟨h.2, h.1⟩ (by simp)
  refine hk.smooth_symm.comp_contMDiffOn (contMDiffOn_iff_contDiffOn.2 ?_)
  rcases h1 with h1 | h1
  · have h2 : ContDiff ℝ 1 fun t : ℝ => p + (2 * t) • (m - p) := by fun_prop
    exact h2.contDiffOn.congr fun r hr => bent_of_le (hr.2.trans h1)
  · have h2 : ContDiff ℝ 1 fun t : ℝ => q + (2 - 2 * t) • (m - q) := by fun_prop
    exact h2.contDiffOn.congr fun r hr => bent_of_ge (h1.trans hr.1)

end MathlibExt.KhesinClosed
