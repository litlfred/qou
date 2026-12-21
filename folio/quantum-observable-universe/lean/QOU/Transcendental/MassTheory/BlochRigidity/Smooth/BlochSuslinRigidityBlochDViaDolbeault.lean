import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.BlochSuslinRigidityOfSmooth
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 23 of 23: `blochSuslinRigidity_blochD_via_dolbeault`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blochSuslinRigidity_blochD_via_dolbeault
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic

/-- The Bloch–Wigner function, through the abstract theorem: the same conclusion as the
instance `blochSuslinRigidity_blochD`, now as one instance of the Dolbeault-conditional
statement. -/
theorem blochSuslinRigidity_blochD_via_dolbeault :
    BlochSuslinRigidity FiveTermProof.blochD :=
  blochSuslinRigidity_of_smooth FiveTermProof.continuousOn_blochD
    FiveTermProof.blochSymmetric_blochD blochWignerFiveTerm_blochD.five_term I_ne_zero
    (by intro h; have := congrArg Complex.im h; simp at this)
    FiveTermProof.blochD_I_pos.ne'


end QOU.Archimedean.BlochRigidity
