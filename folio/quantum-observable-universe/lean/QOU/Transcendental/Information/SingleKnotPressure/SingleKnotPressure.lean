import QOU.Transcendental.Information.SingleKnotPressure
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `SingleKnotPressure`, step 2 of 3: `singleKnot_pressure`

Split from `QOU.Transcendental.Information.SingleKnotPressure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 singleKnot_pressure
-/


namespace QOU.Transcendental.Information


/-- **Single-knot pressure.** `P = -dF/dV = T/V`, so `P V = T`; with `T = ℏ_q`, `P_q V_q = ℏ_q`. -/
theorem singleKnot_pressure {T w V : ℝ} (hw : 0 < w) (hV : 0 < V) :
    -(deriv (fun V => -T * Real.log (V * w)) V) = T / V ∧
      -(deriv (fun V => -T * Real.log (V * w)) V) * V = T := by
  rw [(singleKnot_freeEnergy_hasDerivAt hw hV).deriv]
  refine ⟨by ring, ?_⟩
  field_simp


end QOU.Transcendental.Information
