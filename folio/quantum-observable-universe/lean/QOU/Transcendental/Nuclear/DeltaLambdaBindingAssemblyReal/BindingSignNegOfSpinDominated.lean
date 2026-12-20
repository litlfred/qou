import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.BindingSignPosOfBoostDominated
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 4 of 8: `binding_sign_neg_of_spin_dominated`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_sign_neg_of_spin_dominated
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- Spin-dominated negativity (`𝔲.re² < 𝔲.im²`) for `A > 0`. -/
theorem binding_sign_neg_of_spin_dominated (A : ℝ) (𝔲 : ℂ)
    (hA : 0 < A) (hspin : 𝔲.re ^ 2 < 𝔲.im ^ 2) :
    A * (V₄₁ 𝔲).im < 0 := by
  rw [binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_neg_of_spin hA cuspModulus_pos hspin
end QOU.QBeta.DeltaLambdaBindingAssembly
