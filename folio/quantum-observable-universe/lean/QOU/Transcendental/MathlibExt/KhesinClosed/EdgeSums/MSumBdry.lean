import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.BdryMem

/-!
# Crossing numbers and winding numbers add up over edges: `mSum_bdry`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 mSum_bdry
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

/-- The crossings of the boundary of a cell. -/
theorem mSum_bdry {μ : ThreeForm I M} {G : ℂ → M} (hc : CellEnds e₁ e₂ e₃ e₄)
    {X₁ X₂ X₃ X₄ Y Y₁ Y₂ Y₃ Y₄ : Finset (ℂ × ℝ)} (h₁ : MCross μ G e₁ 1 X₁)
    (h₂ : MCross μ G e₂ 1 X₂) (h₃ : MCross μ G e₃ 1 X₃) (h₄ : MCross μ G e₄ 1 X₄)
    (g₁ : MCross μ G (jn e₁ e₂) 1 Y₁) (g₂ : MCross μ G (rev 1 e₃) 1 Y₂)
    (g₃ : MCross μ G (rev 1 e₄) 1 Y₃) (g₄ : MCross μ G (jn (rev 1 e₃) (rev 1 e₄)) 1 Y₄)
    (hY : MCross μ G (bdry e₁ e₂ e₃ e₄) 1 Y) :
    mSum μ G (bdry e₁ e₂ e₃ e₄) Y =
      mSum μ G e₁ X₁ + mSum μ G e₂ X₂ - mSum μ G e₃ X₃ - mSum μ G e₄ X₄ := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  rw [bdry, mSum_jn j2 g₁ g₄ hY, mSum_jn hc.h₁ h₁ h₂ g₁, mSum_jn j1 g₂ g₃ g₄, mSum_rev h₃ g₂,
    mSum_rev h₄ g₃]
  ring

end cells

end MathlibExt.KhesinClosed
