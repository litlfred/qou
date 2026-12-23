import QOU.Transcendental.MathlibExt.QEulerSeries.SummableRecTerm

/-!
# `QEulerSeries`, step 8 of 21: `summable_eulerTerm`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 summable_eulerTerm
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

theorem summable_eulerTerm {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    Summable fun n => ‖eulerTerm q z n‖ := by
  refine summable_of_step (l := 0) hq one_pos ?_ (eulerTerm_step hq z)
  simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul z).norm

end MathlibExt.QEulerSeries
