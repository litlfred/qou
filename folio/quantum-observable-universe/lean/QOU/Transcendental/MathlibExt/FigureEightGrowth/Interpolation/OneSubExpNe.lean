import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.QPochInfNeZero

/-!
# An interpolation of the partial products: `one_sub_exp_ne`

A step of `Interpolation`.

Archimedean step: T3 one_sub_exp_ne
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem one_sub_exp_ne {u : ℝ} (hu : 0 < u) : (1 - exp (-u) : ℂ) ≠ 0 := by
  rw [← Complex.ofReal_neg, ← Complex.ofReal_exp]
  have : Real.exp (-u) < 1 := Real.exp_lt_one_iff.2 (neg_lt_zero.2 hu)
  exact_mod_cast (sub_pos.2 this).ne'

end MathlibExt.FigureEightGrowth
