/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# `(x; q)_∞` is continuous in `x`

Archimedean step: T3 `continuous_qPochInf`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

/-- `(x; q)_∞` is continuous in `x`. -/
theorem continuous_qPochInf {q : ℂ} (hq : ‖q‖ < 1) : Continuous fun x => qPochInf x q := by
  rw [continuous_iff_continuousAt]
  intro x₀
  have h := Summable.hasProdLocallyUniformlyOn_nat_one_add (R := ℂ) (f := fun n x => -(x * q ^ n)) (K := ball x₀ 1)
    isOpen_ball (u := fun n => (‖x₀‖ + 1) * ‖q‖ ^ n)
    ((summable_geometric_of_lt_one (norm_nonneg _) hq).mul_left _)
    (Eventually.of_forall fun n x hx => by
      rw [norm_neg, norm_mul, norm_pow]
      have h1 := norm_sub_norm_le x x₀
      rw [mem_ball, dist_eq_norm] at hx
      exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)) (fun n => by fun_prop)
  have h2 := (hasProdLocallyUniformlyOn_iff_tendstoLocallyUniformlyOn.1 h).continuousOn
    (Frequently.of_forall fun s => by fun_prop)
  have h3 := h2.continuousAt (isOpen_ball.mem_nhds (mem_ball_self one_pos))
  exact h3.congr (Eventually.of_forall fun x => by simp only [qPochInf, sub_eq_add_neg])

end Complex.Faddeev
