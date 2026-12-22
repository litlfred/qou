import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBSelfDual
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `FaddeevPhiBRealIntegral`, step 4 of 8: `norm_phiB`

Split from `QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_phiB
-/


namespace QOU.MathlibExt.FaddeevPhiBRealIntegral

open Real MeasureTheory


/-- **Unitarity** `‖Φ_b(z)‖ = 1` — the phase is real. -/
theorem norm_phiB (b z : ℝ) : ‖phiB b z‖ = 1 := by
  unfold phiB
  simp [Complex.norm_exp]


end QOU.MathlibExt.FaddeevPhiBRealIntegral
