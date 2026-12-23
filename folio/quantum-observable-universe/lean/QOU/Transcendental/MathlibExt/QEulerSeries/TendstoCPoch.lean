import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoScaled

/-!
# `QEulerSeries`, step 10 of 21: `tendsto_cPoch`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tendsto_cPoch
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A] [NormOneClass A]
variable [CompleteSpace A]

theorem tendsto_cPoch {q : A} (hq : ‖q‖ < 1) (z : A) :
    Tendsto (fun N => cPoch q z N) atTop (𝓝 (pochInf q z)) := by
  have hs : Summable fun n : ℕ => ‖-(z * q ^ n)‖ := by
    simp only [norm_neg]
    exact ((summable_norm_geometric_of_norm_lt_one hq).mul_left ‖z‖).of_nonneg_of_le
      (fun _ => norm_nonneg _) fun _ => norm_mul_le _ _
  have hm : Multipliable fun n : ℕ => (1 - z * q ^ n) := by
    simpa [sub_eq_add_neg] using multipliable_one_add_of_summable hs
  exact hm.tendsto_prod_tprod_nat

end MathlibExt.QEulerSeries
