import QOU.MassTheory.tau_leptonic_universality
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `TauLeptonicUniversalityReal`, step 1 of 3: `phaseSpaceReal_at_zero`

Split from `QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TauLeptonicUniversalityReal.lean`.

Archimedean step: T1 phaseSpaceReal_at_zero
-/

set_option autoImplicit false
namespace QOU.Archimedean

/-- Real-analytic leptonic phase-space factor `f(x) = phaseSpace Real.log x`. -/
noncomputable abbrev phaseSpaceReal (x : ℝ) : ℝ :=
  phaseSpace Real.log x

/-- Real boundary value `phaseSpaceReal 0 = 1`. -/
theorem phaseSpaceReal_at_zero : phaseSpaceReal 0 = 1 :=
  phaseSpace_at_zero Real.log

end QOU.Archimedean
