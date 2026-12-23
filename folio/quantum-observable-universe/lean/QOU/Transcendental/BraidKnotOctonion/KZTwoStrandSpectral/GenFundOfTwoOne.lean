import QOU.Transcendental.BraidKnotOctonion.KZTwoStrandSpectral.SpecSolIsFundSol

/-!
# Two-strand KZ monodromy for a spectral residue, step 3 of 4: the transport

The KZ transport along the half-turn, for any 4T residues on two points whose residue
`Ω₀₁ = Σ_j λ_j e_j` is spectral, is `Σ_j e^{2πiκλ_j} e_j` at time `1`.

Archimedean step: T2 genFundOf_two_one
-/

set_option autoImplicit false

namespace KZHolonomy.TwoStrandSpectral

open Set Complex _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The two-strand KZ transport in closed form** (at time `1`). -/
theorem genFundOf_two_one {Ω : Fin 2 → Fin 2 → A} (hΩ : General.FourT Ω) (κ : ℂ)
    (lam : ι → ℂ) {e : ι → A} (he1 : ∑ j, e j = 1)
    (hee : ∀ i j, e i * e j = if i = j then e j else 0) (hspec : Ω 0 1 = ∑ j, lam j • e j) :
    genFundOf hΩ κ (0 : Fin 1) 1 = specSol lam e (2 * κ * (Real.pi * I)) 1 := by
  have hs := genFundOf_spec hΩ κ (0 : Fin 1)
  unfold IsTransport at hs
  have hfun : (fun t => kzFormOf Ω κ (genPath (0 : Fin 1) t) (genPath' (0 : Fin 1) t)) =
      fun _ => (2 * κ * (Real.pi * I)) • ∑ j, lam j • e j := by
    funext t; rw [kzFormOf_genPath_two Ω (hΩ.symm 1 0) κ t, hspec]
  rw [hfun] at hs
  exact hs.eqOn continuousOn_const (specSol_isFundSol lam _ he1 hee) ⟨zero_le_one, le_rfl⟩

end KZHolonomy.TwoStrandSpectral
