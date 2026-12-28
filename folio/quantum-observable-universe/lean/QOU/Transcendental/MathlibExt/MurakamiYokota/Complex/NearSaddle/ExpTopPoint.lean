import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.HasDerivAtExpoD

/-!
# The growth rate near the saddle point: `exp_topPoint`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exp_topPoint`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

theorem exp_topPoint : exp (-topPoint) = 1 / 2 + (√3 / 2 : ℝ) * I ∧
    exp topPoint = 1 / 2 - (√3 / 2 : ℝ) * I := by
  have e : exp topPoint = exp (-((Real.pi / 3 : ℝ) * I)) := by
    rw [← Complex.exp_periodic (-((Real.pi / 3 : ℝ) * I)), topPoint]; congr 1; push_cast; ring
  have e' : exp (-topPoint) = exp ((Real.pi / 3 : ℝ) * I) := by
    rw [Complex.exp_neg, e, ← Complex.exp_neg, neg_neg]
  rw [e, e', ← neg_mul, ← Complex.ofReal_neg, Complex.exp_mul_I, Complex.exp_mul_I,
    ← Complex.ofReal_cos, ← Complex.ofReal_sin, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    Real.cos_neg, Real.sin_neg, Real.cos_pi_div_three, Real.sin_pi_div_three]
  push_cast
  exact ⟨rfl, by ring⟩

end MathlibExt.MurakamiYokota
