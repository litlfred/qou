import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSCompOfEventuallyEq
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
# `Abstract`, step 12 of 23: `omegaS_inv`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_inv
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- Inversion: `ω(z⁻¹) = z² ω(z)`. -/
theorem omegaS_inv (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    S.omegaS φ z⁻¹ = z ^ 2 * S.omegaS φ z := by
  have hi0 : z⁻¹ ≠ 0 := inv_ne_zero hz0
  have hi1 : z⁻¹ ≠ 1 := by rwa [ne_eq, inv_eq_one]
  have hev : (fun w : ℂ => φ w⁻¹) =ᶠ[𝓝 z] fun w => (-1 : ℝ) * φ w := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨hz0, hz1⟩)] with w hw
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hw
    rw [hinv w h0 h1]; ring
  have ha : AnalyticAt ℂ (fun w : ℂ => w⁻¹) z := by fun_prop (disch := assumption)
  have := omegaS_comp_of_eventuallyEq (g := fun w => w⁻¹) ha (hΦ _ hi0 hi1) (hΦ _ hz0 hz1) hev
  rw [(hasDerivAt_inv hz0).deriv] at this
  have hz2 : z ^ 2 ≠ 0 := pow_ne_zero 2 hz0
  push_cast at this
  calc S.omegaS φ z⁻¹ = (S.omegaS φ z⁻¹ * -(z ^ 2)⁻¹) * (-z ^ 2) := by field_simp
    _ = z ^ 2 * S.omegaS φ z := by rw [this]; ring

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
