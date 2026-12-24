import QOU.Transcendental.MassTheory.IdealTetEqChimney.SareaP1P3

/-!
# `IdealTetEqChimney`, step 4 of 5: `face3`

Split from `QOU.Transcendental.MassTheory.IdealTetEqChimney` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetEqChimney.lean`.

Archimedean step: T3 face3
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **Face opposite `P₂`** (through `∞, P₁, P₃`), oriented toward `P₂`, projects to
chord 3 of the inscribed triangle.  Here the half-angle `γ + α = π − β` exceeds
`π/2`, so the signed area appears with the OPPOSITE sign; the orientation vertex
`P₂` (negative side) still pins the half-space to chord 3. -/
theorem face3 {t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ0 : 0 < γ) (hsum : α + β + γ = π)
    (w : ℝ × ℝ) :
    (0 < sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ + 2 * α))
        (circlePoint 1 (t + 2 * γ)) *
      sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ + 2 * α)) w)
      ↔ w ∈ chordHalfplane 1 (t + 2 * γ + 2 * α + β) β := by
  have hπ : 0 < π := Real.pi_pos
  have hsinβ : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 (by linarith)
  have hw := sareaP1P3 (t := t) (α := α) (β := β) (γ := γ) hsum w
  have hP2 := sareaP1P3 (t := t) (α := α) (β := β) (γ := γ) hsum (circlePoint 1 (t + 2 * γ))
  have hinc := (inscribedTriangle_vertex_incidence (R := 1) (t := t)
      one_pos hα0 hβ0 hγ0 hsum).2.1.2.2
  simp only [chordHalfplane, Set.mem_setOf_eq, one_mul] at hinc ⊢
  have hneg : sarea (circlePoint 1 t) (circlePoint 1 (t + 2 * γ + 2 * α))
      (circlePoint 1 (t + 2 * γ)) < 0 := by
    rw [hP2]
    have : (circlePoint 1 (t + 2 * γ)).1 * Real.cos (t + 2 * γ + 2 * α + β)
        + (circlePoint 1 (t + 2 * γ)).2 * Real.sin (t + 2 * γ + 2 * α + β) - Real.cos β < 0 := by
      linarith [hinc]
    nlinarith [hsinβ, this]
  rw [hw, mul_pos_iff]
  constructor
  · rintro (⟨ha, _⟩ | ⟨_, hb⟩)
    · exact absurd ha (not_lt.2 hneg.le)
    · nlinarith [hsinβ]
  · intro hX
    exact Or.inr ⟨hneg, by nlinarith [hsinβ]⟩

/-! ### The region identity -/

end QOU.Archimedean
