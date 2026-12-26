import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMem

/-!
# The transports lie in every subalgebra that contains the residues

`genFundOf_mem_fin`: let `S` be a subalgebra of `A × B`, for finite-dimensional algebras `A` and `B`, that contains the pairs of residues. It is closed, so it contains the
pairs of half-turn transports.

Archimedean step: T3 `genFundOf_mem_fin`
-/

set_option autoImplicit false

namespace KZHolonomy

variable {m : ℕ}

theorem genFundOf_mem_fin {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [FiniteDimensional ℂ A] [NormedRing B] [NormedAlgebra ℂ B]
    [CompleteSpace B] [FiniteDimensional ℂ B] (S : Subalgebra ℂ (A × B)) {Ω : Fin (m + 1) → Fin (m + 1) → A} {Ω' : Fin (m + 1) → Fin (m + 1) → B}
    (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω') (h : ∀ a b, a ≠ b → (Ω a b, Ω' a b) ∈ S) (κ : ℂ) (j : Fin m) :
    (genFundOf hΩ κ j 1, genFundOf hΩ' κ j 1) ∈ S :=
  genFundOf_mem (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S)) hΩ hΩ' h κ j

end KZHolonomy
