import QOU.Transcendental.MathlibExt.QEulerSeries.RecTermStep

/-!
# `QEulerSeries`, step 6 of 21: `eulerTerm_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 eulerTerm_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

theorem eulerTerm_step {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) (n : ℕ) :
    eulerTerm q z (n + 1) * (1 - q ^ (n + 1)) = -(z * q ^ n) * eulerTerm q z n := by
  have h1 := qPoch_ne_zero hq n
  have h2 := one_sub_pow_ne_zero hq n
  rw [eulerTerm, eulerTerm, qPoch_succ, tri_succ]
  field_simp
  ring

end MathlibExt.QEulerSeries
