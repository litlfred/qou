import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.EqMulOfFiveTermS
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The smooth instance of the Dolbeault structure

The fibre is the real cotangent space `ℂ →L[ℝ] ℂ`, the class is "smooth on an open
neighbourhood", and `d = fderiv ℝ`. The complex structure `J` is precomposition with the
rotation by `i`, which is the Reeb operator `reebM_i` of the Bring cone restricted to the plane
`span(1, i)` (`reebRot_ofComplex`); `dz̄` is complex conjugation, the restriction of the real
structures `realStr (orthW c d)` (`realStr_ofComplex`).

Archimedean step: T1 `inClass_smooth_of_fiveTerm` (T1: analyticity in a continuous variable,
here regularity of a continuous five-term solution; the rest of the file is meant to be restated
on cuts).

Archimedean step: T3 `reebRot_apply`. The remaining 22 statement(s) of this file are one per module in the `Smooth/` chain; import `QOU.Transcendental.MassTheory.BlochRigidity.Smooth.BlochSuslinRigidityBlochDViaDolbeault` for all of them.

-/

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller


open QOU.Tetraplectic


/-- Rotation by `i`, as a real-linear map of the plane. -/
noncomputable def reebRot : ℂ →L[ℝ] ℂ := (I • ContinuousLinearMap.id ℂ ℂ).restrictScalars ℝ

theorem reebRot_apply (v : ℂ) : reebRot v = I * v := by simp [reebRot]

/-- `dz̄`, complex conjugation, is the restriction of each real structure `realStr (orthW c d)`. -/
theorem conjCLE_ofComplex {c d : ℝ} (h : c * c + d * d = 1) (v : ℂ) :
    ofComplex (conjCLE.toContinuousLinearMap v) = realStr (orthW c d) (ofComplex v) := by
  rw [realStr_ofComplex h]; rfl



end QOU.Archimedean.BlochRigidity
