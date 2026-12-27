import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.HasGermBorelRay

/-!
# `isBorelLaplaceSum_ray`

A step of `MedianRay`.

Archimedean step: T2 isBorelLaplaceSum_ray
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

section

variable {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} {ℓ : ℕ}

/-- One lateral sum: the ray integral along `arg t = β`. -/
theorem isBorelLaplaceSum_ray (hG : RayDecay G) (hD : DualExp G p lam b) (hp : |p| ≤ ℓ)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) (K : ℂ) {θ β : ℝ} {w : ℂ} (hw0 : w ≠ 0)
    (h : θ + β = π / 2 + w.arg) (h1 : 0 < β) (h2 : β < π) (hθ : Real.sin (w.arg - β) ≠ 0) :
    IsBorelLaplaceSum (raySeries G p K) θ w (K * ray G (p + 1) p β w) := by
  have hl := hD.lam_pos
  have hl0 : I * (lam : ℂ) ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast hl.ne')
  have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
  obtain ⟨C, -, hC⟩ := rem_small p ℓ
  have hker : ∀ t : ℝ, 0 < t → AnalyticAt ℂ (kerSum b (I * lam) (rem p ℓ)) (t * exp (θ * I)) :=
    fun t ht => by
      refine analyticAt_kerSum hD.zero hl0 hC (fun x hx => analyticAt_rem p ℓ (one_sub_mem hx)) hb
        fun m hm _ => analyticAt_rem p ℓ ?_
      have hm' : (0 : ℝ) < m := by exact_mod_cast hm
      have e1 : (t * exp (θ * I) / (I * lam * m) : ℂ) =
          ((t / (lam * m) : ℝ) : ℂ) * exp ((w.arg - β : ℝ) * I) := by
        have : (θ : ℂ) = (w.arg - β : ℝ) + π / 2 := by
          rw [← ofReal_ofNat, ← ofReal_div, ← ofReal_add]; congr 1; linarith
        rw [this, add_mul, exp_add, exp_pi_div_two_mul_I]
        have h3 : (lam : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
        have h4 : (m : ℂ) ≠ 0 := by exact_mod_cast hm'.ne'
        push_cast; field_simp
      right
      rw [e1, sub_im, one_im, im_ofReal_mul, exp_ofReal_mul_I_im, zero_sub, neg_ne_zero]
      exact mul_ne_zero (by positivity) hθ
  obtain ⟨i1, i2⟩ := lap_borelRay hG hD hp hb hw0 h h1 h2 hθ fun t ht =>
    ((hker t ht).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * exp (θ * I))
      (by fun_prop)).continuousWithinAt
  have e2 : laplaceIntegrand (fun u => K * borelRay G p lam b ℓ u) θ w =
      fun t => K * lapIntg (borelRay G p lam b ℓ) θ w t := by
    funext t
    rw [laplaceIntegrand, lapIntg, neg_div,
      show (t : ℂ) * exp (θ * I) / w = exp (θ * I) / w * t by ring]
    ring
  have hg := hasGerm_borelRay hD hb K
  refine ⟨?_, _, hg, fun t ht => ?_, ?_, ?_⟩
  · have e3 : w * exp (-(θ * I)) = (‖w‖ : ℂ) * exp ((w.arg - θ : ℝ) * I) := by
      conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
      rw [mul_assoc, ← exp_add]; congr 2; push_cast; ring
    rw [e3, re_ofReal_mul, exp_ofReal_mul_I_re, show w.arg - θ = β - π / 2 by linarith,
      Real.cos_sub_pi_div_two]
    have := norm_pos_iff.2 hw0
    positivity
  · rcases ht.eq_or_lt with rfl | ht
    · simpa using hg.1
    · refine analyticAt_const.mul (AnalyticAt.add ?_ (hker t ht))
      fun_prop
  · rw [e2]; exact i1.const_mul K
  · rw [e2, integral_const_mul, ← i2, lap]; ring

end

end QOU.MassTheory.McSpiritRolenModularResurgence
