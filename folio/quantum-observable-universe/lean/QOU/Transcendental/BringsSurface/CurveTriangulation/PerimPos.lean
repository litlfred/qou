import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# The shape of a triangle in the plane

Archimedean step: T3 `perim_pos`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- The perimeter of the triangle with vertices `0`, `P`, `Q`. -/
noncomputable def perim (P Q : ℂ) : ℝ := ‖P‖ + ‖Q‖ + ‖P - Q‖

/-- The point of the standard triangle given by the side lengths of the triangle `0, P, Q`. -/
noncomputable def fold (P Q : ℂ) : Fin 3 → ℝ :=
  ![(‖Q‖ + ‖P - Q‖ - ‖P‖) / perim P Q, (‖P‖ + ‖P - Q‖ - ‖Q‖) / perim P Q,
    (‖P‖ + ‖Q‖ - ‖P - Q‖) / perim P Q]

/-- Twice the signed area of the triangle `0, Q, P`. -/
noncomputable def area (P Q : ℂ) : ℝ := (P * conj Q).im

/-- The perimeter is positive unless all corners agree. -/
theorem perim_pos {P Q : ℂ} (h : P ≠ 0 ∨ Q ≠ 0) : 0 < perim P Q := by
  unfold perim
  rcases h with h | h
  · have := norm_pos_iff.2 h; positivity
  · have := norm_pos_iff.2 h; positivity

end QOU.Brings.TriangleFold
