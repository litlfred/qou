import QOU.Transcendental.HyperbolicVolume.Edges
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.ClausenNonneg

set_option autoImplicit false

/-!
# The volume over a triangle: `barycentric`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `barycentric`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- The closed triangle `(v₁, v₂, v₃)`, positively oriented. -/
def triangle (v1 v2 v3 : ℂ) : Set ℂ :=
  {w | 0 ≤ cross (v2 - v1) (w - v1) ∧ 0 ≤ cross (v3 - v2) (w - v2) ∧ 0 ≤ cross (v1 - v3) (w - v3)}

/-- The open triangle. -/
def openTriangle (v1 v2 v3 : ℂ) : Set ℂ :=
  {w | 0 < cross (v2 - v1) (w - v1) ∧ 0 < cross (v3 - v2) (w - v2) ∧ 0 < cross (v1 - v3) (w - v3)}

/-- Barycentric coordinates: `e₂₃ (v₁ − o) + e₃₁ (v₂ − o) + e₁₂ (v₃ − o) = (e₁₂ + e₂₃ + e₃₁)(w − o)`. -/
theorem barycentric (o v1 v2 v3 w : ℂ) :
    (cross (v3 - v2) (w - v2) : ℂ) * (v1 - o) + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o)
        + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)
      = ((cross (v2 - v1) (w - v1) + cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3) : ℝ) : ℂ)
        * (w - o) := by
  apply Complex.ext <;> simp [cross_eq] <;> ring

end QOU.HyperbolicVolume
