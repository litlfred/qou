import QOU.Transcendental.MathlibExt.QEulerSeries.EulerTermStep

/-!
# `QEulerSeries`, step 7 of 21: `summable_recTerm`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 summable_recTerm
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

theorem summable_recTerm {q z : 𝕜} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) :
    Summable fun n => ‖recTerm q z n‖ :=
  summable_of_step hq hz tendsto_const_nhds (recTerm_step hq z)

end MathlibExt.QEulerSeries
