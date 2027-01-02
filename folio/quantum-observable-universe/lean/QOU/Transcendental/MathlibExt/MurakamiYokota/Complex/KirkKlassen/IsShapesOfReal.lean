/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.IsShapes

/-!
# The shapes for real `u` with `cosh u < 3/2`

Archimedean step: T3 `isShapes_ofReal`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- **For real `u` with `cosh u < 3/2`** the value of `φ` is `-θi` with `cos θ = cosh u - 1/2` and
`0 < θ < π`, and the two tetrahedra satisfy their equations. -/
theorem isShapes_ofReal {u : ℝ} (hu : Real.cosh u < 3 / 2) :
    phiC u = -(Real.arccos (Real.cosh u - 1 / 2) : ℂ) * I ∧ IsShapes u := by
  have hp := Real.pi_pos
  have h1 := Real.one_le_cosh u
  set θ := Real.arccos (Real.cosh u - 1 / 2) with hθ
  have hc : Real.cos θ = Real.cosh u - 1 / 2 := Real.cos_arccos (by linarith) (by linarith)
  have t0 : 0 < θ := Real.arccos_pos.2 (by linarith)
  have t1 : θ < Real.pi := by
    refine lt_of_le_of_ne (Real.arccos_le_pi _) fun h => ?_
    rw [h, Real.cos_pi] at hc
    linarith
  have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi t0 t1
  have hcC : (cosh (u : ℂ) - 1 / 2 : ℂ) = (Real.cos θ : ℂ) := by rw [hc]; push_cast; ring
  have hsq : (1 - (cosh (u : ℂ) - 1 / 2) ^ 2 : ℂ) = ((Real.sin θ ^ 2 : ℝ) : ℂ) := by
    rw [hcC, Real.sin_sq]
    push_cast
    ring
  have hroot : cosRoot u = exp ((θ : ℂ) * I) := by
    rw [cosRoot, hsq, hcC, show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring,
      ← ofReal_cpow (sq_nonneg _), ← Real.sqrt_eq_rpow, Real.sqrt_sq hs.le, exp_mul_I,
      ofReal_cos, ofReal_sin]
    ring
  have hφ : phiC u = -(θ : ℂ) * I := by
    rw [phiC, hroot, log_exp (by simpa using by linarith) (by simpa using t1.le)]
    ring
  have hz : AnalyticAt ℂ (fun u : ℂ => cosh u - 1 / 2) u :=
    (Complex.differentiable_cosh.analyticAt _).sub analyticAt_const
  have ha : AnalyticAt ℂ phiC u := by
    have h2 : AnalyticAt ℂ (fun u : ℂ => (1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)) u := by
      refine (analyticAt_const.sub (hz.pow 2)).cpow analyticAt_const (Or.inl ?_)
      show 0 < (1 - (cosh (u : ℂ) - 1 / 2) ^ 2 : ℂ).re
      rw [hsq, ofReal_re]
      positivity
    refine ((hz.add (analyticAt_const.mul h2)).clog (Or.inr ?_)).neg
    show (cosRoot u).im ≠ 0
    rw [hroot, exp_ofReal_mul_I_im]
    exact hs.ne'
  have e1 : -(u : ℂ) - phiC u = ((-u : ℝ) : ℂ) + (θ : ℂ) * I := by rw [hφ]; push_cast; ring
  have e2 : phiC u - (u : ℂ) = ((-u : ℝ) : ℂ) + ((-θ : ℝ) : ℂ) * I := by rw [hφ]; push_cast; ring
  have i1 : (shapeOne u).im = Real.exp (-u) * Real.sin θ := by
    rw [shapeOne, e1, exp_im]; simp
  have hconj : 1 - shapeOne u = conj (shapeTwo u) := by
    rw [shapeOne, shapeTwo, e1, e2, map_sub, map_one, ← exp_conj]
    congr 2
    simp
  have i2 : 0 < (shapeTwo u).im := by
    have := congrArg im hconj
    rw [sub_im, one_im, conj_im, zero_sub, neg_inj] at this
    rw [← this, i1]
    positivity
  have hx := cosh_phiC (u : ℂ)
  have hn : normSq (shapeTwo u) = Real.exp (-u) := by
    have h3 : ((normSq (shapeTwo u) : ℝ) : ℂ) = (Real.exp (-u) : ℝ) := by
      rw [← mul_conj, ← hconj, shapeOne, shapeTwo]
      rw [cosh, cosh] at hx
      have q2 : exp (u : ℂ) * exp (-(u : ℂ)) = 1 := by rw [← Complex.exp_add]; simp
      have q3 : exp (phiC u) * exp (-phiC u) = 1 := by rw [← Complex.exp_add]; simp
      push_cast
      rw [sub_eq_add_neg (-(u : ℂ)), sub_eq_add_neg (phiC u) (u : ℂ), Complex.exp_add,
        Complex.exp_add]
      linear_combination -2 * exp (-(u : ℂ)) * hx - q2 + exp (-(u : ℂ)) ^ 2 * q3
    exact_mod_cast h3
  refine ⟨hφ, ha, by rw [i1]; positivity, i2, ?_, ?_, ?_⟩
  · rw [shapeOne, log_exp] <;> rw [e1] <;> simp <;> linarith
  · rw [shapeTwo, sub_sub_cancel, log_exp] <;> rw [e2] <;> simp <;> linarith
  · have h4 : 2 * Real.log ‖shapeTwo u‖ = -u := by
      rw [← Real.log_exp (-u), ← hn, normSq_eq_norm_sq, Real.log_pow]
      norm_num
    have h5 : arg (shapeTwo u) ≠ Real.pi := fun h => i2.ne' (arg_eq_pi_iff.1 h).2
    rw [hconj, log_conj _ h5, add_comm, add_conj, log_re, h4]
    push_cast
    rfl

end MathlibExt.MurakamiYokota
