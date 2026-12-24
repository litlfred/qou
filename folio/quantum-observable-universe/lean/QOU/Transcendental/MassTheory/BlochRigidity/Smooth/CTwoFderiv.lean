import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.COneFderiv
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 9 of 23: `cTwo_fderiv`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cTwo_fderiv
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic

theorem cTwo_fderiv (f : ℂ → ℂ) (z : ℂ) :
    cTwo (fderiv ℝ f z) = Dolbeault.dzbar f z := rfl


/-- `dz` as a real-linear map: the identity. -/
noncomputable def eZ : ℂ →L[ℝ] ℂ := ContinuousLinearMap.id ℝ ℂ

/-- `dz̄` as a real-linear map: complex conjugation. -/
noncomputable def eZbar : ℂ →L[ℝ] ℂ := conjCLE.toContinuousLinearMap


end QOU.Archimedean.BlochRigidity
