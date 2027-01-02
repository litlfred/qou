import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.RayProps

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum

A step of `Theorem12`.

Archimedean step: T2 hasSum_laplace
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The Laplace integral of the Borel transform, term by term. -/
theorem hasSum_laplace {N b : ℕ} (hN : 0 < N) (hb : 0 < b) (g : ℤ → ℂ) {x : ℂ} {ε : ℝ}
    (hε : Real.sin ε ≠ 0) (hx : 0 < (exp (ε * I) * x).re) :
    IntegrableOn (fun t : ℝ => exp (-(exp (ε * I) * x * t)) * borelFn N b g (t * exp (ε * I)) *
      exp (ε * I)) (Ioi 0) ∧
    HasSum (fun l : ℕ => medCoeff N g l * (3 / 2 * (exp (ε * I) / pole N b l) *
      ∫ t in Ioi (0 : ℝ), exp (-(exp (ε * I) * x * t)) *
        (1 - t * (exp (ε * I) / pole N b l)) ^ ((-(5 / 2) : ℝ) : ℂ)))
      (∫ t in Ioi (0 : ℝ), exp (-(exp (ε * I) * x * t)) * borelFn N b g (t * exp (ε * I)) *
        exp (ε * I)) := by
  set a := exp (ε * I) * x with ha
  set s := |Real.sin ε| ^ (-(5 / 2) : ℝ) with hs
  have hs0 : 0 ≤ s := by positivity
  have hsin := abs_pos.2 hε
  have hP : ∀ l, 0 ≤ pole N b l := fun l => by unfold pole; positivity
  obtain ⟨K, hK, hKb⟩ : ∃ K : ℝ, 0 ≤ K ∧ ∀ l : ℕ, 3 / 2 / pole N b l ≤ K := by
    refine ⟨3 / 2 / step N b, div_nonneg (by norm_num) (step_pos hN hb).le, fun l => ?_⟩
    rcases Nat.eq_zero_or_pos l with rfl | hl
    · simp [pole]; exact div_nonneg (by norm_num) (step_pos hN hb).le
    · rw [pole_eq]
      have h1 : (1 : ℝ) ≤ (l * l : ℕ) := by exact_mod_cast Nat.mul_pos hl hl
      have := step_pos hN hb
      gcongr
      exact le_mul_of_one_le_right this.le h1
  set F : ℕ → ℝ → ℂ := fun l t => exp (-(a * t)) * (medCoeff N g l * (3 / 2 / pole N b l) *
    (1 - t * exp (ε * I) / pole N b l) ^ ((-(5 / 2) : ℝ) : ℂ)) * exp (ε * I) with hF
  have hFe : ∀ l t, F l t = medCoeff N g l * (3 / 2 * (exp (ε * I) / pole N b l)) *
      (exp (-(a * t)) * (1 - t * (exp (ε * I) / pole N b l)) ^ ((-(5 / 2) : ℝ) : ℂ)) := fun l t =>
          by
    simp only [hF]; rw [mul_div_assoc]; ring
  have hFn : ∀ l, ∀ t ∈ Ioi (0 : ℝ), ‖F l t‖ ≤ ‖medCoeff N g l‖ * (K * s * Real.exp (-(a.re * t)))
      :=
    fun l t ht => by
      have h1 := norm_cpow_neg_le (q := 5 / 2) hsin (ray_props hε (hP l) t (le_of_lt ht)).1
          (by norm_num)
      have h2 : ‖(3 / 2 * (exp (ε * I) / pole N b l) : ℂ)‖ ≤ K := by
        rw [norm_mul, norm_div (exp _), norm_exp_ofReal_mul_I, Complex.norm_real,
            Real.norm_of_nonneg (hP l)]
        refine le_trans (le_of_eq ?_) (hKb l)
        norm_num; ring
      have h3 : ‖exp (-(a * t))‖ = Real.exp (-(a.re * t)) := by rw [norm_exp]; simp
      rw [hFe, norm_mul, norm_mul (medCoeff N g l), norm_mul (exp _), h3]
      calc _ ≤ ‖medCoeff N g l‖ * K * (Real.exp (-(a.re * t)) * s) := by gcongr
        _ = _ := by ring
  have hexp : IntegrableOn (fun t : ℝ => Real.exp (-(a.re * t))) (Ioi 0) := by
    have := exp_neg_integrableOn_Ioi 0 hx
    simpa [neg_mul] using this
  have hFi : ∀ l, IntegrableOn (F l) (Ioi 0) := fun l => by
    have h1 := (laplace_parts hx hsin (ray_props hε (hP l))).2.1
    exact IntegrableOn.congr_fun (h1.const_mul _) (fun t _ => (hFe l t).symm) measurableSet_Ioi
  have hts : ∀ t : ℝ, ∑' l, F l t = exp (-(a * t)) * borelFn N b g (t * exp (ε * I)) *
      exp (ε * I) := fun t => by
    simp only [hF]; rw [tsum_mul_right, tsum_mul_left, borelFn_eq]
  have hsum : Summable fun l => ∫ t in Ioi (0 : ℝ), ‖F l t‖ := by
    refine ((summable_medCoeff N g).mul_right (∫ t in Ioi (0 : ℝ),
      K * s * Real.exp (-(a.re * t)))).of_nonneg_of_le
      (fun l => integral_nonneg fun _ => norm_nonneg _) fun l => ?_
    rw [← integral_const_mul]
    exact setIntegral_mono_on (hFi l).norm ((hexp.const_mul _).const_mul _) measurableSet_Ioi
        (hFn l)
  have h1 := hasSum_integral_of_summable_integral_norm hFi hsum
  constructor
  · refine ((hexp.const_mul (K * s)).const_mul (∑' l, ‖medCoeff N g l‖)).mono' ?_ ?_
    · refine ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioi
      have h2 : AnalyticAt ℂ (borelFn N b g) (t * exp (ε * I)) := by
        refine analyticAt_borelFn hN hb g fun l hl _ => ?_
        rw [mul_div_assoc]; exact (ray_props hε (hP l) t (le_of_lt ht)).2
      have h3 : ContinuousAt (fun t : ℝ => borelFn N b g (t * exp (ε * I))) t :=
        ContinuousAt.comp (g := borelFn N b g) (f := fun t : ℝ => (t : ℂ) * exp (ε * I))
          h2.continuousAt (by fun_prop)
      have h4 : ContinuousAt (fun t : ℝ => exp (-(a * t))) t := by fun_prop
      have h5 : ContinuousAt (fun t : ℝ => exp (-(a * t)) * borelFn N b g (t * exp (ε * I)) *
        exp (ε * I)) t := (h4.mul h3).mul continuousAt_const
      exact h5.continuousWithinAt
    · refine (ae_restrict_mem measurableSet_Ioi).mono fun t ht => ?_
      rw [← hts]
      have h2 : Summable fun l => ‖medCoeff N g l‖ * (K * s * Real.exp (-(a.re * t))) :=
        (summable_medCoeff N g).mul_right _
      refine (norm_tsum_le_tsum_norm (h2.of_nonneg_of_le (fun _ => norm_nonneg _)
        fun l => hFn l t ht)).trans ?_
      rw [← tsum_mul_right]
      exact (h2.of_nonneg_of_le (fun _ => norm_nonneg _) fun l => hFn l t ht).tsum_le_tsum
        (fun l => hFn l t ht) h2
  · simp only [hts] at h1
    refine h1.congr_fun fun l => ?_
    simp only [hFe]
    rw [integral_const_mul]; ring

end MathlibExt.PartialTheta
