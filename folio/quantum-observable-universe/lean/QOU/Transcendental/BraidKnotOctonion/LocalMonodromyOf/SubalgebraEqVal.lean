import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMap
import BraidKnotOctonion.KZResiduesSubalgebra

/-!
# The KZ monodromy read in a closed subalgebra

Let `S` be a closed subalgebra of the complete normed algebra `A` that contains every residue
`Ω_ab` and every `P(π)`. `S` is complete, so the KZ system with the same residues read in `S`
has its own monodromy `θ^S`, and the inclusion carries it to `θ` on every braid
(`Cabling.map_kzBraidRepOf_σ` on the generators, then the presentation of the braid group).

Archimedean step: T2 kzBraidRepOf_eq_val
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open _root_.KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {m : ℕ}
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}
  {S : Subalgebra ℂ A}

/-- The inclusion, as a continuous algebra map. -/
def valCA : S →A[ℂ] A := { S.val with cont := continuous_subtype_val }

/-- `θ = val ∘ θ^S` on every braid. -/
theorem kzBraidRepOf_eq_val (hS : IsClosed (S : Set A)) (hΩS : ∀ a b, Ω a b ∈ S)
    (hPS : ∀ π, P π ∈ S) (hΩ : FourT Ω) (hP : Equivariant P Ω) (κ : ℂ) (b : BraidGroup m) :
    letI : CompleteSpace S := hS.completeSpace_coe
    ((kzBraidRepOf hΩ κ hP b : Aˣ) : A) =
      (((kzBraidRepOf (fourT_resS (hΩS := hΩS) hΩ) κ (equivariant_repS (hPS := hPS) hP) b :
        Sˣ) : S) : A) := by
  letI : CompleteSpace S := hS.completeSpace_coe
  have h := PresentedGroup.ext (φ := kzBraidRepOf hΩ κ hP)
    (ψ := (Units.map (S.val : S →* A)).comp
      (kzBraidRepOf (fourT_resS (hΩS := hΩS) hΩ) κ (equivariant_repS (hPS := hPS) hP)))
    fun j => Units.ext ((Cabling.map_kzBraidRepOf_σ (valCA (S := S)) (fourT_resS hΩ)
      (equivariant_repS hP) hΩ hP (fun _ _ => rfl) (fun _ => rfl) κ j).symm)
  exact congrArg Units.val (DFunLike.congr_fun h b)

end KZHolonomy.LocalMonodromyOf
