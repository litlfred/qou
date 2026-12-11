import BraidKnotOctonion.FigureEightDeformedMeridianWinding
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Archimedean `P = 2π` Specialisation of `FigureEightDeformedMeridianWinding`

Instantiates `QOU.Knot.DeformedMeridianWinding` at logarithmic period
`P = 2 * Real.pi` over `ℂ`.
-/

namespace QOU.Transcendental.BraidKnotOctonion.FigureEightDeformedMeridianWindingReal

open QOU.Knot.DeformedMeridianWinding

/-- Complex meridian holonomy `a - 2πi · k` at period `2π`. -/
noncomputable def meridianComplex (a : ℝ) (k : ℕ) : ℂ :=
  ⟨(meridian (2 * Real.pi) a k).re, (meridian (2 * Real.pi) a k).im⟩

theorem meridianComplex_normSq_ge_floor (a : ℝ) (k : ℕ) (hk : 1 ≤ k) :
    (2 * Real.pi) * (2 * Real.pi) ≤ Complex.normSq (meridianComplex a k) := by
  have hP : 0 < 2 * Real.pi := by positivity
  have h := meridian_normSq_ge_floor hP a k hk
  simpa [meridianComplex, Complex.normSq_apply, normSq] using h

end QOU.Transcendental.BraidKnotOctonion.FigureEightDeformedMeridianWindingReal
