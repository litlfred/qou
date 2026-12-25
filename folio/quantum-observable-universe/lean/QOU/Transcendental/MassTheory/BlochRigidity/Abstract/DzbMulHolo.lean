import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.DzbHolo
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
# `Abstract`, step 5 of 23: `dzb_mul_holo`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzb_mul_holo
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
attribute [instance] acg mod
variable (S : DolbeaultStructure)

theorem dzb_mul_holo {z : ℂ} {f h : ℂ → ℂ} (hf : S.mem z f) (hh : AnalyticAt ℂ h z) :
    S.dzb (fun w => f w * h w) z = h z * S.dzb f z := by
  simp only [dzb, S.d_mul hf (S.mem_holo hh), map_add, map_smul, smul_eq_mul]
  rw [show S.c₂ (S.d h z) = S.dzb h z from rfl, S.dzb_holo hh]
  ring

end DolbeaultStructure

namespace DolbeaultStructure


variable (S : DolbeaultStructure)


/-- The `∂`-form of a real function, `ω = ∂φ`. -/
def omegaS (φ : ℂ → ℝ) (z : ℂ) : ℂ := S.dz (fun w => (φ w : ℂ)) z

/-- Its antiholomorphic derivative `γ = ∂̄∂φ`. -/
def gammaS (φ : ℂ → ℝ) (z : ℂ) : ℂ := S.dzb (S.omegaS φ) z

variable {S} {φ : ℂ → ℝ}


end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
