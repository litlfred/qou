import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.FirstIdentityS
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
# `Abstract`, step 7 of 23: `gammaS_conj`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gammaS_conj
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **`γ` is real.** -/
theorem gammaS_conj (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ))) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) : (starRingEnd ℂ) (S.gammaS φ z) = S.gammaS φ z := by
  have hm := hΦ z h0 h1
  have hω := S.mem_dz hm
  have hc := congrArg S.c₁ (S.d_conj hω)
  simp only [S.toFrame.c₁_frame] at hc
  have hev : (fun w => (starRingEnd ℂ) (S.c₁ (S.d (fun w => (φ w : ℂ)) w)))
      =ᶠ[𝓝 z] fun w => S.c₂ (S.d (fun w => (φ w : ℂ)) w) := by
    filter_upwards [S.mem_nhds hm] with w hw
    exact (S.dzb_of_real hw (fun v => Complex.conj_ofReal _)).symm
  rw [S.d_congr hev, ← S.d_comm hm] at hc
  simp only [gammaS, dzb]
  exact hc.symm

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
