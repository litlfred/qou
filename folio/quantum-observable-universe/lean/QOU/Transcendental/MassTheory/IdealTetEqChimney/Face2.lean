import QOU.Transcendental.MassTheory.IdealTetEqChimney.Face1

/-!
# `IdealTetEqChimney`, step 2 of 5: `face2`

Split from `QOU.Transcendental.MassTheory.IdealTetEqChimney` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetEqChimney.lean`.

Archimedean step: T3 face2
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **Face opposite `P₁`** (through `∞, P₂, P₃`), oriented toward `P₁`, projects to
chord 2 of the inscribed triangle. -/
theorem face2 {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π)
    (w : ℝ × ℝ) :
    (0 < sarea (circlePoint 1 (t + 2 * γ)) (circlePoint 1 (t + 2 * γ + 2 * α))
        (circlePoint 1 t) *
      sarea (circlePoint 1 (t + 2 * γ)) (circlePoint 1 (t + 2 * γ + 2 * α)) w)
      ↔ w ∈ chordHalfplane 1 (t + 2 * γ + α) α := by
  have hπ : 0 < π := Real.pi_pos
  have hsinα : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 (by linarith)
  have hw := sarea_circlePoint_unit (t + 2 * γ) α w
  have hP1 := sarea_circlePoint_unit (t + 2 * γ) α (circlePoint 1 t)
  have hinc := (inscribedTriangle_vertex_incidence (R := 1) (t := t)
      one_pos hα0 hβ0 hγ0 hsum).1.2.2
  simp only [chordHalfplane, Set.mem_setOf_eq, one_mul] at hinc ⊢
  have hpos : 0 < sarea (circlePoint 1 (t + 2 * γ)) (circlePoint 1 (t + 2 * γ + 2 * α))
      (circlePoint 1 t) := by
    rw [hP1]
    have : 0 < Real.cos α - ((circlePoint 1 t).1 * Real.cos (t + 2 * γ + α)
        + (circlePoint 1 t).2 * Real.sin (t + 2 * γ + α)) := by linarith [hinc]
    positivity
  rw [hw, mul_pos_iff_of_pos_left hpos]
  constructor
  · intro h; nlinarith [hsinα]
  · intro h; nlinarith [hsinα]

end QOU.Archimedean
