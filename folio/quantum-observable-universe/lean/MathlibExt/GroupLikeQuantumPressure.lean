import Mathlib.RingTheory.Bialgebra.Basic

/-!
# Group-like elements carry no quantum stress

For a coalgebra `A` over a commutative ring `R` and a linear functional `ξ : A →ₗ[R] R`, the
right convolution `∂_ξ := (id ⊗ ξ) ∘ Δ` (read through `A ⊗ R ≅ A`).  When `ξ` is an infinitesimal
character, `∂_ξ` is the derivation of the bialgebra in the direction `ξ`; the lemma below needs
only linearity.

* `rightConv_of_comul_eq` — on a group-like `ρ` (`Δ ρ = ρ ⊗ ρ`), `∂_ξ ρ = ξ(ρ) • ρ`: group-likes
  are eigenvectors, the Hopf form of "exponentials are eigenfunctions of derivatives".
* `quantumStress_of_comul_eq` — in any algebra, the division-free stress
  `(∂_ξ ρ)² - ρ · ∂_ξ² ρ` of a group-like vanishes, and so does that of every multiple `r • ρ`
  (which is group-like only for `r = 1`, so the converse fails).

Ring-first: no division, no fields, no `classical`, no `sorry`, no axioms.

## References

* [sweedler1969] M. E. Sweedler, *Hopf Algebras*, Benjamin 1969, Ch. III.
* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. III.
-/

set_option autoImplicit false

namespace Coalgebra

open TensorProduct

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] [Coalgebra R A]

/-- The right convolution `∂_ξ = (id ⊗ ξ) ∘ Δ`. -/
noncomputable def rightConv (ξ : A →ₗ[R] R) : A →ₗ[R] A :=
  (TensorProduct.rid R A).toLinearMap ∘ₗ LinearMap.lTensor A ξ ∘ₗ comul

/-- On a group-like element the right convolution is multiplication by `ξ ρ`. -/
theorem rightConv_of_comul_eq (ξ : A →ₗ[R] R) {ρ : A} (hρ : comul (R := R) ρ = ρ ⊗ₜ[R] ρ) :
    rightConv ξ ρ = ξ ρ • ρ := by
  simp [rightConv, hρ]

/-- **Group-likes carry no quantum stress**, in any algebra (not necessarily commutative): the
scalar `ξ ρ ∈ R` is central, which is all the vanishing uses. -/
theorem quantumStress_of_comul_eq (ξ : A →ₗ[R] R) {ρ : A} (hρ : comul (R := R) ρ = ρ ⊗ₜ[R] ρ)
    (r : R) :
    rightConv ξ ρ = ξ ρ • ρ ∧
    rightConv ξ (rightConv ξ ρ) = (ξ ρ * ξ ρ) • ρ ∧
    rightConv ξ ρ * rightConv ξ ρ - ρ * rightConv ξ (rightConv ξ ρ) = 0 ∧
    rightConv ξ (r • ρ) * rightConv ξ (r • ρ) - (r • ρ) * rightConv ξ (rightConv ξ (r • ρ)) = 0 := by
  have h1 := rightConv_of_comul_eq ξ hρ
  have h2 : rightConv ξ (rightConv ξ ρ) = (ξ ρ * ξ ρ) • ρ := by
    rw [h1, LinearMap.map_smul, h1, smul_smul]
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [h2, h1, smul_mul_smul_comm, mul_smul_comm, sub_self]
  · rw [LinearMap.map_smul, LinearMap.map_smul, h2, h1, smul_smul, smul_mul_smul_comm,
      smul_mul_smul_comm, mul_smul_comm, smul_smul]
    rw [← sub_smul, show r * ξ ρ * (r * ξ ρ) - r * r * (ξ ρ * ξ ρ) = 0 by ring, zero_smul]

end Coalgebra
