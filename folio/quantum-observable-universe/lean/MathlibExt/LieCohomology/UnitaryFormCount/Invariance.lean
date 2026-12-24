import MathlibExt.LieCohomology.UnitaryFormCount.HasCount
import MathlibExt.LieCohomology.UnitaryInvariance

/-!
# Low degree forms killed by the skew-adjoint elements are unitary invariant, for a product of places

Let `A ≃ ∏ End(V i)` be as in `MathlibExt.LieCohomology.UnitaryFormCount`. An alternating form of degree
`m ≤ n` on the self-adjoint elements of `A` that is killed by `y ↦ x y - y x` for all `x* = -x` is fixed by
`y ↦ u y u*` for every unitary `u`, provided that

* `2 n < rank V i` if `S i = R`,
* `n ≤ rank V i` if `S i` is quadratic over `R`,
* the odd numbers up to `2 n` are units in `R`.

The forms have values in a module over an `R`-algebra `T` that receives every `S i`
(`derDetermines_places`), or in any `R`-module if `R` is a direct summand of `T`
(`derDetermines_places_base`, `mem_invAlt_places`).

If `S i = R`, the group of unitary elements is an orthogonal group, which is not connected. So the
statement is more than an integration of the action of the Lie algebra, and it fails in high degree.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R] [Nontrivial R]

/-- **One place.** -/
theorem IsPlace.derDetermines {S : Type*} [CommRing S] [StarRing S] [Algebra R S] {V : Type u}
    [AddCommGroup V] [Module S V] [Module R V] [IsScalarTower R S V] [StarRing (Module.End S V)]
    [StarModule R (Module.End S V)] {κ : Type*} [Fintype κ] [DecidableEq κ] {b : Module.Basis κ S V}
    {re : S →ₗ[R] R} (h : IsPlace re) (hb : IsStarBasis b) {T : Type*} [CommRing T] [Algebra R T]
    (f : S →ₐ[R] T) {n : ℕ} (hR : ∀ j : ℕ, Odd j → j ≤ 2 * n → IsUnit (j : R))
    (hn : if Module.finrank R S = 1 then 2 * n < Fintype.card κ else n ≤ Fintype.card κ) :
    DerDetermines T (commDer R (Module.End S V)) (unitarySubst R (Module.End S V)) n := by
  rcases h.trivial_or_skew with ht | ⟨ε, hε⟩
  · rw [if_pos (h.finrank_eq_one ht)] at hn
    obtain ⟨B, c, hc, hs⟩ := hb.exists_isOrthonormalBasis (h.bijective_of_trivial ht) ht
    exact derDetermines_herm_symmetric T hc h.isUnit_two _ hs hR hn
  · rw [if_neg (h.finrank_ne_one hε)] at hn
    have := hb.starModule
    exact (derDetermines_herm_quadratic (h.isQuadratic hε) b hn).of_algHom f

variable {ι : Type} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, StarRing (S i)]
variable [∀ i, Algebra R (S i)] {V : ι → Type u} [∀ i, AddCommGroup (V i)] [∀ i, Module (S i) (V i)]
variable [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {κ : ι → Type*} [∀ i, Fintype (κ i)]
variable {b : ∀ i, Module.Basis (κ i) (S i) (V i)} (hb : ∀ i, IsStarBasis (b i))
variable {re : ∀ i, S i →ₗ[R] R} (hS : ∀ i, IsPlace (re i))
variable {A : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A]
variable (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i)) {n : ℕ}
variable (hR : ∀ j : ℕ, Odd j → j ≤ 2 * n → IsUnit (j : R))
variable (hn : ∀ i, if Module.finrank R (S i) = 1 then 2 * n < Fintype.card (κ i)
  else n ≤ Fintype.card (κ i))
include hb hS e hR hn

/-- **Low degree forms killed by the skew-adjoint elements are unitary invariant.** -/
theorem derDetermines_places {T : Type*} [CommRing T] [Algebra R T] (f : ∀ i, S i →ₐ[R] T) :
    DerDetermines T (commDer R A) (unitarySubst R A) n := by
  have : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have : ∀ i, DecidableEq (κ i) := fun i => (Fintype.equivFin (κ i)).decidableEq
  have : ∀ i, StarModule R (Module.End (S i) (V i)) := fun i => (hb i).starModule_base (hS i)
  have : StarModule R (∀ i, Module.End (S i) (V i)) :=
    Pi.instStarModuleForall (f := fun i => Module.End (S i) (V i)) (R := R)
  exact (DerDetermines.herm_pi fun i => (hS i).derDetermines (hb i) (f i) hR (hn i)).herm_congr e

/-- The same for values in any `R`-module, if `R` is a direct summand of `T`. -/
theorem derDetermines_places_base {T : Type} [CommRing T] [Algebra R T] (f : ∀ i, S i →ₐ[R] T)
    (ρ : T →ₗ[R] R) (hρ : ρ 1 = 1) : DerDetermines R (commDer R A) (unitarySubst R A) n :=
  (derDetermines_places hb hS e hR hn f).descend ρ hρ

/-- The same, for one form. -/
theorem mem_invAlt_places {T : Type} [CommRing T] [Algebra R T] (f : ∀ i, S i →ₐ[R] T)
    (ρ : T →ₗ[R] R) (hρ : ρ 1 = 1) {F : Type u} [AddCommGroup F] [Module R F]
    {g : selfAdjoint.submodule R A [⋀^Fin n]→ₗ[R] F} (hg : ∀ d ∈ commDer R A, sumUpdate d g = 0) :
    g ∈ invAlt R (commDer R A) (unitarySubst R A) n F :=
  ⟨hg, derDetermines_places_base hb hS e hR hn f ρ hρ n le_rfl F g hg⟩

end LieCohomology
