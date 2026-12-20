import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhaseSelfDual
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 3 of 8: `phiB_self_dual`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiB_self_dual
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **Modular-double self-duality** `Φ_{b⁻¹} = Φ_b` — sorry-free. -/
theorem phiB_self_dual (b z : ℝ) : phiB b⁻¹ z = phiB b z := by
  unfold phiB
  rw [phase_self_dual]


end QOU.MathlibExt.FaddeevPhiBRealIntegral
