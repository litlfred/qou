import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.SignFlipForcesBothRegimes
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 6 of 8: `real_substrate_phase_frozen`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 real_substrate_phase_frozen
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- For `1 ≤ q₀`, `Complex.arg (2 * ln q₀) = 0` (the real substrate freezes the meridian phase). -/
theorem real_substrate_phase_frozen {q₀ : ℝ} (hq : 1 ≤ q₀) :
    Complex.arg ((2 * Real.log q₀ : ℝ) : ℂ) = 0 :=
  substrate_meridian_arg_zero hq
end QOU.QBeta.DeltaLambdaBindingAssembly
