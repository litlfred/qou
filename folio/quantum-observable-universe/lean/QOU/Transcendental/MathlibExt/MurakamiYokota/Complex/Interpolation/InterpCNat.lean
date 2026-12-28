import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.InterpCZero

/-!
# Interpolation of the partial products: `interpC_nat`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `interpC_nat`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem interpC_nat {u h : ℂ} (hu : 0 < u.re) (hh : 0 < h.re) (k : ℕ) :
    interpC u h (k * h) = ∏ j ∈ Finset.range k, (2 * cosh u - 2 * cosh ((j + 1) * h)) := by
  induction k with
  | zero => simpa using interpC_zero hu hh
  | succ k ih =>
    have e : ((k + 1 : ℕ) : ℂ) * h = k * h + h := by push_cast; ring
    have hr : 0 ≤ ((k : ℂ) * h).re + u.re := by
      have : ((k : ℂ) * h).re = k * h.re := by
        rw [← Complex.ofReal_natCast, Complex.re_ofReal_mul]
      rw [this]; positivity
    rw [e, interpC_add hh hr, ih, Finset.prod_range_succ]
    congr 3; ring_nf

end MathlibExt.MurakamiYokota
