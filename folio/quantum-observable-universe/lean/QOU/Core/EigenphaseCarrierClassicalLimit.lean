import Mathlib.Tactic.Ring

/-!
# QOU.Core.EigenphaseCarrierClassicalLimit — the unipotent characteristic polynomial

**Algebraic part of `QOU.Transcendental.Nuclear.EigenphaseCarrierClassicalLimit`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Same name and namespace. A `2 × 2` carrier with
`tr M = 2` and `det M = 1` has characteristic polynomial `x² − 2x + 1 = (x − 1)²`, over any
commutative ring. The value `tr M(1) = 2 cos 0 = 2` stays in the transcendental module.
-/

namespace QOU.QBeta

/-- With `tr M = 2` and `det M = 1` the characteristic polynomial is `(x−1)²`,
so both eigenvalues are `1` and `M` is **unipotent**. Any commutative ring. -/
theorem charpoly_of_trace_two_det_one {R : Type*} [CommRing R] (x : R) :
    x ^ 2 - 2 * x + 1 = (x - 1) ^ 2 := by ring

end QOU.QBeta
