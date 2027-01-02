import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSHolo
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
# `Abstract`, step 15 of 23: `continuousAt_omegaS`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuousAt_omegaS
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

theorem continuousAt_omegaS (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) : ContinuousAt (S.omegaS φ) z :=
  S.cont (S.mem_dz (hΦ z h0 h1))

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
