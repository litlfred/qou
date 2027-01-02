import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.BallBound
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
# `ZagierCaseCDifferentialEquation`, step 10 of 14: `hasDerivAt_FZ`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_FZ
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- **`F′ = ∫∫ ∂ₓR`** for `x < 1/9`. -/
theorem hasDerivAt_FZ {x₀ : ℝ} (hx₀ : x₀ < 1 / 9) : HasDerivAt FZ (F1Z x₀) x₀ := by
  have hasDerivAt_RF {s t x : ℝ} (hQ : QF s t x ≠ 0) :
      HasDerivAt (fun x => RF s t x) (RxF s t x) x := by
    have hq : HasDerivAt (fun x => QF s t x) (-cF s t) x := by
      have := (hasDerivAt_id x).const_mul (cF s t)
      unfold QF
      convert (hasDerivAt_const x ((1 + uF s t) ^ 2)).fun_sub this using 1 <;> try (funext; simp only [id, Pi.mul_apply, Pi.add_apply, Pi.sub_apply, Pi.pow_apply, Pi.div_apply, Function.comp_apply]; done)
      simp
    have := (hasDerivAt_const x (1 + uF s t)).div hq hQ
    unfold RF RxF
    convert this using 1
    ring
  set ε := min ((1 / 9 - x₀) / 2) (1 / 18) with hε
  have hε0 : 0 < ε := eps_pos hx₀
  have hball : ∀ x ∈ Metric.ball x₀ ε, x < 1 / 9 := fun x hx => by
    have := ball_bound hx₀ hx; linarith
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict SQ)
    (F := fun x p => RF p.2 p.1 x) (F' := fun x p => RxF p.2 p.1 x) (x₀ := x₀)
    (bound := fun _ => 27 / (9 * ε) ^ 2) (Metric.ball_mem_nhds x₀ hε0)
    (Filter.eventually_of_mem (Metric.ball_mem_nhds x₀ hε0) (fun x hx =>
      (cont_RF_on (hball x hx)).aestronglyMeasurable measurableSet_SQ))
    ((cont_RF_on hx₀).integrableOn_compact (μ := volume) isCompact_SQ)
    ((cont_RxF_on hx₀).aestronglyMeasurable measurableSet_SQ)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      have hQ := QF_ge hs ht eps_le (ball_bound hx₀ hx)
      have hu := uF_bounds hs ht
      have hc0 := cF_nonneg hs ht
      have hc9 := cF_le hs ht
      have h9 : 0 < 9 * ε := by positivity
      have hQp : 0 < QF p.2 p.1 x := lt_of_lt_of_le h9 hQ
      unfold RxF
      rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg (mul_nonneg (by linarith) hc0) (sq_nonneg _))]
      rw [div_le_div_iff₀ (pow_pos hQp 2) (pow_pos h9 2)]
      have : (9 * ε) ^ 2 ≤ QF p.2 p.1 x ^ 2 := pow_le_pow_left₀ h9.le hQ 2
      have h27 : (1 + uF p.2 p.1) * cF p.2 p.1 ≤ 27 := by nlinarith
      nlinarith [mul_le_mul h27 this (by positivity) (by norm_num)]))
    (integrable_const _)
    (ae_restrict_of_forall_mem measurableSet_SQ (fun p hp x hx => by
      obtain ⟨hs, ht⟩ := mem_SQ hp
      exact hasDerivAt_RF (QF_pos hs ht (hball x hx)).ne'))
  exact key.2

end

end QOU.Transcendental.Volumes.ZagierC
