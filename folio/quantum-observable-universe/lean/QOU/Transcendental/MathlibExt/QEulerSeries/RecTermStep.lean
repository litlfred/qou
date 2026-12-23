import QOU.Transcendental.MathlibExt.QEulerSeries.SummableOfStep

/-!
# `QEulerSeries`, step 5 of 21: `recTerm_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 recTerm_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

theorem recTerm_step {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) (n : ℕ) :
    recTerm q z (n + 1) * (1 - q ^ (n + 1)) = z * recTerm q z n := by
  have h1 := qPoch_ne_zero hq n
  have h2 := one_sub_pow_ne_zero hq n
  rw [recTerm, recTerm, qPoch_succ]
  field_simp
  ring

end MathlibExt.QEulerSeries
