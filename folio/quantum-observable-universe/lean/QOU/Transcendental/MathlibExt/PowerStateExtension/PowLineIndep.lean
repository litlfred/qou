import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineSub

/-!
# Independence of the line

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 powLine_indep
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- **The integral does not depend on the line** `Re w = h`, `0 < h < min(Re b, Re b⁻¹)`, on which it converges. -/
theorem powLine_indep {A D : ℕ} (hAD : A + D = 3) {b ζ : ℂ} {h h' : ℝ} (hb : 0 < b.re) (a1 : 0 < h) (a2 : h < b.re)
    (a3 : h < b⁻¹.re) (a4 : InStrip A D h b ζ) (b1 : 0 < h') (b2 : h' < b.re) (b3 : h' < b⁻¹.re)
    (b4 : InStrip A D h' b ζ) : powLine A D h b ζ = powLine A D h' b ζ := by
  have m : 0 < min b.re b⁻¹.re := lt_min hb (a1.trans a3)
  have m1 := min_le_left b.re b⁻¹.re
  have m2 := min_le_right b.re b⁻¹.re
  have e1 := powLine_sub hAD hb (h₀ := -(min b.re b⁻¹.re / 2)) (by linarith) a1 (by linarith) (by linarith) a2 a3 a4
  have e2 := powLine_sub hAD hb (h₀ := -(min b.re b⁻¹.re / 2)) (by linarith) b1 (by linarith) (by linarith) b2 b3 b4
  linear_combination e1 - e2

end Complex.Faddeev
