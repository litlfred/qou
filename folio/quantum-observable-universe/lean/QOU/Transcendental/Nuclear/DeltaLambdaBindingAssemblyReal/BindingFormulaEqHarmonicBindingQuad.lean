import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.BindingFormulaOfImV
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 2 of 8: `binding_formula_eq_harmonicBindingQuad`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_formula_eq_harmonicBindingQuad
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- Bridge from `A * (V₄₁ 𝔲).im` to the algebraic `harmonicBindingQuad` polynomial. -/
theorem binding_formula_eq_harmonicBindingQuad (A : ℝ) (𝔲 : ℂ) :
    (A * (V₄₁ 𝔲).im : ℝ) = harmonicBindingQuad A cuspModulus 𝔲.re 𝔲.im :=
  binding_formula_of_imV₄₁ A 𝔲
end QOU.QBeta.DeltaLambdaBindingAssembly
