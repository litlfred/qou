import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 2 of 8: `phase_self_dual`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_self_dual
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- The phase is self-dual: kernel symmetry plus `(b⁻¹)⁻¹ = b`. -/
theorem phase_self_dual (b z : ℝ) : phase b⁻¹ z = phase b z := by
  unfold phase
  rw [J_self_dual, inv_inv]
  ring


end QOU.MathlibExt.FaddeevPhiBRealIntegral
