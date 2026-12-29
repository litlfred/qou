import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.MurakamiTEq

/-!
# Murakami's theorem for the figure-eight knot: `constant_eq`

A step of `MurakamiTheorem`.

Archimedean step: T3 constant_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- The constant of Laplace's method is the one in the theorem. -/
theorem constant_eq (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) :
    rateB u * (2 * Real.pi / ((2 * Real.sin (saddleAngle u) : ℝ) * rateB u)) ^ (1 / 2 : ℂ) =
      ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) * murakamiT u ^ (1 / 2 : ℂ) *
          (1 / xiOf u) ^ (1 / 2 : ℂ) := by
  have hpi := Real.pi_pos
  have hm := saddleAngle_mem hu hu1
  have hsin : 0 < Real.sin (saddleAngle u) :=
    Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith [hm.2])
  have hx0 : xiOf u ≠ 0 := norm_pos_iff.1 (xiOf_norm_pos hu)
  have hp := xiOf_norm_pos hu
  rw [murakamiT_eq hu hu1, sqrt_neg_pi]
  set s := Real.sin (saddleAngle u) with hs
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hsin.ne'
  have hz1 : (2 * Real.pi / ((2 * s : ℝ) * rateB u) : ℂ) = ((Real.pi / s : ℝ) : ℂ) *
      (-I * xiOf u) := by
    rw [rateB]; push_cast; field_simp; linear_combination I_sq
  have i1 : (2 * Real.pi / ((2 * s : ℝ) * rateB u) : ℂ).im < 0 := by
    rw [hz1, Complex.im_ofReal_mul]
    have : (-I * xiOf u).im = -u := by simp
    rw [this]; exact mul_neg_of_pos_of_neg (by positivity) (by linarith)
  have i2 : (-I / (s : ℂ)).im < 0 := by
    rw [Complex.div_ofReal_im]; simp only [Complex.neg_im, Complex.I_im]
    exact div_neg_of_neg_of_pos (by norm_num) hsin
  have i3 : (1 / xiOf u).im < 0 := by
    rw [one_div, Complex.inv_im, xiOf_im]
    exact div_neg_of_neg_of_pos (by linarith) (Complex.normSq_pos.2 hx0)
  obtain ⟨a1, a2⟩ := half_pow_lower i1
  obtain ⟨b1, b2⟩ := half_pow_lower i2
  obtain ⟨c1, c2⟩ := half_pow_lower i3
  have qa := half_pow_sq (2 * Real.pi / ((2 * s : ℝ) * rateB u) : ℂ)
  have qb := half_pow_sq (-I / (s : ℂ))
  have qc := half_pow_sq (1 / xiOf u)
  generalize (2 * Real.pi / ((2 * s : ℝ) * rateB u) : ℂ) ^ (1 / 2 : ℂ) = a at *
  generalize (-I / (s : ℂ)) ^ (1 / 2 : ℂ) = b at *
  generalize (1 / xiOf u) ^ (1 / 2 : ℂ) = c at *
  have hsqpi : (√Real.pi : ℂ) ^ 2 = Real.pi := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt hpi.le]
  have hsq : (rateB u * a) ^ 2 = (I * √Real.pi * b * c) ^ 2 := by
    rw [mul_pow, mul_pow, mul_pow, mul_pow, qa, qb, qc, hsqpi, hz1, rateB]
    push_cast; field_simp
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 hsq with h | h
  · exact h
  · exfalso
    have p1 : 0 < (rateB u * a).re := by
      rw [rateB_eq, mul_assoc, Complex.re_ofReal_mul]
      have : ((2 * Real.pi + u * I) * a).re = 2 * Real.pi * a.re - u * a.im := by simp
      rw [this]
      have := mul_pos hu (neg_pos.2 a2)
      have := mul_pos hpi a1
      exact mul_pos (by positivity) (by nlinarith)
    have p2 : 0 < (I * √Real.pi * b * c).re := by
      have : I * √Real.pi * b * c = ((√Real.pi : ℝ) : ℂ) * (I * (b * c)) := by ring
      rw [this, Complex.re_ofReal_mul]
      refine mul_pos (Real.sqrt_pos.2 hpi) ?_
      have : (I * (b * c)).re = b.re * (-c.im) + (-b.im) * c.re := by simp; ring
      rw [this]
      exact add_pos (mul_pos b1 (neg_pos.2 c2)) (mul_pos (neg_pos.2 b2) c1)
    rw [h, Complex.neg_re] at p1
    linarith

end MathlibExt.FigureEightGrowth
