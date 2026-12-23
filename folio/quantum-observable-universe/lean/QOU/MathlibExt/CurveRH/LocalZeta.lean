import QOU.MathlibExt.CurveRH.RecipRoots
import QOU.BringsSurface.LocalQZetaFunction

/-!
# The local zeta function of a genus-4 function field

A `QOU.AlgebraicSubstrate.LocalQZetaFunction` records a field size, eight nonzero complex numbers
and the monic polynomial with these roots. `IsZetaOf Z k F` says that `Z` comes from the function
field `F / k`: the size is `#k` and the polynomial is the reversed numerator `X ^ 8 L(1 / X)`.

* `exists_isZetaOf`: every `F` with `dim H¹(0) = 4` has such a `Z`, unique up to the order
  of the eigenvalues, since `q` and the polynomial are determined.
* `IsZetaOf.functional_equation`: the pairing `α_i ↦ q / α_i`, with no hypothesis on `F`.
* `IsZetaOf.normSq_eigenvalues`: under the Riemann hypothesis, `|α_i|² = q`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial QOU.AlgebraicSubstrate

namespace RiemannRoch

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- `Z` is the local zeta function of the function field `F / k`. -/
structure IsZetaOf (Z : LocalQZetaFunction) : Prop where
  q_eq : Z.q = Nat.card k
  charPoly_eq : Z.charPoly = (lPoly k F).reverse.map (Int.castRingHom ℂ)

/-- **Existence** for genus 4. -/
theorem exists_isZetaOf (hg : genus k F = 4) : ∃ Z : LocalQZetaFunction, IsZetaOf k F Z := by
  obtain ⟨α, hα⟩ := exists_recipRoots_family (k := k) (F := F) (ι := Fin 8) (by rw [hg]; rfl)
  obtain ⟨-, -, σ, hσ⟩ := recipRoots_family hα
  exact ⟨{ q := Nat.card k
           q_pos := by exact_mod_cast Nat.card_pos (α := k)
           eigenvalues := α
           eigenvalues_ne_zero := ne_zero_of_pairing hσ
           charPoly := ∏ i, (X - C (α i))
           charPoly_degree := by
             rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]; simp [bringsGenus]
           charPoly_roots := rfl }, rfl, hα⟩

variable {k F} {Z : LocalQZetaFunction}

namespace IsZetaOf

theorem prod_eq (hZ : IsZetaOf k F Z) :
    ∏ i, (X - C (Z.eigenvalues i)) = (lPoly k F).reverse.map (Int.castRingHom ℂ) := by
  rw [← Z.charPoly_roots, hZ.charPoly_eq]

/-- The genus is 4. -/
theorem genus_eq (hZ : IsZetaOf k F Z) : genus k F = 4 := by
  have h1 := Z.charPoly_degree
  rw [hZ.charPoly_eq, natDegree_map_eq_of_injective (RingHom.injective_int _),
    reverse_natDegree, natDegree_lPoly, natTrailingDegree_eq_zero.2 (Or.inr (by
      rw [coeff_zero_lPoly]; exact one_ne_zero))] at h1
  simp only [bringsGenus] at h1
  omega

/-- The point counts: `N_r = [e ∣ r] e (1 + q ^ r) - ∑ α_i ^ r`. -/
theorem placeCount_eq (hZ : IsZetaOf k F Z) {r : ℕ} (hr : 0 < r) :
    (placeCount k F r : ℂ) =
      (if constDeg k F ∣ r then (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ r) else 0) -
        ∑ i, Z.eigenvalues i ^ r :=
  (recipRoots_family hZ.prod_eq).2.1 r hr

/-- The functional equation, with no hypothesis on `F`. -/
theorem functional_equation (hZ : IsZetaOf k F Z) :
    ∃ σ : Equiv.Perm (Fin 8), ∀ i, Z.eigenvalues (σ i) = (Z.q : ℂ) / Z.eigenvalues i := by
  obtain ⟨-, -, σ, hσ⟩ := recipRoots_family hZ.prod_eq
  refine ⟨σ, fun i => ?_⟩
  rw [eq_div_iff (Z.eigenvalues_ne_zero i), mul_comm, hσ, hZ.q_eq, Complex.ofReal_natCast]

/-- Under the Riemann hypothesis the eigenvalues have `|α_i|² = q`. -/
theorem normSq_eigenvalues (hZ : IsZetaOf k F Z) (h : CurveRH k F) (i : Fin 8) :
    Complex.normSq (Z.eigenvalues i) = Z.q := by
  rw [normSq_recipRoots_family hZ.prod_eq h, hZ.q_eq]

end IsZetaOf

end RiemannRoch
