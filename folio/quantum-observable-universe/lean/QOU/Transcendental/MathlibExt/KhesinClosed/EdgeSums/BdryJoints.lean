import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoPieces

/-!
# Crossing numbers and winding numbers add up over edges: `bdry_joints`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 bdry_joints
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The boundary of a cell: `e₁`, `e₂`, then `e₃` and `e₄` backwards, in unit time. -/
noncomputable def bdry {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : ℝ → Y :=
  jn (jn e₁ e₂) (jn (rev 1 e₃) (rev 1 e₄))

section cells

variable {e₁ e₂ e₃ e₄ : ℝ → M}

lemma bdry_joints {Y : Type*} {e₁ e₂ e₃ e₄ : ℝ → Y} (hc : CellEnds e₁ e₂ e₃ e₄) :
    rev 1 e₃ 1 = rev 1 e₄ 0 ∧ jn e₁ e₂ 1 = jn (rev 1 e₃) (rev 1 e₄) 0 := by
  refine ⟨?_, ?_⟩
  · simp only [rev, sub_self, sub_zero]; exact hc.h₃
  · rw [jn_one, jn_zero, rev, sub_zero]; exact hc.h₂

end cells

end MathlibExt.KhesinClosed
