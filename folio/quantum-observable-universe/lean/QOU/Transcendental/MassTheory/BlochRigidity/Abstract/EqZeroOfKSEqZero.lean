import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.GammaSSubMul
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
# `Abstract`, step 22 of 23: `eq_zero_of_kS_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_zero_of_kS_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- A solution in the class with vanishing constant `k` vanishes. -/
theorem eq_zero_of_kS_eq_zero (hφ : InClass S φ) (hs : BlochSymmetric φ) (h5 : SuslinFiveTerm φ)
    (hk : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → (S.gammaS φ z).re * normSq z * normSq (1 - z) = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z = 0 := by
  refine eq_zero_of_gammaS_eq_zero hφ h5 hs.inv
    (fun z h0 h1 => one_sub_odd hs.inv hs.conj h5 h0 h1) ?_
  intro z h0 h1
  have hN : normSq z * normSq (1 - z) ≠ 0 :=
    mul_ne_zero (normSq_eq_zero.not.2 h0) (normSq_eq_zero.not.2 (sub_ne_zero.2 (Ne.symm h1)))
  have hre : (S.gammaS φ z).re = 0 := by
    have := hk z h0 h1
    rw [mul_assoc] at this
    exact (mul_eq_zero.1 this).resolve_right hN
  rw [← gammaS_ofReal_re hφ h0 h1, hre, ofReal_zero]

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
