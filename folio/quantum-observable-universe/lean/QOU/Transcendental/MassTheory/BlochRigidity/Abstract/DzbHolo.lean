import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.DzbComp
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
# `Abstract`, step 4 of 23: `dzb_holo`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzb_holo
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
attribute [instance] acg mod
variable (S : DolbeaultStructure)

theorem dzb_holo {z : ℂ} {h : ℂ → ℂ} (hh : AnalyticAt ℂ h z) : S.dzb h z = 0 := by
  simp [dzb, S.d_holo hh, S.toFrame.c₂_e]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
