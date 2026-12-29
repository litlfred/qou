import QOU.Transcendental.MathlibExt.PowerStateExtension.Defs
import QOU.Transcendental.MathlibExt.PowerStateExtension.PowLineRight

/-!
# The analytic state integral on any line

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 isPower_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The analytic function equals the integral over every line to the right of the poles on which it converges. -/
theorem isPower_eq {A D : ℕ} {G : ℂ → ℂ → ℂ} (hG : IsPower A D G) {ζ b : ℂ} {h : ℝ} (hb : 0 < b.re) (hb1 : ‖b‖ < 1)
    (h0 : 0 < h) (hζ : InStrip A D h b ζ) : G ζ b = powLine A D h b ζ := by
  have m0 : 0 < min h (b.re / 2) := lt_min h0 (by linarith)
  have m1 : min h (b.re / 2) ≤ h := min_le_left _ _
  rw [← (powLine_right hb m0 m1 hζ).2]
  refine hG.eq _ _ _ hb hb1 m0 ((min_le_right _ _).trans_lt (by linarith)) ⟨hζ.1.trans_le ?_, hζ.2.trans_le ?_⟩ <;> gcongr

end Complex.Faddeev
