import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirModule
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMap

/-!
# The transport of a KZ equation in an algebra that acts on a finite-dimensional space

`halfTurnEnd_map`: an algebra map `f : B → End V` from a finite-dimensional normed algebra carries the half-turn transport for the residues
`Ω` to that for the residues `f(Ω)`.

Archimedean step: T3 `halfTurnEnd_map`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem continuous_algHom {A B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [FiniteDimensional ℂ B] [Ring A] [Algebra ℂ A]
    [Module.Finite ℂ A] (f : B →ₐ[ℂ] A) : Continuous f := f.toLinearMap.continuous_of_finiteDimensional

theorem halfTurnEnd_map {m : ℕ} {B V : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] [FiniteDimensional ℂ B]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] (f : B →ₐ[ℂ] Module.End ℂ V) {Ω : Fin (m + 1) → Fin (m + 1) → B}
    {Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (h : ∀ a b, Ω' a b = f (Ω a b)) (hΩ : General.FourT Ω)
    (hΩ' : General.FourT Ω') (κ : ℂ) (j : Fin m) : halfTurnEnd hΩ' κ j = f (genFundOf hΩ κ j 1) :=
  genFundOf_map f (continuous_algHom f) (fun a b _ => h a b) hΩ hΩ' κ j

end KZHolonomy
