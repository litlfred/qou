import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.HasDerivAtFZ
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral
import QOU.Transcendental.MassTheory.DirichletLChiMinus3DoubleIntegral.VolFigureEightSeriesEqDoubleIntegral
import QOU.Core.ZagierCaseCCertificate

/-!
# `ZagierCaseCDifferentialEquation`, step 11 of 14: `hasDerivAt_F1Z`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_F1Z
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- **`F″ = ∫∫ ∂ₓ²R`** for `x < 1/9`. -/
theorem hasDerivAt_F1Z {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : HasDerivAt F1Z (F2Z x₀) x₀ := by
  have hasDerivAt_RxF {s t x : ℝ} (hQ : QF s t x ≠ 0) :
      HasDerivAt (fun x => RxF s t x) (RxxF s t x) x := by
    have hq : HasDerivAt (fun x => QF s t x) (-cF s t) x := by
      have := (hasDerivAt_id x).const_mul (cF s t)
      unfold QF
      convert (hasDerivAt_const x ((1 + uF s t) ^ 2)).fun_sub this using 1
      all_goals first | rfl | ring | (funext y; simp) | simp
    have := (hasDerivAt_const x ((1 + uF s t) * cF s t)).div (hq.pow 2) (pow_ne_zero 2 hQ)
    unfold RxF RxxF
    convert this using 1
    simp only [Pi.pow_apply]
    field_simp
    ring
  set ε := min ((1 / 9 - x₀) / 2) (1 / 18) with hε
  have hε0 : 0 < ε := eps_pos hx₀
  have hball : ∀ x ∈ Metric.ball x₀ ε, x < 1 / 9 := fun x hx => by
    have := ball_bound hx₀ hx; linarith
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict SQ)
    (F := fun x p => RxF p.2 p.1 x) (F' := fun x p => RxxF p.2 p.1 x) (x₀ := x₀)
    (bound := fun _ => 486 / (9 * ε) ^ 3) (Metric.ball_mem_nhds x₀ hε0)
    (Filter.eventually_of_mem (Metric.ball_mem_nhds x₀ hε0) (fun x hx =>
      (cont_RxF_on (hball x hx)).aestronglyMeasurable measurableSet_SQ))
    ((cont_RxF_on hx₀).integrableOn_compact (μ := volume) isCompact_SQ)
    ((cont_RxxF_on hx₀).aestronglyMeasurable measurableSet_SQ)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      have hQ := QF_ge hs ht eps_le (ball_bound hx₀ hx)
      have hu := uF_bounds hs ht
      have hc0 := cF_nonneg hs ht
      have hc9 := cF_le hs ht
      have h9 : 0 < 9 * ε := by positivity
      have hQp : 0 < QF p.2 p.1 x := lt_of_lt_of_le h9 hQ
      unfold RxxF
      rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg (mul_nonneg (mul_nonneg (by norm_num)
        (by linarith)) (sq_nonneg _)) (pow_pos hQp 3).le)]
      rw [div_le_div_iff₀ (pow_pos hQp 3) (pow_pos h9 3)]
      have : (9 * ε) ^ 3 ≤ QF p.2 p.1 x ^ 3 := pow_le_pow_left₀ h9.le hQ 3
      have hc2 : cF p.2 p.1 ^ 2 ≤ 81 := by nlinarith
      have h486 : 2 * (1 + uF p.2 p.1) * cF p.2 p.1 ^ 2 ≤ 486 := by nlinarith
      nlinarith [mul_le_mul h486 this (by positivity) (by norm_num)]))
    (integrable_const _)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      exact hasDerivAt_RxF (QF_pos hs ht (hball x hx)).ne'))
  exact key.2

end

end QOU.Transcendental.Volumes.ZagierC
