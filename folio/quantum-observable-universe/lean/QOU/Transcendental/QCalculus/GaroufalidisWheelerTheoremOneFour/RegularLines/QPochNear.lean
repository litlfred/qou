/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.StateLineEqSeries
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticTsum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qPoch_near`

Lines through `0` along which the state integral converges.

Archimedean step: T3 `qPoch_near`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open MathlibExt.QPochhammerTheta (qPochInf)

variable {ι : Type*} [Fintype ι]

theorem qPoch_near {x q : ℂ} (hq : ‖q‖ < 1) : ‖qPochInf x q - 1‖ ≤ Real.exp (‖x‖ * (1 - ‖q‖)⁻¹) - 1 := by
  have hs : Summable fun n : ℕ => ‖-(x * q ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]; exact (summable_geometric_of_lt_one (norm_nonneg _) hq).mul_left _
  have hm : Multipliable fun n : ℕ => 1 + -(x * q ^ n) := multipliable_one_add_of_summable hs
  have h1 := (hm.hasProd.sub_const 1).norm
  have h2 : HasSum (fun n : ℕ => ‖-(x * q ^ n)‖) (‖x‖ * (1 - ‖q‖)⁻¹) := by
    simp only [norm_neg, norm_mul, norm_pow]; exact (hasSum_geometric_of_lt_one (norm_nonneg _) hq).mul_left _
  have e1 : qPochInf x q = ∏' n : ℕ, (1 + -(x * q ^ n)) := by simp only [qPochInf, sub_eq_add_neg]
  rw [e1]
  refine le_of_tendsto h1 (Eventually.of_forall fun s => ?_)
  refine (s.norm_prod_one_add_sub_one_le _).trans (sub_le_sub_right (Real.exp_le_exp.2 ?_) _)
  exact sum_le_hasSum s (fun _ _ => norm_nonneg _) h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
