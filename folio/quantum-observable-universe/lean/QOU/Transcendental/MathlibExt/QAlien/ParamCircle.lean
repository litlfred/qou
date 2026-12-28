import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.Prod


/-!
# An integral that depends holomorphically on a parameter

Archimedean step: T1 differentiableOn_integral_param
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Complex Metric MeasureTheory Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- Let `f d s` be continuous in both variables and holomorphic in `d ∈ D`. Then `d ↦ ∫ f d s ds` is
holomorphic: by Cauchy's formula in `d` and Fubini, the integral is itself a Cauchy integral. -/
theorem differentiableOn_integral_param {D : Set ℂ} (hD : IsOpen D) {f : ℂ → ℝ → E} {a : ℝ}
    (ha : 0 ≤ a) (hf : ContinuousOn (Function.uncurry f) (D ×ˢ univ))
    (hd : ∀ s, DifferentiableOn ℂ (fun d => f d s) D) :
    DifferentiableOn ℂ (fun d => ∫ s in (0)..a, f d s) D := by
  intro d₀ hd₀
  obtain ⟨ε, hε, hball⟩ := nhds_basis_closedBall.mem_iff.1 (hD.mem_nhds hd₀)
  have hm' : ∀ s, circleMap d₀ ε s ∈ D := fun s =>
    hball (sphere_subset_closedBall (circleMap_mem_sphere _ hε.le _))
  let g : ℂ → E := fun w => ∫ s in (0)..a, f w s
  have hg : ContinuousOn g D := by
    refine continuousOn_iff_continuous_restrict.2 ?_
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
    exact hf.comp_continuous (f := fun p : D × ℝ => ((p.1 : ℂ), p.2)) (by fun_prop)
      fun p => ⟨p.1.2, trivial⟩
  have key : ∀ d ∈ ball d₀ ε, g d = (2 * Real.pi * I : ℂ)⁻¹ • ∮ w in C(d₀, ε), (w - d)⁻¹ • g w := by
    intro d hdb
    have h1 : ∀ s, f d s = (2 * Real.pi * I : ℂ)⁻¹ • ∮ w in C(d₀, ε), (w - d)⁻¹ • f w s := fun s =>
      (DiffContOnCl.two_pi_i_inv_smul_circleIntegral_sub_inv_smul
        ((hd s).mono hball |>.diffContOnCl_ball (Subset.refl _)) hdb).symm
    have hne : ∀ s, circleMap d₀ ε s - d ≠ 0 := fun s h => by
      rw [sub_eq_zero] at h
      have := circleMap_mem_sphere d₀ hε.le s
      rw [h] at this
      exact (mem_ball.1 hdb).ne (mem_sphere.1 this)
    let k : ℝ → ℂ := fun u => deriv (circleMap d₀ ε) u * (circleMap d₀ ε u - d)⁻¹
    have hk : Continuous k := by
      simp only [k, deriv_circleMap]
      exact Continuous.mul (by fun_prop) (Continuous.inv₀ (by fun_prop) hne)
    let F : ℝ → ℝ → E := fun s u => k u • f (circleMap d₀ ε u) s
    have hF : Continuous (Function.uncurry F) :=
      (hk.comp continuous_snd).smul (hf.comp_continuous
        (f := fun p : ℝ × ℝ => (circleMap d₀ ε p.2, p.1)) (by fun_prop) fun p => ⟨hm' _, trivial⟩)
    have hr : (∮ w in C(d₀, ε), (w - d)⁻¹ • g w) =
        ∫ u in (0)..(2 * Real.pi), ∫ s in (0)..a, F s u :=
      intervalIntegral.integral_congr fun u _ => by
        simp only [F, k, g, smul_smul, intervalIntegral.integral_smul]
    have hl : g d = (2 * Real.pi * I : ℂ)⁻¹ • ∫ s in (0)..a, ∫ u in (0)..(2 * Real.pi), F s u := by
      rw [← intervalIntegral.integral_smul]
      refine intervalIntegral.integral_congr fun s _ => (h1 s).trans ?_
      simp only [F, k, circleIntegral, smul_smul]
    rw [hl, hr]
    congr 1
    have hpi : (0 : ℝ) ≤ 2 * Real.pi := by positivity
    simp only [intervalIntegral.integral_of_le hpi, intervalIntegral.integral_of_le ha]
    refine integral_integral_swap ?_
    rw [Measure.prod_restrict]
    exact (hF.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set
      (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  have hi : CircleIntegrable g d₀ ε :=
    (hg.mono (sphere_subset_closedBall.trans hball)).circleIntegrable hε.le
  have h := (hasFPowerSeriesOn_cauchy_integral (R := ⟨ε, hε.le⟩) hi hε).analyticAt.differentiableAt
  exact (h.congr_of_eventuallyEq
    (Filter.eventuallyEq_of_mem (ball_mem_nhds _ hε) key)).differentiableWithinAt

end MathlibExt.QAlien
