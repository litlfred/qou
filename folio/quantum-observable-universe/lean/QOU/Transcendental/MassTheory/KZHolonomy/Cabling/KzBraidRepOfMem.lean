import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMap

/-!
# The KZ monodromy lies in every closed algebra that contains the residues

* `kzBraidRepOf_map`: the KZ representation commutes with continuous maps of Banach algebras;
* `kzBraidRepOf_mem`: if a closed subalgebra contains the residues and the permutations, it contains the monodromy.

*Proof.* The second is the first for the inclusion of the subalgebra. ∎
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

theorem kzBraidRepOf_map (f : B →ₐ[ℂ] A) (hf : Continuous f) {Ω : Fin (m + 1) → Fin (m + 1) → B}
    {Ω' : Fin (m + 1) → Fin (m + 1) → A} {P : Equiv.Perm (Fin (m + 1)) →* B} {P' : Equiv.Perm (Fin (m + 1)) →* A}
    (h : ∀ a b, Ω' a b = f (Ω a b)) (hP : ∀ π, P' π = f (P π)) (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω')
    (hE : General.Equivariant P Ω) (hE' : General.Equivariant P' Ω') (κ : ℂ) (β : BraidGroup m) :
    (kzBraidRepOf hΩ' κ hE' β : A) = f (kzBraidRepOf hΩ κ hE β) := by
  have key : kzBraidRepOf hΩ' κ hE' = (Units.map (f : B →* A)).comp (kzBraidRepOf hΩ κ hE) :=
    PresentedGroup.ext fun j => Units.ext (by
      change (kzBraidRepOf hΩ' κ hE' (σ j) : A) = f (kzBraidRepOf hΩ κ hE (σ j))
      rw [kzBraidRepOf_σ, kzBraidRepOf_σ, map_mul, hP, genFundOf_map f hf (fun a b _ => h a b) hΩ hΩ'])
  rw [key]; rfl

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
