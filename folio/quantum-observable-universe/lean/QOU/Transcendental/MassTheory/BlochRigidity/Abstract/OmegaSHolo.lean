import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSOneSub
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
# `Abstract`, step 14 of 23: `omegaS_holo`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_holo
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D2, abstract.** If `γ` vanishes on `{0,1}ᶜ`, then `ω` is holomorphic there. This is the
`cauchyRiemann` axiom applied to `ω = ∂φ`. -/
theorem omegaS_holo (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → S.gammaS φ z = 0) :
    DifferentiableOn ℂ (S.omegaS φ) {0, 1}ᶜ := by
  intro z hz
  obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hz
  exact (S.cauchyRiemann (S.mem_dz (hΦ z h0 h1)) (hγ z h0 h1)).differentiableWithinAt

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
