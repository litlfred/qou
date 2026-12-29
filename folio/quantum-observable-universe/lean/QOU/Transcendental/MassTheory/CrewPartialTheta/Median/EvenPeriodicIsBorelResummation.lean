import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.ToUpperArg

/-!
# `EvenPeriodic.isBorelResummation`

A step of `Median`.

Archimedean step: T2 EvenPeriodic.isBorelResummation
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.isBorelResummation (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) {x : ℂ}
    (hx : 0 < x.re) {ε : ℝ} (h0 : ε ≠ 0) (h1 : |ε| < π / 2 - |x.arg|) :
    IsBorelResummation (formalSeries N b g) ε x
      (2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) ((toUpper b x).arg - ε)
        (toUpper b x)) := by
  have hx0 : x ≠ 0 := fun h => by simp [h] at hx
  have h2 := abs_lt.1 h1
  have h3 := neg_abs_le x.arg
  have h4 := le_abs_self x.arg
  have h5 := abs_nonneg x.arg
  have hπ := Real.pi_pos
  have hs : Real.sin ε ≠ 0 := by
    rcases h0.lt_or_gt with h6 | h6
    · exact (Real.sin_neg_of_neg_of_neg_pi_lt h6 (by linarith)).ne
    · exact (Real.sin_pos_of_pos_of_lt_pi h6 (by linarith)).ne'
  have harg := toUpper_arg hb hx
  have hre : 0 < (exp (ε * I) * x).re := by
    have : x = ‖x‖ * exp (x.arg * I) := (norm_mul_exp_arg_mul_I x).symm
    rw [this, mul_left_comm, ← exp_add, ← add_mul, ← ofReal_add, re_ofReal_mul,
      exp_ofReal_mul_I_re]
    exact mul_pos (norm_pos_iff.2 hx0) (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩)
  refine ⟨borelFn N b g, hasGerm_borelFn h.pos hb g, fun t ht => ?_,
    (hasSum_laplace h.pos hb g hs hre).1, ?_⟩
  · refine analyticAt_borelFn h.pos hb g fun l _ _ => ?_
    rw [mul_div_assoc]
    exact (ray_props hs (by unfold pole; positivity) t ht).2
  · rw [constTerm_eq, h.lateral_eq hb hx0 (β := (toUpper b x).arg - ε) (by rw [harg])
      (by rw [harg]; linarith) (by rw [harg]; linarith) hs]

end MathlibExt.PartialTheta
