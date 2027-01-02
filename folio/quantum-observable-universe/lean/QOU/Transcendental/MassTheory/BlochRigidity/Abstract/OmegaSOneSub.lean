import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSInv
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

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `Abstract`, step 13 of 23: `omegaS_one_sub`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_one_sub
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- Reflection: `ω(1 - z) = ω(z)`. -/
theorem omegaS_one_sub (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    S.omegaS φ (1 - z) = S.omegaS φ z := by
  have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have h1 : 1 - z ≠ 1 := by intro h; apply hz0; linear_combination -h
  have hev : (fun w : ℂ => φ (1 - w)) =ᶠ[𝓝 z] fun w => (-1 : ℝ) * φ w := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨hz0, hz1⟩)] with w hw
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hw
    rw [hone w h0 h1]; ring
  have ha : AnalyticAt ℂ (fun w : ℂ => 1 - w) z := by fun_prop
  have hd : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    simpa [Pi.sub_def] using (hasDerivAt_const z (1 : ℂ)).sub (hasDerivAt_id z)
  have := omegaS_comp_of_eventuallyEq (g := fun w => 1 - w) ha (hΦ _ h0 h1) (hΦ _ hz0 hz1) hev
  rw [hd.deriv] at this
  push_cast at this
  linear_combination -this

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
