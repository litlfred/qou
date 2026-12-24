import QOU.Transcendental.HyperbolicVolume.Geometry

set_option autoImplicit false

/-!
# Edge functions of a fan: `cross_antisymm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `cross_antisymm`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- The open triangle `(o, v_i, v_j)` when it is positively oriented. -/
def posFan (o vi vj : ℂ) : Set ℂ :=
  {w | 0 < cross (vi - o) (w - o) ∧ cross (vj - o) (w - o) < 0 ∧ 0 < cross (vj - vi) (w - vi)}

/-- The open triangle `(o, v_i, v_j)` when it is negatively oriented. -/
def negFan (o vi vj : ℂ) : Set ℂ :=
  {w | cross (vi - o) (w - o) < 0 ∧ 0 < cross (vj - o) (w - o) ∧ cross (vj - vi) (w - vi) < 0}

theorem cross_antisymm (a b : ℂ) : cross a b = -cross b a := by simp only [cross_eq]; ring

end QOU.HyperbolicVolume
