import QOU.Transcendental.CurveRH.RecipRoots
import QOU.Transcendental.BringsSurface.WeilZeta

/-!
# The local zeta function of a genus-4 function field

A `QOU.AlgebraicSubstrate.LocalQZetaFunction` records a field size, eight nonzero complex numbers
and the monic polynomial with these roots. `IsZetaOf Z k F` says that `Z` comes from the function
field `F / k`: the size is `#k` and the polynomial is the reversed numerator `X ^ 8 L(1 / X)`.

* `exists_isZetaOf`: every `F` with `dim H¹(0) = 4` has such a `Z`, unique up to the order
  of the eigenvalues, since `q` and the polynomial are determined.
* `IsZetaOf.isWeilZeta`: if the Riemann hypothesis holds for `F`, then `IsWeilZeta Z`; the
  functional equation needs no hypothesis (`IsZetaOf.functional_equation`).
* `IsZetaOf.isWeilZeta_of_lower_bound`: the same from a lower bound on the point counts.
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
           q_pos := card_pos_real k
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

/-- **The Weil datum** of a function field satisfying the Riemann hypothesis. -/
theorem isWeilZeta (hZ : IsZetaOf k F Z) (h : CurveRH k F) : IsWeilZeta Z where
  functional_equation := hZ.functional_equation
  castelnuovo_severi i := by
    rw [norm_recipRoots_family hZ.prod_eq h, Real.sq_sqrt (card_pos_real k).le, hZ.q_eq]

/-- For the zeta function of `F`, being a Weil datum is the Riemann hypothesis. -/
theorem isWeilZeta_iff (hZ : IsZetaOf k F Z) : IsWeilZeta Z ↔ CurveRH k F := by
  refine ⟨fun h => ?_, hZ.isWeilZeta⟩
  obtain ⟨h1, -, σ, hσ⟩ := recipRoots_family hZ.prod_eq
  rw [curveRH_iff_norm (ne_zero_of_pairing hσ) h1]
  intro i
  rw [hasse_weil_bound Z i, hZ.q_eq, Real.sqrt_eq_rpow]

/-- **The Weil datum from a lower bound** on the point counts along the multiples of one `m`. -/
theorem isWeilZeta_of_lower_bound (hZ : IsZetaOf k F Z) {m : ℕ} (hm : m ≠ 0) (C : ℝ) (r₀ : ℕ)
    (h : ∀ r, r₀ ≤ r → (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (m * r) -
      C * √(Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (m * r)) : IsWeilZeta Z :=
  hZ.isWeilZeta (curveRH_of_lower_bound' hm C r₀ h)

end IsZetaOf

end RiemannRoch
