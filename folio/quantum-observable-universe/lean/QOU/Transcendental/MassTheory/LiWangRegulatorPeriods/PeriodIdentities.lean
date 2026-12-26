import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# `LiWangRegulatorPeriods`, step 44 of 51: `period_identities`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 period_identities
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Set Real

/-- The two real identities behind clauses (i) and (ii), from the complex one. -/
theorem period_identities {A B φ ψ : ℝ → ℂ} (hA : Continuous A) (hB : Continuous B) (dφ : ∀ t, HasDerivAt φ
    (A t) t)
    (dψ : ∀ t, HasDerivAt ψ (B t) t) (r0 : (ψ 0).re = 0) (r1 : (ψ 1).re = 0) :
    (∫ t in (0:ℝ)..1, ((φ t).re * (B t).im - (ψ t).re * (A t).im)) = (∫ t in (0:ℝ)..1, φ t * B t).im ∧
    (∫ t in (0:ℝ)..1, ((ψ t).re * (A t).re + (φ t).im * (B t).im)) = -(∫ t in (0:ℝ)..1, φ t * B t).re := by
  have cφ : Continuous φ := continuous_iff_continuousAt.2 fun t => (dφ t).continuousAt
  have cψ : Continuous ψ := continuous_iff_continuousAt.2 fun t => (dψ t).continuousAt
  have cR := Complex.continuous_re; have cI := Complex.continuous_im
  have d1 := fun t => Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (dφ t)
  have d2 := fun t => Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (dφ t)
  have d3 := fun t => Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (dψ t)
  have i1 : Continuous fun t => φ t * B t := cφ.mul hB
  have e1 : (∫ t in (0:ℝ)..1, φ t * B t).im = ∫ t in (0:ℝ)..1, (φ t * B t).im :=
    (Complex.imCLM.intervalIntegral_comp_comm (i1.intervalIntegrable 0 1)).symm
  have e2 : (∫ t in (0:ℝ)..1, φ t * B t).re = ∫ t in (0:ℝ)..1, (φ t * B t).re :=
    (Complex.reCLM.intervalIntegral_comp_comm (i1.intervalIntegrable 0 1)).symm
  have p1 := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun t _ => (d2 t).mul (d3 t))
    (Continuous.intervalIntegrable
        (by simp only [Complex.reCLM_apply, Complex.imCLM_apply, Function.comp]; fun_prop) _ _)
  have p2 := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := 1) (fun t _ => (d1 t).mul (d3 t))
    (Continuous.intervalIntegrable (by simp only [Complex.reCLM_apply, Function.comp]; fun_prop) _ _)
  simp only [Complex.reCLM_apply, Complex.imCLM_apply, Function.comp, Pi.mul_apply, r0, r1, mul_zero,
      sub_zero] at p1 p2
  constructor
  · rw [e1, ← sub_eq_zero, ← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _), ← neg_eq_zero, ← intervalIntegral.integral_neg]
    refine Eq.trans ?_ p1
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [Complex.mul_im]; ring
  · have h1 : Continuous fun t => (ψ t).re * (A t).re + (φ t).im * (B t).im := by fun_prop
    have h2 : Continuous fun t => (φ t * B t).re := by fun_prop
    rw [e2, eq_neg_iff_add_eq_zero, ← intervalIntegral.integral_add (h1.intervalIntegrable _ _)
        (h2.intervalIntegrable _ _)]
    refine Eq.trans ?_ p2
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [Complex.mul_re]; ring

end QOU.MassTheory.LiWangRegulatorPeriods
