import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoPieces
import MathlibExt.CurvePieces.Joined

/-!
# Crossing numbers and winding numbers add up over edges: `isLoop_bdry`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 isLoop_bdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cells

variable {e₁ e₂ e₃ e₄ : ℝ → M}

lemma isLoop_bdry (hc : CellEnds e₁ e₂ e₃ e₄) (h₁ : PiecewiseC1 I e₁ 1) (h₂ : PiecewiseC1 I e₂ 1)
    (h₃ : PiecewiseC1 I e₃ 1) (h₄ : PiecewiseC1 I e₄ 1) : IsLoop I (bdry e₁ e₂ e₃ e₄) := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  refine ⟨piecewiseC1_jn (piecewiseC1_jn h₁ h₂ hc.h₁)
    (piecewiseC1_jn (piecewiseC1_rev h₃) (piecewiseC1_rev h₄) j1) j2, ?_⟩
  rw [bdry, jn_one, jn_one, jn_zero, jn_zero, rev, sub_self]
  exact hc.h₄

end cells

end MathlibExt.KhesinClosed
