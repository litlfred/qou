import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LeadingTerm.JonesLimit
import QOU.Transcendental.MathlibExt.MurakamiYokota.Corrected

/-!
# The limit off the imaginary axis: `cLiTwoExt_exp`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cLiTwoExt_exp`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- `S(u) = Li₂(e^{u-φ}) - Li₂(e^{u+φ}) - uφ`, for complex `u`; this is the function which gives the
`SL(2; ℂ)` Chern-Simons invariant. -/
noncomputable def chernSimonsS (u : ℂ) : ℂ :=
  cLiTwoExt (exp (u - phiC u)) - cLiTwoExt (exp (u + phiC u)) - u * phiC u

/-- The inversion formula of the dilogarithm at `e^z`. -/
theorem cLiTwoExt_exp {z : ℂ} {a : ℝ} (hz : 0 < z.re) (hs : Real.sin z.im ≠ 0)
    (h1 : -Real.pi < z.im + a) (h2 : z.im + a ≤ Real.pi) (ha : exp (a * I) = -1) :
    cLiTwoExt (exp z) = -((Real.pi ^ 2 / 6 : ℝ) : ℂ) - cLiTwo (exp (-z)) - (z + a * I) ^ 2 / 2 := by
  have him : (exp z).im ≠ 0 := by
    rw [Complex.exp_im]; exact mul_ne_zero (Real.exp_pos _).ne' hs
  have h4 := invCombo_eq (w := exp z) (Or.inr (by rw [Complex.neg_im]; exact neg_ne_zero.2 him))
  unfold invCombo at h4
  have h3 : exp (z + a * I) = -exp z := by rw [Complex.exp_add, ha]; ring
  rw [← h3, Complex.log_exp (by simpa using h1) (by simpa using h2), ← Complex.exp_neg,
    cLiTwoExt_eq_cLiTwo (y := exp (-z))
      (by rw [norm_exp, Real.exp_lt_one_iff]; simpa using hz)] at h4
  linear_combination h4

end MathlibExt.MurakamiYokota
