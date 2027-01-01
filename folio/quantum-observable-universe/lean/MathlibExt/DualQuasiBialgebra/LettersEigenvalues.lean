import MathlibExt.DualQuasiBialgebra.ElementaryLetters
import MathlibExt.StrandAntisymmetriser

/-!
# The quantum crossing has two eigenvalues

`Y` is a comodule with a basis of letters on which its crossing is the quantum crossing with unit parameters `q` and `r`,
over a commutative ring `R`. Then the crossing of `Y` with itself is a root of `(x - r q)(x + r q⁻¹)`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand Module

namespace DualQuasiBialgebra.Comod

universe u w

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] [BraidedCategory (Comod (ofBialgebra R H))]
  {Y : Comod (ofBialgebra R H)} {n : ℕ} {e : Basis (Fin n) R Y.carrier} {q r : Rˣ}

/-- The square of the crossing on two different letters. -/
theorem two_letters_square {M : Type*} [AddCommGroup M] [Module R M] (x y : M) :
    (r : R) • ((r : R) • x) + (r * (q - (q⁻¹ : Rˣ)) : R) • ((r : R) • y + (r * (q - (q⁻¹ : Rˣ)) : R) • x) =
      ((r : R) * q - (r : R) * (q⁻¹ : Rˣ)) • ((r : R) • y + (r * (q - (q⁻¹ : Rˣ)) : R) • x) +
        ((r : R) * q * ((r : R) * (q⁻¹ : Rˣ))) • x := by
  have hqq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have h : ((r : R) * q * ((r : R) * (q⁻¹ : Rˣ))) = r * r := by linear_combination ((r : R) * r) * hqq
  rw [h]
  module

/-- The same for the letters in the other order. -/
theorem two_letters_flip {M : Type*} [AddCommGroup M] [Module R M] (x y : M) :
    (r : R) • ((r : R) • x + (r * (q - (q⁻¹ : Rˣ)) : R) • y) =
      ((r : R) * q - (r : R) * (q⁻¹ : Rˣ)) • ((r : R) • y) + ((r : R) * r) • x := by
  module

/-- **Two eigenvalues**: `r q`, and `-(r q⁻¹)`. -/
theorem QuantumLetters.twoEigenvalues (hβ : QuantumLetters Y e q r) :
    TwoEigenvalues ((r : R) * q) ((r : R) * (q⁻¹ : Rˣ)) Y := by
  have hqq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  refine Hom.ext ((e.tensorProduct e).ext fun p => ?_)
  obtain ⟨i, j⟩ := p
  rw [Basis.tensorProduct_apply]
  change (β_ Y Y).hom.lin ((β_ Y Y).hom.lin (e i ⊗ₜ[R] e j)) =
    ((r : R) * q - (r : R) * (q⁻¹ : Rˣ)) • (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) +
      ((r : R) * q * ((r : R) * (q⁻¹ : Rˣ))) • (e i ⊗ₜ[R] e j : Y.carrier ⊗[R] Y.carrier)
  rcases lt_trichotomy i j with h | h | h
  · have h1 : (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) = (r : R) • (e j ⊗ₜ[R] e i : Y.carrier ⊗[R] Y.carrier) +
        (r * (q - (q⁻¹ : Rˣ)) : R) • (e i ⊗ₜ[R] e j : Y.carrier ⊗[R] Y.carrier) := by
      rw [hβ.apply, ite_eq_right h.ne, ite_eq_left h]
    have h2 : (β_ Y Y).hom.lin (e j ⊗ₜ[R] e i) = (r : R) • (e i ⊗ₜ[R] e j : Y.carrier ⊗[R] Y.carrier) := by
      rw [hβ.apply, ite_eq_right h.ne', ite_eq_right h.not_gt, add_zero]
    rw [h1, map_add, map_smul, map_smul, h1, h2]
    exact two_letters_square _ _
  · subst h
    have h1 : (β_ Y Y).hom.lin (e i ⊗ₜ[R] e i) = ((r : R) * q) • (e i ⊗ₜ[R] e i : Y.carrier ⊗[R] Y.carrier) := by
      rw [hβ.apply, ite_eq_left rfl, ite_eq_right (lt_irrefl i), add_zero]
    rw [h1, map_smul, h1]
    module
  · have h1 : (β_ Y Y).hom.lin (e j ⊗ₜ[R] e i) = (r : R) • (e i ⊗ₜ[R] e j : Y.carrier ⊗[R] Y.carrier) +
        (r * (q - (q⁻¹ : Rˣ)) : R) • (e j ⊗ₜ[R] e i : Y.carrier ⊗[R] Y.carrier) := by
      rw [hβ.apply, ite_eq_right h.ne, ite_eq_left h]
    have h2 : (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) = (r : R) • (e j ⊗ₜ[R] e i : Y.carrier ⊗[R] Y.carrier) := by
      rw [hβ.apply, ite_eq_right h.ne', ite_eq_right h.not_gt, add_zero]
    rw [h2, map_smul, h1]
    have h : ((r : R) * q * ((r : R) * (q⁻¹ : Rˣ))) = r * r := by linear_combination ((r : R) * r) * hqq
    rw [h]
    exact (two_letters_flip _ _)

end DualQuasiBialgebra.Comod
