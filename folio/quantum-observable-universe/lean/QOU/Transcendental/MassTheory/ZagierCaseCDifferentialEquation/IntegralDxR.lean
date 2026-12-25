import QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation.IntegrableDBF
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
# `ZagierCaseCDifferentialEquation`, step 4 of 14: `integral_DxR`

Split from `QOU.Transcendental.MassTheory.ZagierCaseCDifferentialEquation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_DxR
-/

set_option autoImplicit false


namespace QOU.Transcendental.Volumes.ZagierC

open Polynomial MeasureTheory intervalIntegral Set
noncomputable section
attribute [local irreducible] dAF dBF AF BF aF bF asF btF QsF QtF QF DxR

/-- **`∫₀¹∫₀¹ 𝒟ₓR ds dt = −2` for every `x < 1/9`.** -/
theorem integral_DxR {x : ℝ} (hx : x < 1 / 9) :
    ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, DxR s t x = -2 := by
  have integral_dBF_t {s x : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
      ∫ t in (0 : ℝ)..1, dBF s t x = BF s 1 x - BF s 0 x := by
    have hasDerivAt_BF_t {s t x : ℝ} (hQ : QF s t x ≠ 0) :
        HasDerivAt (fun t => BF s t x) (dBF s t x) t := by
      have hb := (bPolyT s x).hasDerivAt t
      have hq := (((QPolyT s x).hasDerivAt t).pow 2).const_mul 12
      simp only [bPolyT_eval, bPolyT_deriv, QPolyT_eval, QPolyT_deriv] at hb hq
      have hne : (12 * QF s t x ^ 2) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
      have := hb.div hq hne
      unfold BF dBF
      convert this using 1
      simp only [Pi.pow_apply]
      field_simp
      ring
    refine integral_eq_sub_of_hasDerivAt (f := fun t => BF s t x) ?_ ?_
    · intro t ht
      exact hasDerivAt_BF_t (QF_pos hs (mem_Icc_of_uIcc ht) hx).ne'
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      have := continuousOn_dBF hx
      exact this.comp (Continuous.continuousOn (f := fun t : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop))
        (fun t ht => ⟨hs, ht⟩)
  have continuousOn_dAF {x : ℝ} (hx : x < 1 / 9) :
      ContinuousOn (fun p : ℝ × ℝ => dAF p.1 p.2 x) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    have cont_QsF (x : ℝ) : Continuous fun p : ℝ × ℝ => QsF p.1 p.2 x := by unfold QsF; fun_prop
    have cont_asF (x : ℝ) : Continuous fun p : ℝ × ℝ => asF p.1 p.2 x := by unfold asF; fun_prop
    have cont_aF (x : ℝ) : Continuous fun p : ℝ × ℝ => aF p.1 p.2 x := by unfold aF; fun_prop
    unfold dAF
    apply ContinuousOn.div
    · exact (((cont_asF x).mul (cont_QF x)).sub ((continuous_const.mul (cont_aF x)).mul
        (cont_QsF x))).continuousOn
    · exact (continuous_const.mul ((cont_QF x).pow 3)).continuousOn
    · rintro ⟨s, t⟩ ⟨hs, ht⟩
      exact mul_ne_zero (by norm_num) (pow_ne_zero _ (QF_pos hs ht hx).ne')
  /- The inner `s`-integral of `∂ₛA` by the fundamental theorem of calculus. -/
  have integral_dAF_s {t x : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hx : x < 1 / 9) :
      ∫ s in (0 : ℝ)..1, dAF s t x = AF 1 t x - AF 0 t x := by
    have hasDerivAt_AF_s {s t x : ℝ} (hQ : QF s t x ≠ 0) :
        HasDerivAt (fun s => AF s t x) (dAF s t x) s := by
      have ha := (aPolyS t x).hasDerivAt s
      have hq := (((QPolyS t x).hasDerivAt s).pow 2).const_mul 12
      simp only [aPolyS_eval, aPolyS_deriv, QPolyS_eval, QPolyS_deriv] at ha hq
      have hne : (12 * QF s t x ^ 2) ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero _ hQ)
      have := ha.div hq hne
      unfold AF dAF
      convert this using 1
      simp only [Pi.pow_apply]
      field_simp
      ring
    refine integral_eq_sub_of_hasDerivAt (f := fun s => AF s t x) ?_ ?_
    · intro s hs
      exact hasDerivAt_AF_s (QF_pos (mem_Icc_of_uIcc hs) ht hx).ne'
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      have := continuousOn_dAF hx
      exact this.comp (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop))
        (fun s hs => ⟨hs, ht⟩)
  have integral_hB : ∫ t in (0 : ℝ)..1, hB t = -2 := by
    have continuous_hB : Continuous hB := by
      have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by
        have := tq_pos y; positivity
      unfold hB
      refine ((Continuous.div (by fun_prop) (by fun_prop) hd).sub (by fun_prop)).add
        (Continuous.div (by fun_prop) (by fun_prop) hd)
    have hasDerivAt_GB (t : ℝ) : HasDerivAt GB (hB t) t := by
      have h : t ^ 2 + t + 1 ≠ 0 := by nlinarith [sq_nonneg (t + 1 / 2)]
      have hn : HasDerivAt (fun t : ℝ => -21 * t ^ 3 * (t ^ 2 + t + 1) - 7 * t + 1)
          (-21 * (3 * t ^ 2) * (t ^ 2 + t + 1) + -21 * t ^ 3 * (2 * t + 1) - 7) t := by
        have := ((((hasDerivAt_pow 3 t).const_mul (-21)).mul
          (((hasDerivAt_pow 2 t).add (hasDerivAt_id t)).add_const 1)).sub
          ((hasDerivAt_id t).const_mul 7)).add_const 1
        convert this using 1
        · first | rfl | (funext y; simp only [Pi.add_apply, Pi.mul_apply, Pi.sub_apply, id]; ring)
        simp only [Pi.add_apply, id, Nat.cast_ofNat]
        ring
      have hd : HasDerivAt (fun t : ℝ => 12 * (t ^ 2 + t + 1)) (12 * (2 * t + 1)) t := by
        have := (((hasDerivAt_pow 2 t).add (hasDerivAt_id t)).add_const 1).const_mul 12
        convert this using 1
        · first | rfl | (funext y; simp only [Pi.add_apply, Pi.mul_apply, Pi.sub_apply, id]; ring)
        simp only [Pi.add_apply, id, Nat.cast_ofNat]
        ring
      have := hn.div hd (mul_ne_zero (by norm_num) h)
      have hq : 0 < t ^ 2 + t + 1 := by nlinarith [sq_nonneg (t + 1 / 2)]
      have d3 : (12 * (t ^ 2 + t + 1) ^ 3) ≠ 0 := by positivity
      have d2 : ((12 * (t ^ 2 + t + 1)) ^ 2) ≠ 0 := by positivity
      have e : hB t = ((7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) + 2 * (t + 2) * (3 * t + 1) -
          63 * t ^ 2 * (t ^ 2 + t + 1) ^ 3) / (12 * (t ^ 2 + t + 1) ^ 3) := by
        rw [eq_div_iff d3]
        unfold hB
        rw [add_mul, sub_mul, div_mul_cancel₀ _ d3, div_mul_cancel₀ _ d3]
        ring
      unfold GB
      convert this using 1
      rw [e, div_eq_div_iff d3 d2]
      ring
    rw [integral_eq_sub_of_hasDerivAt (fun t _ => hasDerivAt_GB t)
      (continuous_hB.intervalIntegrable _ _), GB_one_sub_zero]
  -- split the integrand by the certificate, then integrate `∂ₛA` in `s`
  have step1 : ∀ t ∈ uIcc (0 : ℝ) 1, ∫ s in (0 : ℝ)..1, DxR s t x =
      (AF 1 t x - AF 0 t x) + ∫ s in (0 : ℝ)..1, dBF s t x := by
    intro t ht
    have ht' := mem_Icc_of_uIcc ht
    rw [← integral_dAF_s ht' hx, ← intervalIntegral.integral_add]
    · apply intervalIntegral.integral_congr
      intro s hs
      exact DxR_eq (QF_pos (mem_Icc_of_uIcc hs) ht' hx).ne'
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      exact (continuousOn_dAF hx).comp
        (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop)) (fun s hs => ⟨hs, ht'⟩)
    · apply ContinuousOn.intervalIntegrable
      rw [uIcc_of_le zero_le_one]
      exact (continuousOn_dBF hx).comp
        (Continuous.continuousOn (f := fun s : ℝ => ((s, t) : ℝ × ℝ)) (by fun_prop)) (fun s hs => ⟨hs, ht'⟩)
  rw [intervalIntegral.integral_congr step1]
  -- the `∂ₜB` part: swap the order and integrate in `t`
  have hswap : ∫ t in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, dBF s t x =
      ∫ s in (0 : ℝ)..1, (BF s 1 x - BF s 0 x) := by
    have e1 : ∀ t, ∫ s in (0 : ℝ)..1, dBF s t x = ∫ s in Ioc (0 : ℝ) 1, dBF s t x :=
      fun t => intervalIntegral.integral_of_le zero_le_one
    simp_rw [e1]
    rw [intervalIntegral_integral_swap (integrable_dBF hx), intervalIntegral.integral_of_le zero_le_one]
    apply setIntegral_congr_fun measurableSet_Ioc
    intro s hs
    exact integral_dBF_t ⟨hs.1.le, hs.2⟩ hx
  have hA : Continuous fun t => AF 1 t x - AF 0 t x := by
    have : (fun t => AF 1 t x - AF 0 t x) = fun t =>
        (7 * t ^ 4 + 5 * t ^ 3 - 9 * t ^ 2 - 24 * t - 12) / (12 * (t ^ 2 + t + 1) ^ 3) - 63 * t ^ 2 / 12 := by
      funext t; rw [AF_one, AF_zero]
    rw [this]
    have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by have := tq_pos y; positivity
    exact (Continuous.div (by fun_prop) (by fun_prop) hd).sub (by fun_prop)
  have hBc : Continuous fun s => BF s 1 x - BF s 0 x := by
    have : (fun s => BF s 1 x - BF s 0 x) = fun s =>
        2 * (s + 2) * (3 * s + 1) / (12 * (s ^ 2 + s + 1) ^ 3) := by
      funext s; rw [BF_one, BF_zero, sub_zero]
    rw [this]
    have hd : ∀ y : ℝ, 12 * (y ^ 2 + y + 1) ^ 3 ≠ 0 := fun y => by have := tq_pos y; positivity
    exact Continuous.div (by fun_prop) (by fun_prop) hd
  have hint : IntervalIntegrable (fun t => ∫ s in (0 : ℝ)..1, dBF s t x) volume 0 1 := by
    have hI := (integrable_dBF hx).integral_prod_left
    rw [uIoc_of_le zero_le_one] at hI
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
    refine hI.congr (Filter.Eventually.of_forall (fun t => ?_))
    exact (intervalIntegral.integral_of_le zero_le_one).symm
  rw [intervalIntegral.integral_add (hA.intervalIntegrable _ _) hint, hswap,
    ← intervalIntegral.integral_add (hA.intervalIntegrable _ _) (hBc.intervalIntegrable _ _),
    ← integral_hB]
  apply intervalIntegral.integral_congr
  intro t _
  simp only [hB, AF_one, AF_zero, BF_one, BF_zero]
  ring

/-! ## Differentiating `F` under the integral sign (closed-form bounds) -/


/-- `F(x) = ∫∫_{[0,1]²} R`. -/
noncomputable def FZ (x : ℝ) : ℝ := ∫ p in SQ, RF p.2 p.1 x

/-- `∫∫ ∂ₓR`. -/
noncomputable def F1Z (x : ℝ) : ℝ := ∫ p in SQ, RxF p.2 p.1 x

/-- `∫∫ ∂ₓ²R`. -/
noncomputable def F2Z (x : ℝ) : ℝ := ∫ p in SQ, RxxF p.2 p.1 x

end

end QOU.Transcendental.Volumes.ZagierC
