import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.Comp
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 19 of 23: `conj`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 conj
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear
variable {z : ℂ} {f g : ℂ → ℂ}

theorem conj (hf : SmoothNear z f) : SmoothNear z (fun w => (starRingEnd ℂ) (f w)) := by
  obtain ⟨U, hU, hz, hfU⟩ := hf
  exact ⟨U, hU, hz, conjCLE.contDiff.comp_contDiffOn hfU⟩

end SmoothNear

end QOU.Archimedean.BlochRigidity
