import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 1 of 8: `binding_formula_of_imV₄₁`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_formula_of_imV₄₁
-/

set_option autoImplicit false

namespace QOU.QBeta.DeltaLambdaBindingAssembly

open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- **The figure-eight binding formula:** `A * (V₄₁ 𝔲).im = A * cuspModulus * (𝔲.re² - 𝔲.im²)`. -/
theorem binding_formula_of_imV₄₁ (A : ℝ) (𝔲 : ℂ) :
    (A * (V₄₁ 𝔲).im : ℝ) = A * cuspModulus * (𝔲.re ^ 2 - 𝔲.im ^ 2) := by
  rw [imV₄₁]
  ring
end QOU.QBeta.DeltaLambdaBindingAssembly
