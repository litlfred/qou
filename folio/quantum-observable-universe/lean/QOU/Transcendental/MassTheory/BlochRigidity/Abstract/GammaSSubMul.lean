import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSSubMul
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
# `Abstract`, step 21 of 23: `gammaS_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gammaS_sub_mul
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- `γ` is linear in the function. -/
theorem gammaS_sub_mul {D : ℂ → ℝ} (c : ℝ) (hφ : InClass S φ) (hD : InClass S D) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) :
    S.gammaS (fun v => φ v - c * D v) z = S.gammaS φ z - c * S.gammaS D z := by
  have hev : S.omegaS (fun v => φ v - c * D v) =ᶠ[𝓝 z]
      fun v => S.omegaS φ v - (c : ℂ) * S.omegaS D v := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨h0, h1⟩)] with v hv
    obtain ⟨v0, v1⟩ := mem_compl_zero_one.1 hv
    exact omegaS_sub_mul c (hφ v v0 v1) (hD v v0 v1)
  have mφ : S.mem z (S.omegaS φ) := S.mem_dz (hφ z h0 h1)
  have mD : S.mem z (S.omegaS D) := S.mem_dz (hD z h0 h1)
  simp only [gammaS, dzb]
  rw [S.d_congr hev, congrArg S.c₂ (S.toGerm.d_sub mφ (S.toGerm.mem_const_mul (c : ℂ) mD)),
    map_sub, congrArg S.c₂ (S.toGerm.d_const_mul (c : ℂ) mD), map_smul, smul_eq_mul]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
