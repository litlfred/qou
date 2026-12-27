import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.InterpAdd

/-!
# An interpolation of the partial products: `interp_nat`

A step of `Interpolation`.

Archimedean step: T3 interp_nat
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem interp_nat {u : ℝ} (hu : 0 < u) {h : ℂ} (hh : 0 < h.re) (k : ℕ) :
    interp u h (k * h) = ∏ j ∈ Finset.range k, (2 * cosh u - 2 * cosh ((j + 1) * h)) := by
  induction k with
  | zero => simpa using interp_zero hu hh
  | succ k ih =>
    have e : ((k + 1 : ℕ) : ℂ) * h = k * h + h := by push_cast; ring
    have hr : 0 ≤ ((k : ℂ) * h).re + u := by
      have : ((k : ℂ) * h).re = k * h.re := by
        rw [← Complex.ofReal_natCast, Complex.re_ofReal_mul]
      rw [this]; positivity
    rw [e, interp_add hh hr, ih, Finset.prod_range_succ]
    congr 3; ring

end MathlibExt.FigureEightGrowth
