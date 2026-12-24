import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.EZbarApply
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 12 of 23: `congr`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 congr
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear
variable {z : ℂ} {f g : ℂ → ℂ}

theorem congr (hf : SmoothNear z f) (h : f =ᶠ[𝓝 z] g) : SmoothNear z g := by
  obtain ⟨U, hU, hz, hfU⟩ := hf
  obtain ⟨t, ht, htop, hzt⟩ := eventually_nhds_iff.1 h
  exact ⟨U ∩ t, hU.inter htop, ⟨hz, hzt⟩,
    (hfU.mono Set.inter_subset_left).congr fun y hy => (ht y hy.2).symm⟩

end SmoothNear

end QOU.Archimedean.BlochRigidity
