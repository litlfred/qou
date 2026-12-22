import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.ReebRotOfComplex
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 3 of 23: `contDiffAt`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiffAt
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic
namespace SmoothNear

theorem contDiffAt {z : ℂ} {f : ℂ → ℂ} (h : SmoothNear z f) : ContDiffAt ℝ (⊤ : ℕ∞) f z := by
  obtain ⟨U, hU, hz, hf⟩ := h
  exact hf.contDiffAt (hU.mem_nhds hz)

end SmoothNear

end QOU.Archimedean.BlochRigidity
