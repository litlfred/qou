import QOU.Transcendental.MassTheory.IdealBoundaryGeodesicPlane
import QOU.Transcendental.MassTheory.OrthoschemeTiling

/-!
# `IdealTetFromVertices`, step 1 of 4: `sarea_circlePoint_unit`

Split from `QOU.Transcendental.MassTheory.IdealTetFromVertices` so that each module carries one archimedean step
(issue #12834). The file's overview is in `IdealTetFromVertices.lean`.

Archimedean step: T3 sarea_circlePoint_unit
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-! ### The signed-area reduction — the one geometric identity everything rests on -/

/-- **The signed area of a unit-circle chord against a point is `2 sin ψ (cos ψ − w·nθ)`.**

For two points of the unit circle at central angles `u` and `u + 2ψ`, the chord's
perpendicular-bisector direction is `u + ψ` and it subtends half-angle `ψ`.  Testing
any `w` against the chord (its signed area) is `2 sin ψ` times `cos ψ − w·(cos(u+ψ),
sin(u+ψ))` — i.e. `2 sin ψ` times exactly the functional the chord half-plane
`{w · (cos(u+ψ), sin(u+ψ)) < cos ψ}` compares to `0`.  This is the bridge from the
vertex-defined `sarea` half-spaces (File A1) to the chord half-planes
(`OrthoschemeTiling`): it lets File A3 derive the chords from the faces. -/
theorem sarea_circlePoint_unit (u ψ : ℝ) (w : ℝ × ℝ) :
    sarea (circlePoint 1 u) (circlePoint 1 (u + 2 * ψ)) w
      = 2 * Real.sin ψ * (Real.cos ψ - (w.1 * Real.cos (u + ψ) + w.2 * Real.sin (u + ψ))) := by
  simp only [sarea, circlePoint]
  have e1 : Real.cos (u + 2 * ψ) = Real.cos (u + ψ) * Real.cos ψ - Real.sin (u + ψ) * Real.sin ψ := by
    rw [show u + 2 * ψ = (u + ψ) + ψ by ring, Real.cos_add]
  have e2 : Real.sin (u + 2 * ψ) = Real.sin (u + ψ) * Real.cos ψ + Real.cos (u + ψ) * Real.sin ψ := by
    rw [show u + 2 * ψ = (u + ψ) + ψ by ring, Real.sin_add]
  have e3 : Real.cos u = Real.cos (u + ψ) * Real.cos ψ + Real.sin (u + ψ) * Real.sin ψ := by
    have h := Real.cos_sub (u + ψ) ψ; rw [show (u + ψ) - ψ = u by ring] at h; exact h
  have e4 : Real.sin u = Real.sin (u + ψ) * Real.cos ψ - Real.cos (u + ψ) * Real.sin ψ := by
    have h := Real.sin_sub (u + ψ) ψ; rw [show (u + ψ) - ψ = u by ring] at h; exact h
  rw [e1, e2, e3, e4]
  linear_combination (2 * Real.sin ψ * Real.cos ψ) * Real.sin_sq_add_cos_sq (u + ψ)

/-! ### The hemisphere face, oriented toward `∞` -/

end QOU.Archimedean
