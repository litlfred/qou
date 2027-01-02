import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.EqZeroOfKSEqZero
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
# `Abstract`, step 23 of 23: `eq_mul_of_fiveTermS`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_mul_of_fiveTermS
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **Bloch–Suslin rigidity, conditional on a Dolbeault structure.** In the function class of
any `DolbeaultStructure`, every Bloch-symmetric solution of the five-term relation on
`ℂ ∖ {0,1}` is a real multiple of a fixed such solution `D` that is nonzero somewhere. -/
theorem eq_mul_of_fiveTermS {D : ℂ → ℝ} (hDc : InClass S D) (hDs : BlochSymmetric D)
    (hD5 : SuslinFiveTerm D) {z₀ : ℂ} (hz₀0 : z₀ ≠ 0) (hz₀1 : z₀ ≠ 1) (hDz : D z₀ ≠ 0)
    (hφc : InClass S φ) (hφs : BlochSymmetric φ) (hφ5 : SuslinFiveTerm φ) :
    ∃ c : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z = c * D z := by
  obtain ⟨kD, hkD⟩ := gammaS_normSq_eq_mul_im hDc hD5
  obtain ⟨kφ, hkφ⟩ := gammaS_normSq_eq_mul_im hφc hφ5
  have hkD0 : kD ≠ 0 := by
    intro h
    exact hDz (eq_zero_of_kS_eq_zero hDc hDs hD5
      (fun z h0 h1 => by rw [hkD z h0 h1, h, zero_mul]) z₀ hz₀0 hz₀1)
  set c : ℝ := kφ / kD with hc
  set ψ : ℂ → ℝ := fun v => φ v - c * D v with hψ
  have hψc : InClass S ψ := hφc.sub_mul hDc c
  have hψs : BlochSymmetric ψ :=
    ⟨fun z h0 h1 => by simp only [hψ, hφs.inv z h0 h1, hDs.inv z h0 h1]; ring,
     fun z => by simp only [hψ, hφs.conj z, hDs.conj z]; ring⟩
  have hψ5 : SuslinFiveTerm ψ := by
    intro x y hx0 hx1 hy0 hy1 hxy
    have e1 := hφ5 x y hx0 hx1 hy0 hy1 hxy
    have e2 := hD5 x y hx0 hx1 hy0 hy1 hxy
    simp only [hψ]
    linear_combination e1 - c * e2
  obtain ⟨kψ, hkψ⟩ := gammaS_normSq_eq_mul_im hψc hψ5
  have hI0 : (I : ℂ) ≠ 0 := I_ne_zero
  have hI1 : (I : ℂ) ≠ 1 := by intro h; have := congrArg Complex.im h; simp at this
  have hlin := gammaS_sub_mul c hφc hDc hI0 hI1
  have hkψ0 : kψ = 0 := by
    have a := hkψ I hI0 hI1
    have b := hkφ I hI0 hI1
    have d := hkD I hI0 hI1
    rw [show (fun v => φ v - c * D v) = ψ from rfl] at hlin
    rw [hlin] at a
    simp only [sub_re, re_ofReal_mul, I_im, mul_one] at a b d
    have hc' : c * kD = kφ := by rw [hc]; field_simp
    linear_combination -a + b - c * d - hc'
  refine ⟨c, fun z h0 h1 => ?_⟩
  have := eq_zero_of_kS_eq_zero hψc hψs hψ5
    (fun z h0 h1 => by rw [hkψ z h0 h1, hkψ0, zero_mul]) z h0 h1
  simp only [hψ] at this
  linarith

end DolbeaultStructure



end QOU.Archimedean.BlochRigidity
