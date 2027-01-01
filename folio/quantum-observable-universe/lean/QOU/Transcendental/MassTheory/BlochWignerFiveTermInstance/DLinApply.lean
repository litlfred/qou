import QOU.Core.BlochWignerFiveTermInstance
import QOU.Transcendental.QCalculus.ComplexRogersDilog.BranchIm
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `BlochWignerFiveTermInstance`, step 1 of 24: `DLin_apply`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 DLin_apply
-/

open Complex QOU.MathlibExt

namespace QOU.Archimedean.FiveTermProof

/-- Neumann–Zagier formula. -/
noncomputable def DNZ (z : ℂ) : ℝ := (cLiTwoExt z).im + Real.log ‖z‖ * Complex.arg (1 - z)

/-- the coefficient of the derivative -/
noncomputable def cD (z : ℂ) : ℂ :=
  -((Real.log ‖z‖ : ℝ) : ℂ) / (1 - z) - ((Real.log ‖1 - z‖ : ℝ) : ℂ) / z

noncomputable def DLin (z : ℂ) : ℂ →L[ℝ] ℝ :=
  Complex.imCLM.comp ((ContinuousLinearMap.mul ℝ ℂ) (cD z))

@[simp] theorem DLin_apply (z v : ℂ) : DLin z v = (cD z * v).im := rfl

end QOU.Archimedean.FiveTermProof
