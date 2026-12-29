import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.DzComp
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
# `Abstract`, step 3 of 23: `dzb_comp`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzb_comp
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
attribute [instance] acg mod
variable (S : DolbeaultStructure)

theorem dzb_comp {z : ℂ} {f g : ℂ → ℂ} (hg : AnalyticAt ℂ g z) (hf : S.mem (g z) f) :
    S.dzb (fun w => f (g w)) z = (starRingEnd ℂ) (deriv g z) * S.dzb f (g z) := by
  simp [dzb, S.d_comp hg hf, S.toFrame.c₂_frame]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
