import QOU.Transcendental.MassTheory.IdealTetFromVertices
import QOU.Transcendental.MassTheory.IdealTetrahedronRegion
import QOU.Transcendental.MassTheory.IdealTetrahedronRegion.ChimneyNonempty

/-!
# `IdealTetEqChimney`, step 1 of 5: `face1`

Split from `QOU.Transcendental.MassTheory.IdealTetEqChimney` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetEqChimney.lean`.

Archimedean step: T3 face1
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-! ### The three vertical-face reductions (chord half-planes, DERIVED) -/

/-- **Face opposite `P₃`** (through `∞, P₁, P₂`), oriented toward `P₃`, projects to
chord 1 of the inscribed triangle. -/
theorem face1 {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π)
    (w : ℝ × ℝ) :
    (0 < sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)) *
      sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ)) w)
      ↔ w ∈ chordHalfplane 1 (t + γ) γ := by
  have hπ : 0 < π := Real.pi_pos
  have hsinγ : 0 < Real.sin γ := Real.sin_pos_of_pos_of_lt_pi hγ0 (by linarith)
  have hw := sarea_circlePoint_unit t γ w
  have hP3 := sarea_circlePoint_unit t γ (circlePoint 1 (t + 2 * γ + 2 * α))
  have hinc := (inscribedTriangle_vertex_incidence (R := 1) (t := t)
      one_pos hα0 hβ0 hγ0 hsum).2.2.2.2
  simp only [chordHalfplane, Set.mem_setOf_eq, one_mul] at hinc ⊢
  have hpos : 0 < sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
      (circlePoint 1 (t + 2 * γ + 2 * α)) := by
    rw [hP3]
    have : 0 < Real.cos γ - ((circlePoint 1 (t + 2 * γ + 2 * α)).1 * Real.cos (t + γ)
        + (circlePoint 1 (t + 2 * γ + 2 * α)).2 * Real.sin (t + γ)) := by linarith [hinc]
    positivity
  rw [hw, mul_pos_iff_of_pos_left hpos]
  constructor
  · intro h; nlinarith [hsinγ]
  · intro h; nlinarith [hsinγ]

end QOU.Archimedean
