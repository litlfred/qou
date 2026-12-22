import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.BindingFormulaEqHarmonicBindingQuad
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 3 of 8: `binding_sign_pos_of_boost_dominated`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_sign_pos_of_boost_dominated
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- Boost-dominated positivity (`𝔲.im² < 𝔲.re²`) for `A > 0`. -/
theorem binding_sign_pos_of_boost_dominated (A : ℝ) (𝔲 : ℂ)
    (hA : 0 < A) (hboost : 𝔲.im ^ 2 < 𝔲.re ^ 2) :
    0 < A * (V₄₁ 𝔲).im := by
  rw [binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_pos_of_boost hA cuspModulus_pos hboost
end QOU.QBeta.DeltaLambdaBindingAssembly
