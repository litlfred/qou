import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# The uncapped and capped edge share agree when there are at most as many triangles as edges

Generic part of `QOU.Transcendental.Nuclear.EdgeShareIsMarkovPowerOfCellsUncapped`: for any base type
carrying a real-exponent power operation, `zD ^ x = zD ^ min 1 x` once `x ≤ 1`. No property of the power
operation is used, so no archimedean step is needed here.
-/

namespace QOU.Nuclear

/-- The uncapped and capped shares agree exactly when there are at most as many triangles as edges. -/
theorem uncapped_eq_capped_of_le {R : Type*} [Pow R ℝ] {zD : R} {nEdges nTri : ℕ} {x : ℝ}
    (hx : x = (nTri : ℝ) / (nEdges : ℝ)) (h : nTri ≤ nEdges) (hE : 0 < nEdges) :
    zD ^ x = zD ^ (min (1 : ℝ) x) := by
  have : x ≤ 1 := by
    rw [hx, div_le_one (by exact_mod_cast hE)]; exact_mod_cast h
  rw [min_eq_right this]

end QOU.Nuclear
