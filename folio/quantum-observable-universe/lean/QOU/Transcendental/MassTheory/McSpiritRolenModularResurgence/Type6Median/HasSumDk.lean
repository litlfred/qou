import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.Hdd

/-!
# The median sum of the Type-6 series: `hasSum_dk`

A step of `Type6Median`.

Archimedean step: T2 hasSum_dk
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem hasSum_dk (N : ℕ) {x : ℂ} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => if N ≤ n then kk n * x ^ n else 0) (dk N x) := by
  refine ((hasSum_geomKer N hx).sub (hasSum_geomKer N (x := -x) (by rwa [norm_neg]))).congr_fun
    fun n => ?_
  split_ifs
  · rw [kk, neg_pow x]; ring
  · simp

end QOU.MassTheory.McSpiritRolenModularResurgence
