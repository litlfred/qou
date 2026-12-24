import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.BindingSignNegOfSpinDominated
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 5 of 8: `sign_flip_forces_both_regimes`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sign_flip_forces_both_regimes
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- A sign flip of `(V₄₁ 𝔲).im` between `𝔲₁` and `𝔲₂` forces `𝔲₁` boost-dominated and
`𝔲₂` spin-dominated. -/
theorem sign_flip_forces_both_regimes (𝔲₁ 𝔲₂ : ℂ)
    (hpos : 0 < (V₄₁ 𝔲₁).im) (hneg : (V₄₁ 𝔲₂).im < 0) :
    𝔲₁.im ^ 2 < 𝔲₁.re ^ 2 ∧ 𝔲₂.re ^ 2 < 𝔲₂.im ^ 2 :=
  signflip_forces_diagonal_cross hpos hneg
end QOU.QBeta.DeltaLambdaBindingAssembly
