import QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal.RealSubstratePhaseFrozen
import QOU.Nuclear.DeltaLambdaBindingAssembly
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.PhaseSensitivityTimesFrozenDisplacement

/-!
# `DeltaLambdaBindingAssemblyReal`, step 7 of 8: `binding_formula_sub_of_same_re`

Split from `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 binding_formula_sub_of_same_re
-/

set_option autoImplicit false
namespace QOU.QBeta.DeltaLambdaBindingAssembly
open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ArgUPhaseBranchSelection

/-- Mirror-pair binding difference for two deformations sharing `𝔲₁.re = 𝔲₂.re`. -/
theorem binding_formula_sub_of_same_re (A : ℝ) (𝔲₁ 𝔲₂ : ℂ) (hre : 𝔲₁.re = 𝔲₂.re) :
    A * (V₄₁ 𝔲₁).im - A * (V₄₁ 𝔲₂).im =
      A * cuspModulus * (𝔲₂.im ^ 2 - 𝔲₁.im ^ 2) := by
  rw [binding_formula_eq_harmonicBindingQuad, binding_formula_eq_harmonicBindingQuad]
  exact harmonicBindingQuad_sub_of_same_re A cuspModulus 𝔲₁.re 𝔲₁.im 𝔲₂.re 𝔲₂.im hre

end QOU.QBeta.DeltaLambdaBindingAssembly
