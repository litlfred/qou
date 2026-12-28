/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ChernSimons.ContinuousAtCosRoot

/-!
# The two ideal tetrahedra of the figure-eight knot near the complete structure

Archimedean step: T3 `eventually_shapes`
-/

set_option autoImplicit false

open Complex Filter Topology QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- The shape `e^{-u-φ}` of the first ideal tetrahedron of the figure-eight knot complement. -/
noncomputable def shapeOne (u : ℂ) : ℂ := exp (-u - phiC u)

/-- The shape `1 - e^{φ-u}` of the second ideal tetrahedron of the figure-eight knot complement. -/
noncomputable def shapeTwo (u : ℂ) : ℂ := 1 - exp (phiC u - u)

/-- For `u` near `0` both shapes have positive imaginary part, and the principal logarithms satisfy
the gluing equation and the equation for the meridian exactly, not only modulo `2πi`. -/
theorem eventually_shapes : ∀ᶠ u : ℂ in 𝓝 0, AnalyticAt ℂ phiC u ∧ 0 < (shapeOne u).im ∧
    0 < (shapeTwo u).im ∧ log (shapeOne u) = -u - phiC u ∧ log (1 - shapeTwo u) = phiC u - u ∧
    log (1 - shapeOne u) + log (shapeTwo u) = -u := by
  have hp := Real.pi_pos
  have hc : ContinuousAt phiC 0 := analyticAt_phiC.continuousAt
  have c1 : ContinuousAt (fun u : ℂ => -u - phiC u) 0 := continuousAt_neg.sub hc
  have c2 : ContinuousAt (fun u : ℂ => phiC u - u) 0 := hc.sub continuousAt_id
  have v1 : (-(0:ℂ) - phiC 0).im = Real.pi / 3 := by rw [phiC_zero]; simp
  have v2 : (phiC 0 - 0).im = -(Real.pi / 3) := by rw [phiC_zero]; simp
  have k1 : ContinuousAt shapeOne 0 := continuous_exp.continuousAt.comp c1
  have k2 : ContinuousAt shapeTwo 0 :=
    continuousAt_const.sub (continuous_exp.continuousAt.comp c2)
  have w1 : shapeOne 0 = exp ((Real.pi / 3 : ℝ) * I) := by rw [shapeOne, phiC_zero]; simp
  have w2 : shapeTwo 0 = exp ((Real.pi / 3 : ℝ) * I) := by
    rw [shapeTwo, phiC_zero, sub_zero, ← neg_mul, ← ofReal_neg]
    apply Complex.ext
    · rw [sub_re, one_re, exp_ofReal_mul_I_re, exp_ofReal_mul_I_re, Real.cos_neg,
        Real.cos_pi_div_three]; norm_num
    · rw [sub_im, one_im, exp_ofReal_mul_I_im, exp_ofReal_mul_I_im, Real.sin_neg]; ring
  have h3 : 0 < √(3:ℝ) := by positivity
  have p1 : 0 < (exp ((Real.pi / 3 : ℝ) * I)).im := by
    rw [exp_ofReal_mul_I_im, Real.sin_pi_div_three]; linarith
  have p2 : 1 - exp ((Real.pi / 3 : ℝ) * I) = exp ((-(Real.pi / 3) : ℝ) * I) := by
    rw [← w2, shapeTwo, phiC_zero, sub_zero, ← neg_mul, ← ofReal_neg]; ring
  have l1 : log (exp ((Real.pi / 3 : ℝ) * I)) = (Real.pi / 3 : ℝ) * I := by
    rw [log_exp] <;> simp <;> linarith
  have l2 : log (exp ((-(Real.pi / 3) : ℝ) * I)) = (-(Real.pi / 3) : ℝ) * I := by
    rw [log_exp] <;> simp <;> linarith
  have sl : ∀ z : ℂ, z.im ≠ 0 → z ∈ slitPlane := fun z h => Or.inr h
  have c3 : ContinuousAt (fun u => (log (1 - shapeOne u) + log (shapeTwo u) + u).im) 0 := by
    refine continuous_im.continuousAt.comp ((ContinuousAt.add ?_ ?_).add continuousAt_id)
    · refine (continuousAt_const.sub k1).clog (sl _ ?_)
      rw [w1, sub_im, one_im]; linarith
    · refine k2.clog (sl _ ?_)
      rw [w2]; exact p1.ne'
  have v3 : (log (1 - shapeOne 0) + log (shapeTwo 0) + 0).im = 0 := by
    rw [w1, w2, p2, l1, l2]; simp
  filter_upwards [analyticAt_phiC.eventually_analyticAt,
    (continuous_im.continuousAt.comp k1).eventually (lt_mem_nhds (a := 0) (by
      show 0 < (shapeOne 0).im; rw [w1]; exact p1)),
    (continuous_im.continuousAt.comp k2).eventually (lt_mem_nhds (a := 0) (by
      show 0 < (shapeTwo 0).im; rw [w2]; exact p1)),
    (continuous_im.continuousAt.comp c1).eventually (Ioo_mem_nhds (a := -Real.pi) (b := Real.pi)
      (by show _ < (-(0:ℂ) - phiC 0).im; rw [v1]; linarith)
      (by show (-(0:ℂ) - phiC 0).im < _; rw [v1]; linarith)),
    (continuous_im.continuousAt.comp c2).eventually (Ioo_mem_nhds (a := -Real.pi) (b := Real.pi)
      (by show _ < (phiC 0 - 0).im; rw [v2]; linarith)
      (by show (phiC 0 - 0).im < _; rw [v2]; linarith)),
    c3.eventually (Ioo_mem_nhds (a := -Real.pi) (b := Real.pi)
      (by beta_reduce; rw [v3]; linarith) (by beta_reduce; rw [v3]; linarith))]
    with u e0 e1 e2 e3 e4 e5
  refine ⟨e0, e1, e2, log_exp e3.1 e3.2.le, ?_, ?_⟩
  · rw [shapeTwo, sub_sub_cancel]; exact log_exp e4.1 e4.2.le
  · have n1 : 1 - shapeOne u ≠ 0 := fun h => by
      have := congrArg im h
      simp only [sub_im, one_im, zero_im, zero_sub, neg_eq_zero] at this
      exact absurd this e1.ne'
    have n2 : shapeTwo u ≠ 0 := fun h => by
      have := congrArg im h
      exact absurd this e2.ne'
    have hx : exp (log (1 - shapeOne u) + log (shapeTwo u) + u) = 1 := by
      rw [Complex.exp_add, Complex.exp_add, exp_log n1, exp_log n2, shapeOne, shapeTwo]
      have q1 := cosh_phiC u
      rw [cosh, cosh] at q1
      have q2 : exp u * exp (-u) = 1 := by rw [← Complex.exp_add]; simp
      have q3 : exp (phiC u) * exp (-phiC u) = 1 := by rw [← Complex.exp_add]; simp
      rw [sub_eq_add_neg (-u), sub_eq_add_neg (phiC u) u, Complex.exp_add, Complex.exp_add]
      linear_combination -2 * q1 + (exp (-u) - exp (-phiC u) - exp (phiC u)) * q2 +
        exp (-u) * (exp u * exp (-u)) * q3
    have hl := log_exp e5.1 e5.2.le
    rw [hx, log_one] at hl
    linear_combination -hl

end MathlibExt.MurakamiYokota
