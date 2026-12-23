import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMap

/-!
# The KZ monodromy lies in every closed algebra that contains the residues

`kzBraidRepOf_mem`: if a closed subalgebra contains the residues and the permutations, it contains the monodromy.

*Proof.* `kzBraidRepOf_map` for the inclusion of the subalgebra. ∎

Archimedean step: T3 `kzBraidRepOf_mem`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

/-- **The KZ monodromy lies in every closed subalgebra that contains the residues and the permutations.** -/
theorem kzBraidRepOf_mem (S : Subalgebra ℂ A) (hS : IsClosed (S : Set A)) {Ω : Fin (m + 1) → Fin (m + 1) → A}
    {P : Equiv.Perm (Fin (m + 1)) →* A} (h : ∀ a b, Ω a b ∈ S) (hP : ∀ π, P π ∈ S) (hΩ : General.FourT Ω)
    (hE : General.Equivariant P Ω) (κ : ℂ) (β : BraidGroup m) : (kzBraidRepOf hΩ κ hE β : A) ∈ S := by
  haveI : CompleteSpace S := hS.completeSpace_coe
  let Ω₀ : Fin (m + 1) → Fin (m + 1) → S := fun a b => ⟨Ω a b, h a b⟩
  let P₀ : Equiv.Perm (Fin (m + 1)) →* S := P.codRestrict S hP
  have hΩ₀ : General.FourT Ω₀ := ⟨fun a b => Subtype.ext (hΩ.symm a b),
    fun a b c d h1 h2 h3 h4 => Subtype.ext (hΩ.disj a b c d h1 h2 h3 h4),
    fun a b d h1 h2 h3 => Subtype.ext (hΩ.tri a b d h1 h2 h3)⟩
  have hE₀ : General.Equivariant P₀ Ω₀ := ⟨fun π a b => Subtype.ext (hE.comm π a b)⟩
  rw [kzBraidRepOf_map S.val continuous_subtype_val (fun _ _ => rfl) (fun _ => rfl) hΩ₀ hΩ hE₀ hE]
  exact Subtype.property _

end KZHolonomy
