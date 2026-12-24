import QOU.Transcendental.MassTheory.BlochRigidity.Smooth.InClassSmoothOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.MassTheory.BlochRigidity.ReebPlane
import QOU.Transcendental.MathlibExt.Dolbeault
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `Smooth`, step 22 of 23: `blochSuslinRigidity_of_smooth`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Smooth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blochSuslinRigidity_of_smooth
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Tetraplectic

/-- **Bloch–Suslin rigidity, from the abstract theorem.** Continuous solutions are smooth
(Proposition R), so `eq_mul_of_fiveTermS` for `smoothDolbeault` applies. -/
theorem blochSuslinRigidity_of_smooth {D : ℂ → ℝ} (hDc : ContinuousOn D {0, 1}ᶜ)
    (hDs : BlochSymmetric D) (hD5 : SuslinFiveTerm D) {z₀ : ℂ} (hz₀0 : z₀ ≠ 0) (hz₀1 : z₀ ≠ 1)
    (hDz : D z₀ ≠ 0) : BlochSuslinRigidity D :=
  ⟨fun _ hφc hφs hφ5 => DolbeaultStructure.eq_mul_of_fiveTermS
    (inClass_smooth_of_fiveTerm hDc hDs hD5) hDs hD5 hz₀0 hz₀1 hDz
    (inClass_smooth_of_fiveTerm hφc hφs hφ5) hφs hφ5⟩


end QOU.Archimedean.BlochRigidity
