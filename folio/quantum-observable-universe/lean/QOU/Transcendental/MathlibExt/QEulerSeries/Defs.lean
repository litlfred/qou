import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.QRothe

/-!
# `QEulerSeries`: definitions

The overview is in `QEulerSeries.lean`.
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]

/-- `(z;q)_∞ = ∏_{n ≥ 0} (1 − z qⁿ)`. -/
noncomputable def pochInf (q z : A) : A := ∏' n : ℕ, (1 - z * q ^ n)

/-- The `n`-th term `zⁿ/(q;q)_n`; when `(q;q)_n` is not a unit the value is `0`. -/
noncomputable def recTerm (q z : A) (n : ℕ) : A := z ^ n * Ring.inverse (qPoch q n)

/-- The `n`-th term `(−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n`. -/
noncomputable def eulerTerm (q z : A) (n : ℕ) : A := (-1) ^ n * q ^ tri n * z ^ n * Ring.inverse (qPoch q n)

end MathlibExt.QEulerSeries
