import MathlibExt.LieCohomology.UnitaryFormCount.Product

/-!
# Unitary invariant forms on a product of places

Let `R` be a commutative ring, `S i`, for `i` in a finite set, places over `R` (`IsPlace`), and `V i` a
free `S i`-module with a finite basis, such that the involution of `End(V i)` is the conjugate transpose.
The algebra `A ≃ ∏ End(V i)` is an algebra with involution over `R`. Let `r₁` and `r₂` be the numbers of
the `S i` that are equal to `R` and that are quadratic over `R` (`realCount`, `complexCount`), and let `N`
be at most the rank of every `V i`.

* `hasCount_places`: the count of the alternating forms on the self-adjoint elements of `A` that are
  invariant under the unitary and the skew-adjoint elements, over any commutative ring `R`, for values in
  modules over an `R`-algebra `T` that receives every `S i`.
* `finrank_invAlt_places`: if `R` is a principal ideal domain and `T` is free of finite rank, the
  invariant `n`-forms with values in a free module `F` of finite rank are free of rank `c n · rank F` for
  `n ≤ N`, where `c n` is the coefficient of `Xⁿ` in `(∏_j (1 + X^{4j+1}))^{r₁} (∏_j (1 + X^{2j+1}))^{r₂}`.

The forms that vanish on the scalars are in `MathlibExt.LieCohomology.UnitaryFormCount.NormOne`, and
`MathlibExt.LieCohomology.UnitaryFormCount.Invariance` deduces the invariance under the unitary elements
from the invariance under the skew-adjoint ones.

Over `R = ℝ` these are the forms on the tangent space of the product of the cones of positive definite
operators.

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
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
include hb hS e

/-- **The rank of the module of unitary invariant forms.** -/
theorem finrank_invAlt_places [IsDomain R] [IsPrincipalIdealRing R] {T : Type*} [CommRing T]
    [Algebra R T] [Module.Free R T] [Module.Finite R T] [Nontrivial T] (f : ∀ i, S i →ₐ[R] T) {N : ℕ}
    (hN : ∀ i, N ≤ Fintype.card (κ i)) {n : ℕ} (hn : n ≤ N) (F : Type u) [AddCommGroup F] [Module R F]
    [Module.Free R F] [Module.Finite R F] :
    Module.Free R (invAlt R (commDer R A) (unitarySubst R A) n F) ∧
      Module.Finite R (invAlt R (commDer R A) (unitarySubst R A) n F) ∧
      Module.finrank R (invAlt R (commDer R A) (unitarySubst R A) n F) =
        PowerSeries.coeff n (placesSeries (realCount R S) (complexCount R S) N) * Module.finrank R F :=
  (hasCount_places hb hS e f hN).finrank_invAlt hn F

end LieCohomology
