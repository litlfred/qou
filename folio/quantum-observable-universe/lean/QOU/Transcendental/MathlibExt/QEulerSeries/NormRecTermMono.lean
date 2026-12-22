import QOU.Transcendental.MathlibExt.QEulerSeries.InvPochInf

/-!
# `QEulerSeries`, step 20 of 21: `norm_recTerm_mono`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 norm_recTerm_mono
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

omit [CompleteSpace 𝕜] in
/-- `‖zⁿ/(q;q)_n‖` grows with `‖z‖`. -/
theorem norm_recTerm_mono (q : 𝕜) {z w : 𝕜} (h : ‖z‖ ≤ ‖w‖) (n : ℕ) :
    ‖recTerm q z n‖ ≤ ‖recTerm q w n‖ := by
  rw [recTerm, recTerm, norm_div, norm_div, norm_pow, norm_pow]
  exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg z) h n) (norm_nonneg _)

end MathlibExt.QEulerSeries
