import QOU.Transcendental.MathlibExt.Tauberian.Wave
import QOU.Core.Tauberian.VerticalLine
import Mathlib.Analysis.Fourier.RiemannLebesgueLemma

/-!
# The regular part for large y

The integral over the line `Re s = 1` against a wave tends to `0` as the frequency grows, by the lemma of Riemann and Lebesgue.

Archimedean step: T3 `tendsto_regular_atTop`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {h : ℝ → ℂ}

/-- The regular part vanishes in the limit `y → ∞`, by the lemma of Riemann and Lebesgue. -/
theorem tendsto_regular_atTop (G : ℂ → ℂ) (c : ℝ) {R : ℝ} (hR : 0 < R) :
    Tendsto (fun y => ∫ t, h t * wave t (-(R * y)) * G (vline c 0 t)) atTop (𝓝 0) := by
  have h1 := (Real.zero_at_infty_fourierIntegral fun t => h t * G (vline c 0 t)).comp
    ((tendsto_neg_atTop_atBot.comp (tendsto_id.const_mul_atTop hR)).mono_right atBot_le_cocompact)
  refine h1.congr fun y => ?_
  show 𝓕 (fun t => h t * G (vline c 0 t)) (-(R * y)) = _
  rw [fourier_eq]
  exact integral_congr_ae (Eventually.of_forall fun t => by ring)

end Tauberian
