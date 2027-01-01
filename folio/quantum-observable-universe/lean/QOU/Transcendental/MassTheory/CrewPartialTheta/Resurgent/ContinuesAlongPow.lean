import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ExistsLogPath

/-!
# `continuesAlong_pow`

A step of `Resurgent`.

Archimedean step: T2 continuesAlong_pow
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

/-- A complex power continues along every path which avoids its branch point. -/
theorem continuesAlong_pow (P q : ℂ) {γ : ℝ → ℂ} (hγ : Continuous γ)
    (h0 : γ 0 = 0) (h : ∀ t ∈ Icc (0 : ℝ) 1, 1 - γ t / P ≠ 0) :
    ContinuesAlong (fun p => (1 - p / P) ^ q) γ := by
  obtain ⟨L, hLc, hL0, hL⟩ := exists_log_path (z := fun t => 1 - γ t / P) (by fun_prop) h
  have hz0 : 1 - γ 0 / P = 1 := by rw [h0]; simp
  simp only [hz0, div_one] at hL
  have hcont : ∀ y : ℂ, ContinuousAt (fun p : ℂ => 1 - p / P) y := fun y => by fun_prop
  refine ⟨fun t p => exp (q * (L t + log ((1 - p / P) / (1 - γ t / P)))), ?_, fun t ht => ?_,
    fun t ht => ?_⟩
  · have h1 : ∀ᶠ p in 𝓝 (γ 0), 1 - p / P ≠ 0 := (hcont _).eventually_ne
        (by rw [hz0]; exact one_ne_zero)
    filter_upwards [h1] with p hp
    rw [hL0, zero_add, hz0, div_one, cpow_def_of_ne_zero hp, mul_comm]
  · have h1 : AnalyticAt ℂ (fun p : ℂ => (1 - p / P) / (1 - γ t / P)) (γ t) := by
      simp only [div_eq_mul_inv]
      exact (analyticAt_const.sub (analyticAt_id.mul analyticAt_const)).mul analyticAt_const
    have h2 : (1 - γ t / P) / (1 - γ t / P) ∈ slitPlane := by
      rw [div_self (h t ht)]; exact one_mem_slitPlane
    exact (analyticAt_const.mul (analyticAt_const.add (h1.clog h2))).cexp
  · -- nearby germs agree
    have hzc : ContinuousAt (fun s : ℝ => (1 - γ s / P) / (1 - γ t / P)) t := by fun_prop
    have hr1 : (1 - γ t / P) / (1 - γ t / P) = 1 := div_self (h t ht)
    have hpos : ∀ᶠ s in 𝓝[Icc 0 1] t, 0 < ((1 - γ s / P) / (1 - γ t / P)).re := by
      refine nhdsWithin_le_nhds ((continuous_re.continuousAt.comp hzc).eventually
        (lt_mem_nhds ?_))
      simp only [Function.comp_apply]
      rw [hr1]; norm_num
    have hLn : ∀ᶠ s in 𝓝[Icc 0 1] t, ‖L s - L t‖ < 1 := by
      have := (hLc t ht).sub (continuousWithinAt_const (b := L t))
      have h3 := this.norm.eventually (gt_mem_nhds (show ‖L t - L t‖ < 1 by simp))
      exact h3
    filter_upwards [hpos, hLn, self_mem_nhdsWithin] with s h1 h2 hs
    have hzs := h s hs
    have hzt := h t ht
    have h3 : ∀ᶠ p in 𝓝 (γ s), 0 < ((1 - p / P) / (1 - γ s / P)).re := by
      have h4 : ContinuousAt (fun p : ℂ => ((1 - p / P) / (1 - γ s / P)).re) (γ s) :=
        continuous_re.continuousAt.comp (f := fun p : ℂ => (1 - p / P) / (1 - γ s / P))
            (by fun_prop)
      refine h4.eventually (lt_mem_nhds ?_)
      beta_reduce
      rw [div_self hzs]; norm_num
    filter_upwards [h3] with p hp
    set a := (1 - p / P) / (1 - γ s / P) with ha
    set ρ := (1 - γ s / P) / (1 - γ t / P) with hρ
    have ha0 : a ≠ 0 := fun h => by rw [h] at hp; simp at hp
    have hρ0 : ρ ≠ 0 := div_ne_zero hzs hzt
    have e1 : (1 - p / P) / (1 - γ t / P) = a * ρ := by rw [ha, hρ]; field_simp
    have e2 : log (a * ρ) = log a + log ρ := by
      refine log_mul_eq_add_log_iff ha0 hρ0 |>.2 ?_
      have h5 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl hp))
      have h6 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl h1))
      constructor <;> linarith [h5.1, h5.2, h6.1, h6.2]
    have e3 : log ρ = L s - L t := by
      have h5 : exp (L s - L t) = ρ := by rw [exp_sub, hL s hs, hL t ht]
      have h6 := abs_le.1 ((abs_im_le_norm _).trans h2.le)
      rw [← h5, log_exp] <;> linarith [Real.two_le_pi, h6.1, h6.2]
    show exp _ = exp _
    rw [e1, e2, e3]; congr 2; ring

end MathlibExt.PartialTheta
