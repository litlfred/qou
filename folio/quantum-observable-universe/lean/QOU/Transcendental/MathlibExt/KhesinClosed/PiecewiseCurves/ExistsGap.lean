import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists
import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc

/-!
# Piecewise `C¹` curves as finitely many edges: `exists_gap`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 exists_gap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Around each time there are two short intervals without break points. -/
lemma exists_gap (S : Finset ℝ) (t : ℝ) {ε₀ : ℝ} (hε₀ : 0 < ε₀) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ ε₀ ∧ ∀ s, |s - t| < ε → s ≠ t → s ∉ S := by
  have h1 : ((S.erase t : Finset ℝ) : Set ℝ)ᶜ ∈ 𝓝 t :=
    (S.erase t).finite_toSet.isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨ε, hε, h2⟩ := Metric.mem_nhds_iff.1 h1
  refine ⟨min ε ε₀, lt_min hε hε₀, min_le_right _ _, fun s hs hst hsS => ?_⟩
  exact h2 (Metric.mem_ball.2 (hs.trans_le (min_le_left _ _)))
    (Finset.mem_coe.2 (Finset.mem_erase.2 ⟨hst, hsS⟩))

end MathlibExt.KhesinClosed
