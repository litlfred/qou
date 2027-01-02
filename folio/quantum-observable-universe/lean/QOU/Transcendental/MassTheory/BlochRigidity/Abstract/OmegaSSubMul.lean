import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.InClassSubMul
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
# `Abstract`, step 20 of 23: `omegaS_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_sub_mul
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- `ω` is linear in the function. -/
theorem omegaS_sub_mul {D : ℂ → ℝ} {w : ℂ} (c : ℝ) (hφ : S.mem w (fun v => (φ v : ℂ)))
    (hD : S.mem w (fun v => (D v : ℂ))) :
    S.omegaS (fun v => φ v - c * D v) w = S.omegaS φ w - c * S.omegaS D w := by
  have e : (fun v => (((φ v - c * D v : ℝ)) : ℂ)) = fun v => (φ v : ℂ) - (c : ℂ) * (D v : ℂ) := by
    funext v; push_cast; ring
  simp only [omegaS, dz]
  rw [e, congrArg S.c₁ (S.toGerm.d_sub hφ (S.toGerm.mem_const_mul (c : ℂ) hD)), map_sub,
    congrArg S.c₁ (S.toGerm.d_const_mul (c : ℂ) hD), map_smul, smul_eq_mul]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
