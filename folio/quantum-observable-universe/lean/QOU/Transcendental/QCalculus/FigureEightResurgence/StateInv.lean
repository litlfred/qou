import QOU.Transcendental.QCalculus.FigureEightResurgence.ExtensionInv
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateEqLine

/-!
# The state integral under `b ↦ 1/b`

One step of the chain in `FigureEightResurgence.lean`.

The integrand is symmetric.

Archimedean step: T3 state_inv
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral at `ζ = 0` is symmetric under `b ↦ 1/b`.** -/
theorem state_inv {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℂ} (hb : 0 < b.re) : G 0 b⁻¹ = G 0 b := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h0 : 0 < (b.re + b⁻¹.re) / 4 := by positivity
  rw [state_eq_line hG hb h0 (by rw [zero_re, abs_zero, add_re]; linarith),
    state_eq_line hG hbi h0 (by rw [zero_re, abs_zero, add_re, inv_inv]; linarith)]
  unfold Complex.Faddeev.lineState
  refine integral_congr_ae (Eventually.of_forall fun y => ?_)
  have e := extension_inv hb (w := ((b.re + b⁻¹.re) / 4 : ℝ) + y * I) (by simpa using h0)
    (by simp only [add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]; linarith)
  simp only [Complex.Faddeev.stateKernel, inv_inv, e, add_comm b⁻¹ b]

end QOU.QCalculus.FigureEightResurgence
