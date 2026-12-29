import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.ExpoCSaddle

/-!
# The limit off the imaginary axis: `expoC_saddle_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `expoC_saddle_eq`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- The value of the exponent at the saddle point is `S(u)`. -/
theorem expoC_saddle_eq {u : ℂ} {δ : ℝ} (hd : SmallData u δ) :
    expoC u (saddle u) = chernSimonsS u := by
  have hpi1 := Real.pi_gt_d2
  have hpi2 := Real.pi_lt_d2
  norm_num at hpi1 hpi2
  have ha := hd.pos
  obtain ⟨b1, b2⟩ := abs_le.1 ((abs_im_le_norm u).trans hd.small)
  obtain ⟨x1, x2⟩ := abs_le.1 hd.re_le
  obtain ⟨m1, m2⟩ := abs_le.1 hd.im_mem
  have hr : (saddle u).re = (phiC u).re := by simp [saddle]
  have hi : (saddle u).im = (phiC u).im + 2 * Real.pi := by simp [saddle]
  rw [hr] at x1 x2
  rw [hi] at m1 m2
  have k1 := cLiTwoExt_exp (z := u - phiC u) (a := -Real.pi) (by rw [Complex.sub_re]; linarith)
    (by
      rw [Complex.sub_im]
      exact (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).ne')
    (by rw [Complex.sub_im]; linarith) (by rw [Complex.sub_im]; linarith)
    (by rw [Complex.ofReal_neg, neg_mul, Complex.exp_neg, Complex.exp_pi_mul_I]; norm_num)
  have k2 := cLiTwoExt_exp (z := u + phiC u) (a := Real.pi) (by rw [Complex.add_re]; linarith)
    (by
      rw [Complex.add_im]
      exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne)
    (by rw [Complex.add_im]; linarith) (by rw [Complex.add_im]; linarith)
    Complex.exp_pi_mul_I
  rw [chernSimonsS, k1, k2, expoC_saddle, show -(u - phiC u) = phiC u - u by ring,
    show -(u + phiC u) = -phiC u - u by ring]
  push_cast
  ring

end MathlibExt.MurakamiYokota
