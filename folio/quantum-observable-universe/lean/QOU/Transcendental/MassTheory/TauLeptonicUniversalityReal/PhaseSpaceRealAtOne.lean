import QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal.PhaseSpaceRealAtZero

/-!
# `TauLeptonicUniversalityReal`, step 2 of 3: `phaseSpaceReal_at_one`

Split from `QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TauLeptonicUniversalityReal.lean`.

Archimedean step: T1 phaseSpaceReal_at_one
-/

set_option autoImplicit false
namespace QOU.Archimedean

/-- Real boundary value `phaseSpaceReal 1 = 0`. -/
theorem phaseSpaceReal_at_one : phaseSpaceReal 1 = 0 :=
  phaseSpace_at_one Real.log Real.log_one

end QOU.Archimedean
