import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.TwoCoshLt

/-!
# Murakami's theorem for the figure-eight knot: `phiOf_unique`

A step of `MurakamiTheorem`.

Archimedean step: T3 phiOf_unique
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- `phiOf u` is the only solution of `cosh φ = cosh u - 1/2` with `-π/3 < Im φ < 0`. -/
theorem phiOf_unique (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) (φ : ℂ) :
    (cosh φ = cosh u - 1 / 2 ∧ -(Real.pi / 3) < φ.im ∧ φ.im < 0) ↔ φ = phiOf u := by
  have hm := saddleAngle_mem hu hu1
  have hc := cos_saddleAngle hu hu1
  have hpi := Real.pi_pos
  have e : (cosh u - 1 / 2 : ℂ) = ((Real.cosh u - 1 / 2 : ℝ) : ℂ) := by push_cast; rfl
  constructor
  · rintro ⟨h1, h2, h3⟩
    rw [e] at h1
    have h4 := congrArg Complex.im h1
    have h5 := congrArg Complex.re h1
    rw [← Complex.re_add_im φ, Complex.cosh_add, Complex.cosh_mul_I, Complex.sinh_mul_I,
        Complex.ofReal_im] at h4
    rw [← Complex.re_add_im φ, Complex.cosh_add, Complex.cosh_mul_I, Complex.sinh_mul_I,
        Complex.ofReal_re] at h5
    rw [← Complex.ofReal_cosh, ← Complex.ofReal_sinh, ← Complex.ofReal_cos,
        ← Complex.ofReal_sin] at h4 h5
    simp only [Complex.add_im, Complex.add_re, Complex.mul_im, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, zero_mul, add_zero, zero_add,
          sub_zero,
      mul_one, sub_self] at h4 h5
    have h6 : Real.sin φ.im ≠ 0 := (Real.sin_neg_of_neg_of_neg_pi_lt h3 (by linarith)).ne
    have h7 : φ.re = 0 := by
      rcases mul_eq_zero.1 h4 with h | h
      · exact Real.sinh_eq_zero.1 h
      · exact absurd h h6
    rw [h7, Real.cosh_zero, one_mul] at h5
    have h8 : -φ.im = saddleAngle u := by
      refine Real.injOn_cos ⟨by linarith, by linarith⟩ ⟨hm.1.le, by linarith [hm.2]⟩ ?_
      rw [Real.cos_neg, hc, h5]
    apply Complex.ext
    · simp [phiOf, h7]
    · simp [phiOf]; linarith
  · rintro rfl
    refine ⟨?_, ?_, ?_⟩
    · rw [e, ← hc, phiOf, Complex.cosh_neg, mul_comm, Complex.cosh_mul_I, Complex.ofReal_cos]
    · simp [phiOf]; exact hm.2
    · simp [phiOf]; exact hm.1

end MathlibExt.FigureEightGrowth
