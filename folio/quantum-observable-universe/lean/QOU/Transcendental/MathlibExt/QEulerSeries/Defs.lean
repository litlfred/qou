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

variable {𝕜 : Type*} [NormedField 𝕜]

/-- `(z;q)_∞ = ∏_{n ≥ 0} (1 − z qⁿ)`. -/
noncomputable def pochInf (q z : 𝕜) : 𝕜 := ∏' n : ℕ, (1 - z * q ^ n)

/-- The `n`-th term `zⁿ/(q;q)_n`. -/
noncomputable def recTerm (q z : 𝕜) (n : ℕ) : 𝕜 := z ^ n / qPoch q n

/-- The `n`-th term `(−1)ⁿ q^{n(n−1)/2} zⁿ/(q;q)_n`. -/
noncomputable def eulerTerm (q z : 𝕜) (n : ℕ) : 𝕜 := (-1) ^ n * q ^ tri n * z ^ n / qPoch q n

end MathlibExt.QEulerSeries
