import QOU.Transcendental.QCalculus.FigureEightResurgence.LineStateEq
import QOU.Transcendental.MathlibExt.FaddeevStateExtension
import QOU.Transcendental.MathlibExt.FaddeevStateShift

/-!
# The state integral over a line to the right of the poles

One step of the chain in `FigureEightResurgence.lean`.

The residue at the double pole `0` is exactly the difference of the lines left and right of `0`.

Archimedean step: T3 state_eq_line
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral as an integral over any line to the right of the poles.** -/
theorem state_eq_line {G : ℂ → ℂ → ℂ} (hG : IsState G) {b ζ : ℂ} (hb : 0 < b.re) {h : ℝ} (h0 : 0 < h)
    (hζ : |ζ.re| < (b + b⁻¹).re / 2 - h) : G ζ b = Complex.Faddeev.lineState h b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hw : |ζ.re| < Complex.Faddeev.stripWidth b := by
    unfold Complex.Faddeev.stripWidth
    have := lt_min hb hbi
    linarith
  obtain ⟨a1, a2, a3, -⟩ := Complex.Faddeev.pickLine_admissible hb hw
  obtain ⟨h₁, p1, p2⟩ := exists_between (lt_min h0 (lt_min hb hbi))
  rw [lt_min_iff, lt_min_iff] at p2
  obtain ⟨q1, q2, q3⟩ := p2
  rw [hG.eq ζ b hb hw, Complex.Faddeev.stateWide, Complex.Faddeev.stateStrip,
    ← Complex.Faddeev.lineState_sub hb a1 p1 a2 a3 q2 q3 (by linarith), add_sub_cancel]
  exact (lineState_eq hb p1 q1.le hζ).2

end QOU.QCalculus.FigureEightResurgence
