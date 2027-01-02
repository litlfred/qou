import QOU.Transcendental.MathlibExt.StateHeight.PowKernelLineLe

/-!
# The size of a state integral on the line through a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_powLine_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The state integral of a power of Faddeev's function over the line through a critical point `z₀` of the action**,
`−1 < Re z₀ < 0`, is at most a multiple of `e^{Re action(z₀)/b²}` for `0 < b ≤ 1`. -/
theorem norm_powLine_le {A D : ℕ} (hAD : 0 < A + D) {m : ℝ} {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) : ∃ C : ℝ, ∀ b : ℝ, 0 < b → b ≤ 1 →
      ‖powLine A D ((1 + b ^ 2 + z₀.re) / (2 * b)) b (m / b)‖ ≤ C * Real.exp ((action A D m z₀).re / b ^ 2) := by
  obtain ⟨g, ig, -, hg⟩ := powKernel_line_le hAD h1 h2 crit
  refine ⟨∫ y, g y, fun b hb hb1 => ?_⟩
  rw [powLine, ← integral_mul_const, ← integral_sub_right_eq_self _ (-(z₀.im / (2 * b)))]
  refine norm_integral_le_of_norm_le (ig.mul_const _) (Eventually.of_forall fun y => ?_)
  rw [sub_neg_eq_add]
  exact hg b hb hb1 y

end Complex.StateHeight
