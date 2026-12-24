/-
# Instance for the model shape

Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs
import QOU.Transcendental.MassTheory.HbarCarrier.HasDerivNormLog
import QOU.Transcendental.MassTheory.HbarCarrier.ReadingNormLog

namespace QOU.Transcendental.MassTheory.HbarCarrier


instance normLog_carrier (V c : ℝ) {h : ℝ} [Fact (h ≠ 0)] :
    HbarDerivativeCarrier (normLog V c) V h :=
  ⟨(hasDerivAt_normLog V c (Fact.out)).differentiableAt, hbarReading_normLog V c Fact.out⟩

end QOU.Transcendental.MassTheory.HbarCarrier
