import QOU.Transcendental.MassTheory.KohnoTwoPoint.RealQAdmissible

/-!
# `KohnoTwoPoint`, step 4 of 5: `kzExchange_zero`

Split from `QOU.Transcendental.MassTheory.KohnoTwoPoint` so that each module carries one archimedean step.
The file's overview is in `KohnoTwoPoint.lean`. Statement and proof unchanged.

Archimedean step: T3 kzExchange_zero
-/

open Set
namespace QOU.Mass.KohnoTwoPoint
section Analysis

/-- **The classical shadow is the flip, an involution.** At `c = 0` (`q = 1`, no deformation)
the KZ exchange is the transposition of the two points: the shadow involution
`QOU.Mass.HeckeMonodromy.shadow_involution`, here at the specialisation `c = 0`. -/
theorem kzExchange_zero : kzExchange 0 = flip := by
  simp [kzExchange, halfMonodromy]

end Analysis
end QOU.Mass.KohnoTwoPoint
