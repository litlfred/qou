import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.Nhds
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 14 of 23: `add`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 add
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear
variable {z : ℂ} {f g : ℂ → ℂ}

theorem add (hf : SmoothNear z f) (hg : SmoothNear z g) : SmoothNear z (fun w => f w + g w) := by
  obtain ⟨U, hU, hz, hfU⟩ := hf
  obtain ⟨V, hV, hzV, hgV⟩ := hg
  exact ⟨U ∩ V, hU.inter hV, ⟨hz, hzV⟩,
    (hfU.mono Set.inter_subset_left).add (hgV.mono Set.inter_subset_right)⟩

end SmoothNear

end QOU.Archimedean.BlochRigidity
