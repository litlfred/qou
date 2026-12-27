import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings.MCrossChart

/-!
# The boundary of a small cell and a disc: `closedCurve_cell`

One step towards `windingNo_cell`; see `CellCrossings.lean`.

Archimedean step: T2 closedCurve_cell
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The boundary of a cell: `e₁`, `e₂`, then `e₃` and `e₄` backwards. -/
noncomputable def cellLoop {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : ℝ → Y :=
  cat 1 e₁ (cat 1 e₂ (cat 1 (rev 1 e₃) (rev 1 e₄)))

/-- The end points of the edges of a cell. -/
structure CellEnds {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : Prop where
  h₁ : e₁ 1 = e₂ 0
  h₂ : e₂ 1 = e₃ 1
  h₃ : e₃ 0 = e₄ 1
  h₄ : e₄ 0 = e₁ 0

lemma closedCurve_cell {e₁ e₂ e₃ e₄ : ℝ → R3} (h₁ : Reg 1 e₁) (h₂ : Reg 1 e₂) (h₃ : Reg 1 e₃)
    (h₄ : Reg 1 e₄) (hc : CellEnds e₁ e₂ e₃ e₄) : ClosedCurve 4 (cellLoop e₁ e₂ e₃ e₄) := by
  have r3 : Reg (1 + 1) (cat 1 (rev 1 e₃) (rev 1 e₄)) :=
    Reg.cat zero_le_one zero_le_one h₃.rev h₄.rev (by simp [rev, hc.h₃])
  have r2 : Reg (1 + (1 + 1)) (cat 1 e₂ (cat 1 (rev 1 e₃) (rev 1 e₄))) :=
    Reg.cat zero_le_one (by norm_num) h₂ r3 (by
      rw [cat_of_lt one_pos, rev, sub_zero, hc.h₂])
  have r1 : Reg (1 + (1 + (1 + 1))) (cellLoop e₁ e₂ e₃ e₄) :=
    Reg.cat zero_le_one (by norm_num) h₁ r2 (by rw [cat_of_lt one_pos, hc.h₁])
  have e : (1 : ℝ) + (1 + (1 + 1)) = 4 := by norm_num
  rw [e] at r1
  refine r1.closedCurve (by norm_num) ?_
  rw [cellLoop, cat_of_ge (by norm_num), cat_of_ge (by norm_num), cat_of_ge (by norm_num),
    cat_of_lt one_pos, rev, ← hc.h₄]
  norm_num

end MathlibExt.KhesinClosed
