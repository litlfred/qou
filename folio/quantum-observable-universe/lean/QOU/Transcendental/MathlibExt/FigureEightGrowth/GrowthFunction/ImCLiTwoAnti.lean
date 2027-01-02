import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.ArgOneSubNonpos

/-!
# The growth function on the imaginary axis: `im_cLiTwo_anti`

A step of `GrowthFunction`.

Archimedean step: T3 im_cLiTwo_anti
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- `Im Li₂ (e^{-a + iφ})` decreases in `a > 0` for `φ` in `[0, π]`. -/
theorem im_cLiTwo_anti {φ : ℝ} (h0 : 0 ≤ φ) (h1 : φ ≤ Real.pi) {a b : ℝ} (ha : 0 < a)
    (hab : a ≤ b) :
    (cLiTwo (exp (-b + φ * I))).im ≤ (cLiTwo (exp (-a + φ * I))).im := by
  have hd : ∀ t : ℝ, 0 < t → HasDerivAt (fun t : ℝ => (cLiTwo (exp (-t + φ * I))).im)
      ((log (1 - exp (-t + φ * I))).im) t := fun t ht => by
    have h2 : HasDerivAt (fun t : ℝ => (-(t : ℂ) + φ * I)) (-1) t :=
      ((hasDerivAt_id t).ofReal_comp.neg).add_const _
    have h3 := (hasDerivAt_cLiTwo_exp (w := -t + φ * I) (by simpa using ht)).comp t h2
    have h4 := Complex.imCLM.hasFDerivAt.comp_hasDerivAt t h3
    refine HasDerivAt.congr_deriv (f := fun t : ℝ => (cLiTwo (exp (-t + φ * I))).im) h4 ?_
    simp
  refine antitoneOn_of_deriv_nonpos (convex_Ici a)
      (f := fun t : ℝ => (cLiTwo (exp (-t + φ * I))).im)
    (fun t ht => (hd t (ha.trans_le ht)).continuousAt.continuousWithinAt)
    (fun t ht => ?_) (fun t ht => ?_) (mem_Ici.2 le_rfl) hab hab
  · rw [interior_Ici] at ht
    exact (hd t (ha.trans ht)).differentiableAt.differentiableWithinAt
  · rw [interior_Ici] at ht
    have ht' : 0 < t := ha.trans ht
    rw [(hd t ht').deriv]
    refine arg_one_sub_nonpos ?_ ?_
    · rw [norm_exp]; simpa using ht'
    · rw [Complex.exp_im]
      have : 0 ≤ Real.sin φ := Real.sin_nonneg_of_nonneg_of_le_pi h0 h1
      simpa using mul_nonneg (Real.exp_pos (-t)).le this

end MathlibExt.FigureEightGrowth
