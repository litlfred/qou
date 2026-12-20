import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.Dz
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 21 of 23: `inClass_smooth_of_fiveTerm`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inClass_smooth_of_fiveTerm
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic

/-- A continuous solution is in the smooth class (Proposition R). -/
theorem inClass_smooth_of_fiveTerm {φ : ℂ → ℝ} (hφ : ContinuousOn φ {0, 1}ᶜ)
    (hs : BlochSymmetric φ) (h5 : SuslinFiveTerm φ) :
    DolbeaultStructure.InClass smoothDolbeault φ := by
  have hd := contDiffOn_of_fiveTerm hφ hs.inv h5
  intro z h0 h1
  exact ⟨{0, 1}ᶜ, isOpen_U, mem_compl_zero_one.2 ⟨h0, h1⟩, ofRealCLM.contDiff.comp_contDiffOn hd⟩


end QOU.Archimedean.BlochRigidity
