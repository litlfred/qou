import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianUnique
import QOU.Transcendental.MathlibExt.MedianSum.MomentEq
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# `hasGerm_poly_add_kerSum`

A step of `MedianRay`.

Archimedean step: T2 hasGerm_poly_add_kerSum
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

/-- The series `K Σ bc(p,n) M_n w^n`. -/
noncomputable def raySeries (G : ℂ → ℂ) (p : ℝ) (K : ℂ) : PowerSeries ℂ :=
  PowerSeries.mk fun n => K * (bc p n * moment G p n)

/-- A polynomial plus a kernel sum has the expected germ. -/
theorem hasGerm_poly_add_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ}
    {k : ℕ → ℂ} {C : ℝ} (hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖R x‖ ≤ C * ‖x‖ ^ ℓ)
    (hd : ∀ x : ℂ, ‖x‖ < 1 → AnalyticAt ℂ R x)
    (hk : ∀ x : ℂ, ‖x‖ < 1 → HasSum (fun n => if ℓ ≤ n then k n * x ^ n else 0) (R x))
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) {ψ : PowerSeries ℂ} {K : ℂ}
    (hψ : ∀ n, ℓ ≤ n → PowerSeries.coeff n ψ = K * (k n * ∑' m : ℕ, b m / (α * m) ^ (n + 1))) :
    HasGerm ψ fun u => (∑ n ∈ Finset.range ℓ, PowerSeries.coeff n ψ * u ^ n) +
      K * kerSum b α R u := by
  constructor
  · refine AnalyticAt.add (by fun_prop) (analyticAt_const.mul
      (analyticAt_kerSum hb0 hα hR hd hb fun m _ _ => ?_))
    rw [zero_div]; exact hd 0 (by simp)
  · have : 0 < ‖α‖ := norm_pos_iff.2 hα
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (half_pos this)] with u hu
    have h1 := (hasSum_kerSum hb0 hα hk hb (mem_ball_zero_iff.1 hu).le).mul_left K
    have h2 : HasSum (fun n => if n < ℓ then PowerSeries.coeff n ψ * u ^ n else 0)
        (∑ n ∈ Finset.range ℓ, PowerSeries.coeff n ψ * u ^ n) := by
      have h3 : ∑ n ∈ Finset.range ℓ, PowerSeries.coeff n ψ * u ^ n =
          ∑ n ∈ Finset.range ℓ, if n < ℓ then PowerSeries.coeff n ψ * u ^ n else 0 :=
        Finset.sum_congr rfl fun n hn => (if_pos (Finset.mem_range.1 hn)).symm
      rw [h3]
      exact hasSum_sum_of_ne_finset_zero fun n hn => if_neg (by simpa using hn)
    refine (h2.add h1).congr_fun fun n => ?_
    by_cases hn : ℓ ≤ n
    · rw [if_neg (not_lt.2 hn), if_pos hn, hψ n hn]; ring
    · rw [if_pos (not_le.1 hn), if_neg hn]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
