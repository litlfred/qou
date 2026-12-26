import BraidKnotOctonion.HeckeSeparable

/-!
# Averaging two representations of the Hecke algebra

Let `ρ₁, ρ₂ : H_{n+1}(R, q) → A` be algebra maps to an `R`-algebra, `q` a unit. The element

  `U = Σ_w ρ₂(T_w) ρ₁(T_{w⁻¹})`

satisfies `ρ₂(x) U = U ρ₁(x)` for every `x` (`map_mul_average`), because `Σ_w x T_w ⊗ T_{w⁻¹}` is
`Σ_w T_w ⊗ T_{w⁻¹} x`. If both maps send `σ_i` to `φ(s_i)` for one homomorphism `φ` from the
symmetric group, then `U = (n+1)!` (`average_of_perm`). So two families of representations which
depend continuously on a parameter and meet in a representation of the symmetric group are
conjugate near that point, over any field of characteristic zero, by an explicit conjugator that is
as regular in the parameter as the families are.

## Base ring (§7c)

`[CommRing R]` with `q · qi = 1`, and any `R`-algebra `A`.

-- Ref: [geckpfeiffer2000] §7.1 (symmetric algebras, averaging over dual bases).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeIntertwiner

open Finset QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeSeparable Equiv

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q qi : R} {n : ℕ}

/-- `Σ_w ρ₂(T_w) ρ₁(T_{w⁻¹})`. -/
noncomputable def average (ρ₁ ρ₂ : Hecke R q qi n →ₐ[R] A) : A :=
  ∑ w : Perm (Fin (n + 1)), ρ₂ (stdElt n w) * ρ₁ (stdElt n w⁻¹)

/-- **The average intertwines the two maps.** -/
theorem map_mul_average (hqi : q * qi = 1) (ρ₁ ρ₂ : Hecke R q qi n →ₐ[R] A)
    (x : Hecke R q qi n) :
    ρ₂ x * average ρ₁ ρ₂ = average ρ₁ ρ₂ * ρ₁ x := by
  have h := congrArg (TensorProduct.lift ((LinearMap.mul R A).compl₁₂ ρ₂.toLinearMap ρ₁.toLinearMap))
    ((dualBases q qi hqi n).casimir x)
  simp only [map_sum, TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, AlgHom.toLinearMap_apply,
    LinearMap.mul_apply', map_mul] at h
  simpa only [average, mul_sum, sum_mul, mul_assoc] using h

/-- A map which sends `σ_i` to `φ(s_i)` sends `T_w` to `φ(w)`. -/
theorem map_stdElt (ρ : Hecke R q qi n →ₐ[R] A) (φ : Perm (Fin (n + 1)) →* A)
    (h : ∀ i, ρ (Hecke.σ R q qi n i) = φ (adjT i)) (w : Perm (Fin (n + 1))) :
    ρ (stdElt n w) = φ w := by
  rw [stdElt_eq_prod_word, map_list_prod, List.map_map]
  conv_rhs => rw [← stdWord_prod_eq n w, map_list_prod, List.map_map]
  congr 2
  funext i
  exact h i

theorem average_of_perm {ρ₁ ρ₂ : Hecke R q qi n →ₐ[R] A} (φ : Perm (Fin (n + 1)) →* A)
    (h₁ : ∀ i, ρ₁ (Hecke.σ R q qi n i) = φ (adjT i))
    (h₂ : ∀ i, ρ₂ (Hecke.σ R q qi n i) = φ (adjT i)) :
    average ρ₁ ρ₂ = ((n + 1).factorial : A) := by
  have h : ∀ w : Perm (Fin (n + 1)), ρ₂ (stdElt n w) * ρ₁ (stdElt n w⁻¹) = 1 := fun w => by
    rw [map_stdElt ρ₁ φ h₁, map_stdElt ρ₂ φ h₂, ← map_mul, mul_inv_cancel, map_one]
  rw [average, sum_congr rfl fun w _ => h w, sum_const, card_univ, Fintype.card_perm,
    Fintype.card_fin, nsmul_eq_mul, mul_one]

end QOU.SchurWeyl.HeckeIntertwiner
