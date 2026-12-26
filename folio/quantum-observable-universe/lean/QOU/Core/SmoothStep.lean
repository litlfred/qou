import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Unbundled.Basic
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The smooth step polynomial over a commutative ring

`sprof t = 3 t² − 2 t³` takes `0` to `0` and `1` to `1`. Over an ordered commutative ring it maps the interval
`[0, 1]` to itself: `sprof w = w² (3 − 2 w)` and `1 − sprof w = (1 − w)² (1 + 2 w)`.

Its derivative `6 t (1 − t)` is zero at both ends, so it reparametrises paths in such a way that they can be joined
without a corner. That use is in `QOU/Transcendental/MassTheory/HyperbolicMetric.lean`
(per-theorem transcendental strangler, bean `qou-tnz6`).
-/

set_option autoImplicit false

namespace QOU.Core.SmoothStep

variable {R : Type*} [CommRing R]

/-- Smooth monotone reparametrisation profile `s(t) = 3t² − 2t³`. -/
def sprof (t : R) : R := 3 * t ^ 2 - 2 * t ^ 3

theorem sprof_zero : sprof (0 : R) = 0 := by unfold sprof; ring

theorem sprof_one : sprof (1 : R) = 1 := by unfold sprof; ring

/-- `sprof` maps `[0, 1]` into `[0, 1]`: `sprof w = w² (3 − 2w) ≥ 0` and `1 − sprof w = (1 − w)² (1 + 2w) ≥ 0`. -/
theorem sprof_mem [LinearOrder R] [IsStrictOrderedRing R] {w : R} (hw : w ∈ Set.Icc (0 : R) 1) :
    sprof w ∈ Set.Icc (0 : R) 1 := by
  obtain ⟨h0, h1⟩ := hw
  constructor
  · rw [show sprof w = w ^ 2 * (3 - 2 * w) by unfold sprof; ring]
    exact mul_nonneg (sq_nonneg w) (by linarith)
  · rw [← sub_nonneg, show 1 - sprof w = (1 - w) ^ 2 * (1 + 2 * w) by unfold sprof; ring]
    exact mul_nonneg (sq_nonneg _) (by linarith)

end QOU.Core.SmoothStep
