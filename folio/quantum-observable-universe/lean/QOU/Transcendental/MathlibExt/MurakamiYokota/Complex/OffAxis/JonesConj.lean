import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.PhiCConj

/-!
# The limit off the imaginary axis: `jones_conj`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `jones_conj`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- The colored Jones polynomial under `u ↦ -conj u`. -/
theorem jones_conj (u : ℂ) (N : ℕ) : coloredJones41 (exp (xiC u / N)) N =
    conj (coloredJones41 (exp (xiC (-conj u) / N)) N) := by
  have h1 : ∀ q : ℂ, coloredJones41 (conj q) N = conj (coloredJones41 q N) := fun q => by
    simp only [coloredJones41, habiroTerm, map_sum, map_prod, map_mul, map_sub, map_pow, map_one,
      Ring.inverse_eq_inv', map_inv₀]
  have h2 : exp (xiC u / N) = Ring.inverse (conj (exp (xiC (-conj u) / N))) := by
    rw [Ring.inverse_eq_inv', ← Complex.exp_conj, ← Complex.exp_neg]
    congr 1
    simp only [xiC, map_div₀, map_add, map_neg, map_mul, Complex.conj_ofReal, Complex.conj_I,
      map_ofNat, map_natCast, Complex.conj_conj]
    ring
  rw [h2, coloredJones41_bar_symmetric ((map_ne_zero _).2 (exp_ne_zero _)).isUnit, h1]

end MathlibExt.MurakamiYokota
