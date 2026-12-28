import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.PhiCNeg

/-!
# The limit off the imaginary axis: `phiC_conj`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `phiC_conj`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- `φ` under complex conjugation, near `0`. -/
theorem phiC_conj : ∀ᶠ u in 𝓝 (0 : ℂ), phiC (conj u) = -conj (phiC u) := by
  have c1 : ContinuousAt (fun u : ℂ => 1 - (cosh u - 1 / 2) ^ 2) 0 := by fun_prop
  have h1 : 1 - (cosh (0 : ℂ) - 1 / 2) ^ 2 ∈ slitPlane := by left; simp; norm_num
  have h2 : cosRoot 0 ∈ slitPlane := by
    rw [cosRoot_zero]; left
    rw [Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_three]; norm_num
  have c2 : ContinuousAt cosRoot 0 := by
    unfold cosRoot
    exact (by fun_prop : ContinuousAt (fun u : ℂ => cosh u - 1 / 2) 0).add
      (continuousAt_const.mul (c1.cpow continuousAt_const h1))
  filter_upwards [c1.eventually (isOpen_slitPlane.mem_nhds h1),
    c2.eventually (isOpen_slitPlane.mem_nhds h2)] with u e1 e2
  have hc : cosh (conj u) - 1 / 2 = conj (cosh u - 1 / 2) := by
    rw [Complex.cosh_conj, map_sub, map_div₀, map_one, map_ofNat]
  have hp : (1 - (cosh (conj u) - 1 / 2) ^ 2) ^ (1 / 2 : ℂ) =
      conj ((1 - (cosh u - 1 / 2) ^ 2) ^ (1 / 2 : ℂ)) := by
    have e3 : conj (1 / 2 : ℂ) = 1 / 2 := by rw [map_div₀, map_one, map_ofNat]
    have e4 : 1 - (conj (cosh u - 1 / 2)) ^ 2 = conj (1 - (cosh u - 1 / 2) ^ 2) := by
      rw [map_sub conj 1, map_one, map_pow]
    rw [hc, e4, Complex.conj_cpow _ _ (Complex.slitPlane_arg_ne_pi e1), e3]
  have hr : cosRoot (conj u) = (conj (cosRoot u))⁻¹ := by
    refine eq_inv_of_mul_eq_one_left ?_
    have h := congrArg conj (cosRoot_mul u)
    rw [map_mul, map_one, map_sub conj, map_mul conj I, Complex.conj_I] at h
    rw [cosRoot, hp, hc]
    linear_combination h
  rw [phiC, hr, Complex.log_inv _ (by
    rw [Complex.arg_conj, if_neg (Complex.slitPlane_arg_ne_pi e2)]
    intro h
    have := Complex.neg_pi_lt_arg (cosRoot u)
    linarith), Complex.log_conj _ (Complex.slitPlane_arg_ne_pi e2), phiC, map_neg, neg_neg]

end MathlibExt.MurakamiYokota
