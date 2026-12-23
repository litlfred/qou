import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.Algebra.Algebra.Subalgebra.Basic

/-!
# KZ residues read in a subalgebra

If a subalgebra `S` contains every residue `Ω_ab` and every `P(π)`, the residues and the
representation corestrict to `S`, and the 4T relations and equivariance hold there because the
inclusion is injective. Over any commutative ring; no analysis.
-/

set_option autoImplicit false

namespace KZHolonomy.General

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {ι : Type*}
  {P : Equiv.Perm ι →* A} {Ω : ι → ι → A} (S : Subalgebra k A)

/-- The residues, read in `S`. -/
def resS (hΩS : ∀ a b, Ω a b ∈ S) : ι → ι → S := fun a b => ⟨Ω a b, hΩS a b⟩

/-- The representation, read in `S`. -/
def repS (hPS : ∀ π, P π ∈ S) : Equiv.Perm ι →* S := P.codRestrict S.toSubmonoid hPS

variable {S}

theorem fourT_resS {n : ℕ} {Ω : Fin n → Fin n → A} {hΩS : ∀ a b, Ω a b ∈ S} (hΩ : FourT Ω) :
    FourT (resS S hΩS) where
  symm a b := Subtype.ext (hΩ.symm a b)
  disj a b c d h1 h2 h3 h4 := Subtype.ext (hΩ.disj a b c d h1 h2 h3 h4).eq
  tri a b d h1 h2 h3 := Subtype.ext (hΩ.tri a b d h1 h2 h3).eq

theorem equivariant_repS {hΩS : ∀ a b, Ω a b ∈ S} {hPS : ∀ π, P π ∈ S}
    (hP : Equivariant P Ω) : Equivariant (repS S hPS) (resS S hΩS) where
  comm π a b := Subtype.ext (hP.comm π a b)

end KZHolonomy.General
