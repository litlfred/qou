import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpFamilies
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The singular points off the real axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 center_im
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- The first singular points of the towers have imaginary part at least `δ`. -/
theorem center_im {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {δ : ℝ} (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (j : Fin 3) :
    δ ≤ (cenP z c j).im ∧ δ ≤ (cenM z c j).im := by
  have pi := Real.pi_gt_d2
  obtain ⟨-, rs, -⟩ := rates h
  fin_cases j
  · refine ⟨?_, ?_⟩ <;> simp [cenP, cenM] <;> linarith
  · refine ⟨?_, ?_⟩ <;> simp [cenP, cenM] <;> linarith
  · refine ⟨?_, ?_⟩ <;> simp [cenP, cenM] <;> linarith

end QOU.QCalculus.FiveTwoResurgence
