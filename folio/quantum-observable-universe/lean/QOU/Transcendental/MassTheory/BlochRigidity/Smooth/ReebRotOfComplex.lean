import QOU.Transcendental.MassTheory.BlochRigidity.Smooth
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 2 of 23: `reebRot_ofComplex`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reebRot_ofComplex
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic

/-- `reebRot` is the Reeb operator `reebM_i` of the Bring cone, restricted to the plane. -/
theorem reebRot_ofComplex (v : ℂ) : ofComplex (reebRot v) = reebM_i (ofComplex v) := by
  rw [reebRot_apply, reebM_i_ofComplex]

/-- The smooth class: `f` is `C^∞` on an open neighbourhood of `z`. -/
def SmoothNear (z : ℂ) (f : ℂ → ℂ) : Prop :=
  ∃ U : Set ℂ, IsOpen U ∧ z ∈ U ∧ ContDiffOn ℝ (⊤ : ℕ∞) f U

namespace SmoothNear


end SmoothNear

end QOU.Archimedean.BlochRigidity
