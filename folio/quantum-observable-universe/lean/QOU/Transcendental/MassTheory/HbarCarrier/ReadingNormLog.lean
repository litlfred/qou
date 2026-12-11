/-
# The model shape satisfies the class

Archimedean step: T3 `hbarReading_normLog`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs
import QOU.Transcendental.MassTheory.HbarCarrier.HasDerivNormLog

namespace QOU.Transcendental.MassTheory.HbarCarrier


/-- The model shape satisfies the class: satisfiable, and constrains only the remainder. -/
theorem hbarReading_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    hbarReading (normLog V c) h = V / h ^ 2 := by
  unfold hbarReading
  rw [(hasDerivAt_normLog V c hh).deriv]; ring

end QOU.Transcendental.MassTheory.HbarCarrier
