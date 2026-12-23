import BraidKnotOctonion.BMWVectorTransfer
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjFirst

/-!
# The KZ monodromy of the first strands as a homomorphic image

If the number `L + 1` of strands is a multiple of `k + 1`, a homomorphism carries the KZ monodromy
of `k + 1` strands to that of the first `k + 1` of the `L + 1` strands, for small `κ`. This is
`exists_conj_first` with the conjugation put into the homomorphism.

Archimedean step: T3 `exists_algHom_first`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open KZHolonomy KZHolonomy.General KZHolonomy.Cabling QOU.MathlibExt.Braid
open QOU.KZ.FuchsianFormal QOU.HeckeTemperleyLieb.CableBraid

variable {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **The monodromy of the first strands, as an image.** -/
theorem exists_algHom_first {k L m : ℕ} (hL : L = len m k) (hk : k ≤ L)
    {P : Equiv.Perm (Fin (k + 1)) →* A} {Ω : Fin (k + 1) → Fin (k + 1) → A}
    {R : Equiv.Perm (Fin (L + 1)) →* B} {Θ : Fin (L + 1) → Fin (L + 1) → B}
    (hΩ : FourT Ω) (hP : Equivariant P Ω) (hΘ : FourT Θ) (hR : Equivariant R Θ) (f : A →A[ℂ] B)
    (hfΩ : ∀ a b, f (Ω a b) = Θ (a.castLE (by omega)) (b.castLE (by omega)))
    (hfP : ∀ j : Fin k, f (P (adjSwap j)) = R (adjSwap (j.castLE hk)))
    (κ : ℂ) (hD : NonResonant (κ • clusterSum (fun x : Fin (L + 1) => (x : ℕ) / (k + 1)) Θ)) :
    ∃ G : A →ₐ[ℂ] B, ∀ j : Fin k, G (kzBraidRepOf hΩ κ hP (σ j) : A) =
      (kzBraidRepOf hΘ κ hR (σ (j.castLE hk)) : B) := by
  obtain ⟨C, hC⟩ := exists_conj_first hL hk hΩ hP hΘ hR f hfΩ hfP κ hD
  obtain ⟨c, hc⟩ := BMWTensor.exists_conj_algHom (L := ℂ) C
  exact ⟨c.comp (f : A →ₐ[ℂ] B), fun j => (hc _).trans (hC j).symm⟩

end QOU.KohnoBCD
