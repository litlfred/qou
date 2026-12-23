import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import MathlibExt.KZHolonomy.Clustering

/-!
# The flat section read at any base point

`psiAt z π = P(π) Φ(z ∘ π)`, with `Φ` the flat section of the KZ connection on the region of `BraidGeometry`,
so `psiAt z π · (psiAt z 1)⁻¹` is the monodromy of the positive lift of `π`, read at the base point `z`. In the
ordered chamber its values are units.

Archimedean step: T3 `isUnit_psiAt`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N : ℕ}

/-- The ordered chamber: the real parts increase with the index. -/
def Chamber (z : Fin N → ℂ) : Prop := StrictMono fun x => (z x).re

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- `P(π) Φ(z ∘ π)`. -/
noncomputable def psiAt (P : Equiv.Perm (Fin N) →* A) (Ω : Fin N → Fin N → A) (κ : ℂ)
    (z : Fin N → ℂ) (π : Equiv.Perm (Fin N)) : A :=
  P π * radialTransport (kzFormOf Ω κ) (kzCenter N) (z ∘ π)

variable {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A}

theorem isUnit_psiAt (hΩ : General.FourT Ω) (κ : ℂ) {z : Fin N → ℂ} (hz : Chamber z)
    (π : Equiv.Perm (Fin N)) : IsUnit (psiAt P Ω κ z π) := by
  have hflat := (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)
  refine IsUnit.mul ?_ (isUnit_radialTransport (starConvex_kzRegion N) hflat
    (slitRegion_of_strictMono hz (fun x => (z (π x)).im) π))
  exact ⟨⟨P π, P π⁻¹, by rw [← map_mul, mul_inv_cancel, map_one],
    by rw [← map_mul, inv_mul_cancel, map_one]⟩, rfl⟩

end KZHolonomy.Cabling
