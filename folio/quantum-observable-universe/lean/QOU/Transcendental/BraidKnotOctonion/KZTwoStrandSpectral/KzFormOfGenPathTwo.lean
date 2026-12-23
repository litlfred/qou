import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.DlogTwo
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# Two-strand KZ monodromy for a spectral residue, step 1 of 4: the coefficient

For any residue family on two points with `Ω₁₀ = Ω₀₁`, the KZ coefficient along the half-turn
`γ₀` is the constant `2πiκ Ω₀₁`. This generalises `KZTwoStrandHecke.kzForm_genPath_two`, which is
the case `Ω₀₁ = ρ(s₀) − c`. One archimedean step per module (per-theorem strangler).

Archimedean step: T2 kzFormOf_genPath_two
-/

set_option autoImplicit false

namespace KZHolonomy.TwoStrandSpectral

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The two-strand KZ coefficient is constant** along the half-turn, for any residues with
`Ω₁₀ = Ω₀₁`: `ω(γ₀(t))(γ₀'(t)) = 2πiκ Ω₀₁`. -/
theorem kzFormOf_genPath_two (Ω : Fin 2 → Fin 2 → A) (hΩ : Ω 1 0 = Ω 0 1) (κ : ℂ) (t : ℝ) :
    kzFormOf Ω κ (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) =
      (2 * κ * (Real.pi * I)) • Ω 0 1 := by
  rw [kzFormOf_apply]
  have hd01 : dlogPair (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) 0 1 = Real.pi * I := by
    simp only [dlogPair, genPath, genPath']
    simpa using QOU.Mass.KZTwoStrandHecke.dlog_two t
  have hd10 : dlogPair (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t) 1 0 = Real.pi * I := by
    rw [dlogPair_comm, hd01]
  simp only [General.kzOpOf, Fin.sum_univ_two, dlogPair_self, zero_smul, zero_add, add_zero, hd01,
    hd10, hΩ]
  module

end KZHolonomy.TwoStrandSpectral
