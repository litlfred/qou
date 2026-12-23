import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepMap
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.MonodromySigma

/-!
# A homomorphism of finite-dimensional algebras and the monodromy

`monodromyRep_map`: let the residues and the lifts of `D` be the images under `f` of the residues `Ω` and of the operators `P(s_j)`. Then the monodromy of `D` is the image of
the monodromy with the residues `Ω`.

*Proof.* A linear map from a finite-dimensional space is continuous, so it maps the solution of one equation to the solution of the other. ∎

Archimedean step: T3 `monodromyRep_map`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness

theorem monodromyRep_map {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]
    [FiniteDimensional ℂ B] (f : B →ₐ[ℂ] A) {Ω : Fin (m + 1) → Fin (m + 1) → B} {P : Equiv.Perm (Fin (m + 1)) →* B} (hΩ : General.FourT Ω)
    (hE : General.Equivariant P Ω) (D : BraidedResidues m A) (h : ∀ a b, D.Ω a b = f (Ω a b)) (hS : ∀ j, (D.S j : A) = f (P (adjSwap j))) (κ : ℂ) (j : Fin m) :
    (D.monodromyRep κ (σ j) : A) = f (kzBraidRepOf hΩ κ hE (σ j)) := by
  have h1 := kzBraidRepOf_map f (LinearMap.continuous_of_finiteDimensional f.toLinearMap) h (P' := (f : B →* A).comp P) (fun _ => rfl) hΩ D.fourT hE
    ⟨fun π a b => by
      rw [h, h]
      exact (map_mul f _ _).symm.trans ((congrArg f (hE.comm π a b)).trans (map_mul f _ _))⟩ κ (σ j)
  rw [BraidedResidues.monodromyRep_σ, ← h1, kzBraidRepOf_σ, hS]
  rfl

end KZHolonomy
