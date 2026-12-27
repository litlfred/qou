import QOU.Transcendental.MassTheory.CrewPartialTheta.LateralSum.RayTerm

/-!
# Resurgence of partial theta series: the lateral sums as ray integrals

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.lateral_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The lateral Borel sums are the two ray integrals.** -/
theorem EvenPeriodic.lateral_eq (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) {x : ℂ} (hx : x ≠ 0)
    {ε β : ℝ} (hβ : β = π / 2 - x.arg - ε) (h0 : 0 < β) (h1 : β < π) (hε : Real.sin ε ≠ 0) :
    (∑' l, medCoeff N g l) + ∫ t in Ioi (0 : ℝ), exp (-(exp (ε * I) * x * t)) *
      borelFn N b g (t * exp (ε * I)) * exp (ε * I) =
    2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) β (toUpper b x) := by
  have hxε : 0 < (exp (ε * I) * x).re := by
    have : x = ‖x‖ * exp (x.arg * I) := (norm_mul_exp_arg_mul_I x).symm
    rw [this, mul_left_comm, ← exp_add, ← add_mul, ← ofReal_add, re_ofReal_mul,
      exp_ofReal_mul_I_re, show ε + x.arg = π / 2 - β by linarith, Real.cos_pi_div_two_sub]
    exact mul_pos (norm_pos_iff.2 hx) (Real.sin_pos_of_pos_of_lt_pi h0 h1)
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hdir : ∀ s : ℝ, toUpper b x * (exp (-(β * I)) * s) =
      ((s / (2 * π * b * ‖x‖) : ℝ) : ℂ) * exp (ε * I) := fun s => by
    have h4 : (‖x‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 hx).ne'
    have h6 : (b : ℂ) ≠ 0 := by exact_mod_cast hb'.ne'
    have h7 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    rw [exp_rot hx hβ, toUpper]
    push_cast; field_simp; rw [I_sq]; ring
  have hs : ∀ s : ℝ, 0 < s → 0 ≤ s / (2 * π * b * ‖x‖) := fun s hs => by positivity
  have hD := hasSum_dual h.dualExp (n := 0) (summable_dualCoeff N g 0) h0 h1
    (h := fun s : ℝ => exp (-(β * I)) *
      (1 - toUpper b x * (exp (-(β * I)) * s)) ^ ((-(3 / 2) : ℝ) : ℂ))
    (C := |Real.sin ε| ^ (-(3 / 2) : ℝ))
    (by
      refine ContinuousOn.aestronglyMeasurable (fun s hs' => ?_) measurableSet_Ioi
      refine (continuousAt_const.mul (ContinuousAt.cpow
        (f := fun s : ℝ => 1 - toUpper b x * (exp (-(β * I)) * s)) (by fun_prop) continuousAt_const
        ?_)).continuousWithinAt
      beta_reduce; rw [hdir]; exact ray_slit hε (hs s hs'))
    (fun s hs' => by
      rw [norm_mul, show -((β : ℂ) * I) = ((-β : ℝ) : ℂ) * I by push_cast; ring,
        norm_exp_ofReal_mul_I, one_mul, show ((-β : ℝ) : ℂ) * I = -((β : ℂ) * I) by push_cast; ring,
        hdir, pow_zero, mul_one]
      exact norm_cpow_neg_le (abs_pos.2 hε) (sin_le_norm _) (by norm_num))
  have hR := ray_eq_s (theta g) (-3 / 2) (-3 / 2) β 0 (toUpper b x)
  have hD1 := (hasSum_squares (fun n hn => by simp [dualCoeff, sq, hn])).2 hD
  have hD2 := hD1.mul_left (2 / medConst (-3 / 2))
  obtain ⟨-, hL⟩ := hasSum_laplace h.pos hb g hε hxε
  have hT := (summable_medCoeff N g).of_norm.hasSum.add hL
  refine hT.unique ?_
  convert hD2 using 1
  · funext l
    rcases Nat.eq_zero_or_pos l with rfl | hl
    · simp [medCoeff, dualCoeff, sq, h.four_zero]
    · exact (ray_term h.pos hb hl g hx hβ hε hxε).symm
  · rw [show (-1 / 2 : ℝ) = -3 / 2 + 1 - (0 : ℕ) by norm_num, hR]
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioi fun s _ => ?_
    simp only [pow_zero, mul_one]
    norm_num

end MathlibExt.PartialTheta
