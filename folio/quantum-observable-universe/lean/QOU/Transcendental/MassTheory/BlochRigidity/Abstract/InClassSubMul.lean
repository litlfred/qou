import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.EqZeroOfGammaSEqZero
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
# `Abstract`, step 19 of 23: `InClass.sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 InClass.sub_mul
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

theorem InClass.sub_mul {φ D : ℂ → ℝ} (hφ : InClass S φ) (hD : InClass S D) (c : ℝ) :
    InClass S (fun v => φ v - c * D v) := by
  intro z h0 h1
  have : S.mem z _ := S.toGerm.mem_sub (hφ z h0 h1) (S.toGerm.mem_const_mul (c : ℂ) (hD z h0 h1))
  convert this using 2 with w
  push_cast; ring

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
