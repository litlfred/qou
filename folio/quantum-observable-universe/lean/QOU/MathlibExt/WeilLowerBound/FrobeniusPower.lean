import QOU.MathlibExt.WeilLowerBound.FrobeniusElements

/-!
# Frobenius at a prime, relative to a finite field of constants

`k` is a finite field with `q` elements, `G` a finite group acting on the `k`-algebra `B` with
invariants `A`. Say `σ ∈ G` is a Frobenius at a prime `Q` (relative to `k`) if `σ z ≡ z ^ q mod Q`
for every `z`. Then `Q` lies over a prime of `A` with residue field `k`, and over each maximal
ideal `P` of `A` with residue field `k`

  `∑_{Q over P} #{Frobenius elements at Q} · [B ⧸ Q : k] = |G|`,

while over a maximal ideal with a larger residue field there are no Frobenius elements at all.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped Pointwise

namespace GaloisCount

section field

variable (k : Type*) [Field k] [Fintype k] {L : Type*} [Field L] [Algebra k L]

/-- A field over `F_q` whose elements all satisfy `x ^ q = x` is `F_q` itself. -/
theorem algebraMap_surjective_of_pow (h : ∀ x : L, x ^ Fintype.card k = x) :
    Function.Surjective (algebraMap k L) := by
  intro x
  have hq : 1 < Fintype.card k := Fintype.one_lt_card
  set p : Polynomial k := Polynomial.X ^ Fintype.card k - Polynomial.X with hpdef
  have hmon : p.Monic := by
    rw [hpdef]
    exact Polynomial.monic_X_pow_sub (by rw [Polynomial.degree_X]; exact_mod_cast hq)
  have hroots : p.roots = Finset.univ.val := FiniteField.roots_X_pow_card_sub_X k
  have hcard : Multiset.card p.roots = p.natDegree := by
    rw [hroots, FiniteField.X_pow_card_sub_X_natDegree_eq k hq]; rfl
  have hprod := Polynomial.prod_multiset_X_sub_C_of_monic_of_roots_card_eq hmon hcard
  have hev : Polynomial.eval₂ (algebraMap k L) x p = 0 := by
    rw [hpdef, Polynomial.eval₂_sub, Polynomial.eval₂_X_pow, Polynomial.eval₂_X, h, sub_self]
  rw [← hprod, Polynomial.eval₂_multiset_prod, Multiset.prod_eq_zero_iff] at hev
  obtain ⟨_, hm, he⟩ := Multiset.mem_map.1 hev
  obtain ⟨a, _, rfl⟩ := Multiset.mem_map.1 hm
  refine ⟨a, ?_⟩
  rw [Polynomial.eval₂_sub, Polynomial.eval₂_X, Polynomial.eval₂_C, sub_eq_zero] at he
  exact he.symm

/-- The same field, as a `k`-linear equivalence. -/
noncomputable def equivOfPow (h : ∀ x : L, x ^ Fintype.card k = x) : k ≃ₗ[k] L :=
  LinearEquiv.ofBijective (Algebra.linearMap k L)
    ⟨(algebraMap k L).injective, algebraMap_surjective_of_pow k h⟩

end field

section frobDef

variable (k : Type*) [Field k] [Fintype k] {B : Type*} [CommRing B] {G : Type*} [Group G]
  [MulSemiringAction G B]

/-- `σ` acts on `B ⧸ Q` as the `q`-th power map, `q = #k`. -/
def IsFrobAt (σ : G) (Q : Ideal B) : Prop := ∀ z : B, σ • z - z ^ Fintype.card k ∈ Q

end frobDef

variable (k : Type*) [Field k] [Fintype k]
variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra k A] [Algebra k B]
  [IsScalarTower k A B]
variable {G : Type*} [Group G] [MulSemiringAction G B] [SMulCommClass G A B]

variable {k}

/-- Below a prime with a Frobenius element, every residue satisfies `a ^ q = a`. -/
theorem pow_sub_mem_under {σ : G} {Q : Ideal B} (h : IsFrobAt k σ Q) (a : A) :
    a ^ Fintype.card k - a ∈ Q.under A := by
  rw [Ideal.under_def, Ideal.mem_comap, map_sub, map_pow, ← Q.neg_mem_iff, neg_sub]
  have := h (algebraMap A B a)
  rwa [smul_algebraMap] at this

/-- Below a prime with a Frobenius element, the residue field is `k`. -/
theorem card_under_of_isFrobAt {σ : G} {Q : Ideal B} [(Q.under A).IsMaximal]
    (h : IsFrobAt k σ Q) : Nat.card (A ⧸ Q.under A) = Fintype.card k := by
  letI := Ideal.Quotient.field (Q.under A)
  have hp : ∀ x : A ⧸ Q.under A, x ^ Fintype.card k = x := by
    intro x
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [← map_pow, ← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
    exact pow_sub_mem_under h a
  rw [← Nat.card_eq_fintype_card, Nat.card_congr (equivOfPow k hp).toEquiv]

theorem isFrobAt_iff {σ : G} {Q : Ideal B} (hcard : Nat.card (A ⧸ Q.under A) = Fintype.card k) :
    IsFrobAt k σ Q ↔ IsArithFrobAt A σ Q := by
  unfold IsFrobAt IsArithFrobAt AlgHom.IsArithFrobAt
  rw [hcard]
  rfl

theorem finrank_under_eq_one (Q : Ideal B) [(Q.under A).IsMaximal]
    (hcard : Nat.card (A ⧸ Q.under A) = Fintype.card k) :
    Module.finrank k (A ⧸ Q.under A) = 1 := by
  letI := Ideal.Quotient.field (Q.under A)
  haveI : Finite (A ⧸ Q.under A) := Nat.finite_of_card_ne_zero (by rw [hcard]; exact Fintype.card_ne_zero)
  haveI : Fintype (A ⧸ Q.under A) := Fintype.ofFinite _
  have h1 := Module.card_eq_pow_finrank (K := k) (V := A ⧸ Q.under A)
  rw [← Nat.card_eq_fintype_card, hcard] at h1
  have hq : 1 < Fintype.card k := Fintype.one_lt_card
  exact (Nat.pow_eq_self_iff hq).1 h1.symm

variable [Finite G] [Algebra.IsInvariant A B G]

/-- At a maximal `Q` with finite residue field over a prime with residue field `k`, the number
of Frobenius elements times `[B ⧸ Q : k]` is the order of the stabilizer of `Q`. -/
theorem card_isFrobAt_mul_finrank (Q : Ideal B) [Q.IsMaximal] [Finite (B ⧸ Q)]
    (hcard : Nat.card (A ⧸ Q.under A) = Fintype.card k) :
    Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) =
      Nat.card (MulAction.stabilizer G Q) := by
  haveI := under_isMaximal (A := A) G Q
  letI := Ideal.Quotient.field (Q.under A)
  letI := Ideal.Quotient.field Q
  have hs : {σ : G | IsFrobAt k σ Q} = {σ : G | IsArithFrobAt A σ Q} :=
    Set.ext fun σ => isFrobAt_iff hcard
  haveI : Module.Finite (A ⧸ Q.under A) (B ⧸ Q) := Module.Finite.of_finite
  haveI : Finite (A ⧸ Q.under A) := Nat.finite_of_card_ne_zero (by rw [hcard]; exact Fintype.card_ne_zero)
  haveI : Module.Finite k (A ⧸ Q.under A) := Module.Finite.of_finite
  rw [hs, ← Module.finrank_mul_finrank k (A ⧸ Q.under A) (B ⧸ Q), finrank_under_eq_one Q hcard,
    one_mul]
  exact card_frob_mul_finrank G Q

end GaloisCount
