/-
# With the prefactor the reading exceeds `V/ħ²`

Archimedean step: T3 `hbarReading_withPrefactor_ne`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs
import QOU.Transcendental.MassTheory.HbarCarrier.ReadingWithPrefactor

namespace QOU.Transcendental.MassTheory.HbarCarrier


/-- With the prefactor the reading is strictly above `V/ħ²`: the class cannot be stated on the
raw log of the Kashaev family without a remainder that cancels `3/(2ħ)`. -/
theorem hbarReading_withPrefactor_ne (V c : ℝ) {h : ℝ} (hh : 0 < h) :
    V / h ^ 2 < hbarReading (withPrefactor V c) h := by
  rw [hbarReading_withPrefactor V c hh]
  have : 0 < 3 / (2 * h) := by positivity
  linarith

end QOU.Transcendental.MassTheory.HbarCarrier
