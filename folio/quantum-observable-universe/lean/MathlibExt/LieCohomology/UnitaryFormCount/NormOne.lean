import MathlibExt.LieCohomology.UnitaryFormCount.Product
import MathlibExt.LieCohomology.UnitaryFormCount.SplitVector

/-!
# Unitary invariant forms that vanish on the scalars

Let `A ≃ ∏ End(V i)` be as in `MathlibExt.LieCohomology.UnitaryFormCount`, and let the sum of the ranks of the
`V i` be a unit in `R`. `finrank_basicAlt_places` counts the invariant forms that vanish as soon as one
argument is `1`. These are the invariant forms on the quotient by the scalars. The count is the one of
`finrank_invAlt_places` with one factor `1 + X` removed.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R]
variable {ι : Type} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, StarRing (S i)]
variable [∀ i, Algebra R (S i)] {V : ι → Type u} [∀ i, AddCommGroup (V i)] [∀ i, Module (S i) (V i)]
variable [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {κ : ι → Type*} [∀ i, Fintype (κ i)]
variable {b : ∀ i, Module.Basis (κ i) (S i) (V i)} (hb : ∀ i, IsStarBasis (b i))
variable {re : ∀ i, S i →ₗ[R] R} (hS : ∀ i, IsPlace (re i))
variable {A : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A]
variable (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i))

include hb hS e in
/-- **The rank of the module of unitary invariant forms that vanish on the scalars.** -/
theorem finrank_basicAlt_places [IsDomain R] [IsPrincipalIdealRing R] [Nonempty ι] {T : Type*}
    [CommRing T] [Algebra R T] [Module.Free R T] [Module.Finite R T] [Nontrivial T]
    (f : ∀ i, S i →ₐ[R] T) {N : ℕ} (hN : ∀ i, N ≤ Fintype.card (κ i))
    (hu : IsUnit ((∑ i, Fintype.card (κ i) : ℕ) : R)) {n : ℕ} (hn : n ≤ N) (F : Type u)
    [AddCommGroup F] [Module R F] [Module.Free R F] [Module.Finite R F] :
    Module.Finite R (basicAlt (commDer R A) (unitarySubst R A) (hermOne R A) n F) ∧
      Module.finrank R (basicAlt (commDer R A) (unitarySubst R A) (hermOne R A) n F) =
        PowerSeries.coeff n (normOneSeries (realCount R S) (complexCount R S) N) *
          Module.finrank R F := by
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  rw [← placesTraceForm_one e b hS] at hc
  have hr : 0 < realCount R S + complexCount R S := by
    rw [realCount_add_complexCount]
    exact Fintype.card_pos
  exact (placesSeries_eq hr N ▸ hasCount_places hb hS e f hN).finrank_basicAlt
    (isSplitVector_one (placesTraceForm re e) (placesTraceForm_mul_comm re e) hc)
    (zero_mem_commDer R A) (id_mem_unitarySubst R A) hn F

end LieCohomology
