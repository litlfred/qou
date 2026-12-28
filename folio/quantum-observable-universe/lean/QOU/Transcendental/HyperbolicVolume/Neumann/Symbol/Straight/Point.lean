import QOU.Core.StraightPoint
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The points of a straight simplex in the upper half space

Archimedean step: T1 contDiffOn_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint

variable {n : ℕ}

/-- The point with the barycentric coordinates `q` of the straight simplex with the vertices `v`. An ideal vertex has the height `0`. -/
noncomputable def straightPt (v : Fin (n + 1) → Fin 3 → ℝ) (q : Fin n → ℝ) : Fin 3 → ℝ := ![meanCoord v q 0, meanCoord v q 1, Real.sqrt (rad v q)]

/-- **A straight simplex is smooth** where the height is positive, and its faces are straight. -/
theorem contDiffOn_straightPt (v : Fin (n + 1) → Fin 3 → ℝ) : IsOpen {q | 0 < rad v q} ∧ ContDiffOn ℝ (⊤ : ℕ∞) (straightPt v) {q | 0 < rad v q} ∧
    ∀ (v : Fin 4 → Fin 3 → ℝ) i r, straightPt v (face i r) = straightPt (v ∘ i.succAbove) r := by
  have hb : ∀ i, ContDiff ℝ (⊤ : ℕ∞) fun q : Fin n → ℝ => baryCoord q i := fun i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · show ContDiff ℝ _ fun q : Fin n → ℝ => 1 - ∑ j, q j
      fun_prop
    · show ContDiff ℝ _ fun q : Fin n → ℝ => q j
      fun_prop
  have hl : ∀ k, ContDiff ℝ (⊤ : ℕ∞) fun q => meanCoord v q k := fun k => ContDiff.sum fun i _ => (hb i).mul contDiff_const
  have hr : ContDiff ℝ (⊤ : ℕ∞) (rad v) := ((ContDiff.sum fun i _ => (hb i).mul contDiff_const).sub ((hl 0).pow 2)).sub ((hl 1).pow 2)
  refine ⟨isOpen_lt continuous_const hr.continuous, contDiffOn_pi.2 fun k => ?_, fun v i r => ?_⟩
  · fin_cases k
    · exact (hl 0).contDiffOn
    · exact (hl 1).contDiffOn
    · exact hr.contDiffOn.sqrt fun q hq => (show 0 < rad v q from hq).ne'
  · obtain ⟨h1, h2⟩ := meanCoord_rad_face v i r
    rw [straightPt, straightPt, h1, h1, h2]

end QOU.HyperbolicVolume.Neumann
