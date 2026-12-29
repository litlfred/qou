import QOU.Transcendental.MassTheory.BlochRigidity.Abstract
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Core.BlochRigidityAlgebra
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `Abstract`, step 2 of 23: `dz_comp`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz_comp
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
attribute [instance] acg mod
variable (S : DolbeaultStructure)

theorem dz_comp {z : ℂ} {f g : ℂ → ℂ} (hg : AnalyticAt ℂ g z) (hf : S.mem (g z) f) :
    S.dz (fun w => f (g w)) z = deriv g z * S.dz f (g z) := by
  simp [dz, S.d_comp hg hf, S.toFrame.c₁_frame]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
