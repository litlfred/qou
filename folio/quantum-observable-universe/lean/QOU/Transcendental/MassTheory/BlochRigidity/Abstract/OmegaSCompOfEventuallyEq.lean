import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.GammaSNormSqEqMulIm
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
# `Abstract`, step 11 of 23: `omegaS_comp_of_eventuallyEq`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_comp_of_eventuallyEq
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- Differentiating `φ ∘ g = c • φ` near `z`, `g` holomorphic, gives `ω(g z)·g' = c·ω(z)`. -/
theorem omegaS_comp_of_eventuallyEq {g : ℂ → ℂ} {z : ℂ} {c : ℝ} (hg : AnalyticAt ℂ g z)
    (hmg : S.mem (g z) (fun w => (φ w : ℂ))) (hmz : S.mem z (fun w => (φ w : ℂ)))
    (hev : (fun w => φ (g w)) =ᶠ[𝓝 z] fun w => c * φ w) :
    S.omegaS φ (g z) * deriv g z = c * S.omegaS φ z := by
  have h1 := S.dz_comp hg hmg
  have hev' : (fun w => ((φ (g w) : ℝ) : ℂ)) =ᶠ[𝓝 z] fun w => (c : ℂ) * (φ w : ℂ) := by
    filter_upwards [hev] with w hw
    rw [hw]; push_cast; ring
  have h2 : S.dz (fun w => ((φ (g w) : ℝ) : ℂ)) z = c * S.omegaS φ z := by
    simp only [dz]
    rw [S.d_congr hev', congrArg S.c₁ (S.toGerm.d_const_mul (c : ℂ) hmz), map_smul, smul_eq_mul]
    rfl
  rw [← h2, h1]
  simp only [omegaS]
  ring

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
