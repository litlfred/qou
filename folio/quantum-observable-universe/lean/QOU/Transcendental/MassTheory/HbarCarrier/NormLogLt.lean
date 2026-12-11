/-
# The variable matters: `log q` versus `ħ_q`

Archimedean step: T3 `hbarReading_normLog_lt`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs
import QOU.Transcendental.MassTheory.HbarCarrier.ReadingNormLog
import QOU.Transcendental.MassTheory.KashaevCarrier.OneSubInvLtLog

namespace QOU.Transcendental.MassTheory.HbarCarrier


/-- For `q > 1`, `ħ_q = 1 - q⁻¹ < log q`, so the reading in `log q` is strictly below the
reading in `ħ_q` (same `V > 0`): `V/(log q)² < V/ħ_q²`. -/
theorem hbarReading_normLog_lt {V : ℝ} (hV : 0 < V) {q : ℝ} (hq : 1 < q) (c : ℝ) :
    hbarReading (normLog V c) (Real.log q) < hbarReading (normLog V c) (1 - q⁻¹) := by
  have hq0 : 0 < q := by linarith
  have hpos : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hl : 0 < Real.log q := Real.log_pos hq
  rw [hbarReading_normLog V c hl.ne', hbarReading_normLog V c hpos.ne']
  have hlt := QOU.Transcendental.MassTheory.KashaevCarrier.one_sub_inv_lt_log hq
  exact div_lt_div_of_pos_left hV (by positivity) (by nlinarith)

end QOU.Transcendental.MassTheory.HbarCarrier
