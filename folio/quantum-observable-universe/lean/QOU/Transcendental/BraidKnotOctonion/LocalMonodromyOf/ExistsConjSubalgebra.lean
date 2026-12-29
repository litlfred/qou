import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.SubalgebraEqVal
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.ConjOfNonResonant

/-!
# Local monodromy inside a closed subalgebra

Let `S` be a closed subalgebra containing every residue `Ω_ab` and every `P(π)`. If `2κ Ω₀₁` is
non-resonant **in `S`**, then

  `θ_κ(σ₀) = G · P(s₀₁) exp(2πiκ Ω₀₁) · G⁻¹`,  with `G` and `G⁻¹` in `S`.

**Proof.** Apply `kzBraidRepOf_sigma_zero_conj` to the residues read in `S` (complete, being
closed): the conjugator is a unit of `S`. The inclusion carries the monodromy of `S` to that of
`A` (`kzBraidRepOf_eq_val`) and commutes with `exp`.

Archimedean step: T2 exists_conj_subalgebra
-/

set_option autoImplicit false

namespace KZHolonomy.LocalMonodromyOf

open _root_.KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid QOU.KZ.FuchsianFormal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {m : ℕ}
  {P : Equiv.Perm (Fin (m + 2)) →* A} {Ω : Fin (m + 2) → Fin (m + 2) → A}
  {S : Subalgebra ℂ A}

/-- **Local monodromy with the conjugator in `S`.** -/
theorem exists_conj_subalgebra (hS : IsClosed (S : Set A)) (hΩS : ∀ a b, Ω a b ∈ S)
    (hPS : ∀ π, P π ∈ S) (hΩ : FourT Ω) (hP : Equivariant P Ω) (κ : ℂ)
    (hNR : NonResonant (Mc (resS S hΩS) κ 0)) :
    ∃ G : Aˣ, (G : A) ∈ S ∧ ((G⁻¹ : Aˣ) : A) ∈ S ∧
      ((kzBraidRepOf hΩ κ hP (σ (0 : Fin (m + 1))) : Aˣ) : A) =
        (G : A) * (P (Equiv.swap 0 1) * NormedSpace.exp (θk κ • Ω 0 1)) * (G⁻¹ : Aˣ) := by
  letI : CompleteSpace S := hS.completeSpace_coe
  obtain ⟨u, hu⟩ := kzBraidRepOf_sigma_zero_conj (resS S hΩS) κ (fourT_resS hΩ)
    (equivariant_repS (hPS := hPS) hP) hNR
  refine ⟨Units.map (S.val : S →* A) u, (u : S).2, ((u⁻¹ : Sˣ) : S).2, ?_⟩
  rw [kzBraidRepOf_eq_val hS hΩS hPS hΩ hP κ, hu]
  have hU : ((U2 (resS S hΩS) κ 1 : S) : A) = NormedSpace.exp (θk κ • Ω 0 1) := by
    simp only [U2, Complex.ofReal_one, one_smul]
    exact NormedSpace.map_exp_of_mem_ball (𝕂 := ℂ) S.val continuous_subtype_val _ (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)
  simp only [Subalgebra.coe_mul, hU, Units.coe_map, Units.coe_map_inv, MonoidHom.coe_coe,
    Subalgebra.coe_val]
  rfl

end KZHolonomy.LocalMonodromyOf
