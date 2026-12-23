import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoScaled

/-!
# `QEulerSeries`, step 10 of 21: `tendsto_cPoch`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tendsto_cPoch
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

theorem tendsto_cPoch {q : 𝕜} (hq : ‖q‖ < 1) (z : 𝕜) :
    Tendsto (fun N => cPoch q z N) atTop (𝓝 (pochInf q z)) := by
  have hs : Summable fun n : ℕ => ‖-(z * q ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]
    exact (summable_geometric_of_lt_one (norm_nonneg q) hq).mul_left _
  have hm : Multipliable fun n : ℕ => (1 - z * q ^ n) := by
    simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs
  exact hm.tendsto_prod_tprod_nat

end MathlibExt.QEulerSeries
