import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Final.ExistsLogOfNorm

/-!
# The theorem for complex parameters: `norm_limit_of_log`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `norm_limit_of_log`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The real part of a limit of logarithms. -/
theorem norm_limit_of_log {J l : ℕ → ℂ} {L : ℂ} (h1 : ∀ᶠ N in atTop, exp (l N) = J N)
    (h2 : Tendsto (fun N : ℕ => l N / N) atTop (𝓝 L)) :
    Tendsto (fun N : ℕ => Real.log ‖J N‖ / N) atTop (𝓝 L.re) := by
  refine ((Complex.continuous_re.tendsto _).comp h2).congr' ?_
  filter_upwards [h1] with N h3
  simp only [Function.comp]
  rw [← h3, norm_exp, Real.log_exp, ← Complex.ofReal_natCast, Complex.div_ofReal_re]

end MathlibExt.MurakamiYokota
