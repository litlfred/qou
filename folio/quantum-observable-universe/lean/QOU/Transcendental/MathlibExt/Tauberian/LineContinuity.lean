import QOU.Core.Tauberian.VerticalLine
import Mathlib.Analysis.Complex.Basic

/-!
# Continuity on vertical lines

A function that is continuous on `Re s ≥ 1` is continuous along the lines `Re s = 1 + σ`, `σ ≥ 0`.

Archimedean step: T3 `continuous_on_vline`
-/

set_option autoImplicit false

namespace Tauberian

open Complex

/-- A function that is continuous on `Re s ≥ 1` is continuous on each vertical line in this half-plane. -/
theorem continuous_on_vline {G : ℂ → ℂ} (hG : ContinuousOn G {s | 1 ≤ s.re}) {c σ : ℝ} (hσ : 0 ≤ σ) : Continuous fun t => G (vline c σ t) :=
  hG.comp_continuous (by show Continuous fun t => vline c σ t; simp only [vline_eq]; fun_prop) fun t => by
    show 1 ≤ 1 + σ
    linarith

end Tauberian
