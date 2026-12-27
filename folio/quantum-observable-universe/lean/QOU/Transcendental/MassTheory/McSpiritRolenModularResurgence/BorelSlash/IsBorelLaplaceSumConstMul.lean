import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSlash.IsBorelLaplaceSumAdd

/-!
# McSpirit–Rolen, Theorem 1.5: operations on Borel–Laplace sums: `IsBorelLaplaceSum.const_mul`

A step of `BorelSlash`.

Archimedean step: T2 IsBorelLaplaceSum.const_mul
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- Scalar multiples of Borel–Laplace sums. -/
theorem IsBorelLaplaceSum.const_mul {φ : PowerSeries ℂ} {θ : ℝ} {z s : ℂ}
    (h : IsBorelLaplaceSum φ θ z s) (K : ℂ) :
    IsBorelLaplaceSum (PowerSeries.C K * φ) θ z (K * s) := by
  obtain ⟨h0, B, hg, ha, hi, rfl⟩ := h
  have e : laplaceIntegrand (fun u => K * B u) θ z = fun t => K * laplaceIntegrand B θ z t := by
    funext t; simp only [laplaceIntegrand]; ring
  refine ⟨h0, fun u => K * B u, ⟨analyticAt_const.mul hg.1, ?_⟩,
    fun t ht => analyticAt_const.mul (ha t ht), ?_, ?_⟩
  · filter_upwards [hg.2] with u h1
    refine (h1.mul_left K).congr_fun fun n => ?_
    simp only [coeff_borel_one', PowerSeries.coeff_C_mul]; ring
  · rw [e]; exact hi.const_mul K
  · rw [e, integral_const_mul]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
