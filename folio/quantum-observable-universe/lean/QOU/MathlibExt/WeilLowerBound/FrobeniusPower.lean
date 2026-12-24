import QOU.MathlibExt.WeilLowerBound.FrobeniusElements

/-!
# Frobenius at a prime, relative to an exponent `q`

`G` is a finite group acting on a ring `B` with invariants `A`. Say `σ ∈ G` is a Frobenius at a
prime `Q`, relative to `q`, if `σ z ≡ z ^ q mod Q` for every `z` (`IsFrobAt`). When the residue
ring of `A` below `Q` has `q` elements this is the arithmetic Frobenius over `A` (`isFrobAt_iff`).

If `A` is an algebra over a finite field `k` with `q` elements, then below a prime with a
Frobenius element the residue field is `k` (`card_under_of_isFrobAt`), so `[B ⧸ Q : k]` is the
residue degree of `Q` over `A` (`finrank_quotient_eq`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped Pointwise

namespace GaloisCount

section domain

open Polynomial in
/-- In a domain where every element satisfies `x ^ q = x`, `q > 1`, there are at most `q`
elements. -/
theorem finite_card_le_of_pow {L : Type*} [CommRing L] [IsDomain L] {q : ℕ} (hq : 1 < q)
    (h : ∀ x : L, x ^ q = x) : Finite L ∧ Nat.card L ≤ q := by
  have hdeg : (X ^ q - X : L[X]).natDegree = q := by
    rw [natDegree_sub_eq_left_of_natDegree_lt] <;> rw [natDegree_X_pow]
    rw [natDegree_X]; exact hq
  have hp0 : (X ^ q - X : L[X]) ≠ 0 := fun h0 => by
    rw [h0, natDegree_zero] at hdeg; omega
  have hroot : ∀ x : L, x ∈ (X ^ q - X : L[X]).rootSet L := fun x => by
    rw [mem_rootSet]; exact ⟨hp0, by simp [h x]⟩
  have huniv : (X ^ q - X : L[X]).rootSet L = Set.univ := Set.eq_univ_of_forall hroot
  have hfin : Finite L := by
    rw [← Set.finite_univ_iff, ← huniv]; exact rootSet_finite _ _
  refine ⟨hfin, ?_⟩
  letI := Fintype.ofFinite L
  rw [Nat.card_eq_fintype_card, ← Finset.card_univ]
  refine (card_le_degree_of_subset_roots (p := X ^ q - X) fun x _ => ?_).trans hdeg.le
  rw [mem_roots hp0]; simp [h x]

end domain

section frobDef

variable {B : Type*} [CommRing B] {G : Type*} [Group G] [MulSemiringAction G B]

/-- `σ` acts on `B ⧸ Q` as the `q`-th power map. -/
def IsFrobAt (q : ℕ) (σ : G) (Q : Ideal B) : Prop := ∀ z : B, σ • z - z ^ q ∈ Q

variable {A : Type*} [CommRing A] [Algebra A B] [SMulCommClass G A B]

/-- Below a prime with a Frobenius element, every residue satisfies `a ^ q = a`. -/
theorem pow_sub_mem_under {q : ℕ} {σ : G} {Q : Ideal B} (h : IsFrobAt q σ Q) (a : A) :
    a ^ q - a ∈ Q.under A := by
  rw [Ideal.under_def, Ideal.mem_comap, map_sub, map_pow, ← Q.neg_mem_iff, neg_sub]
  have := h (algebraMap A B a)
  rwa [smul_algebraMap] at this

/-- When the residue ring below `Q` has `q` elements, this is the arithmetic Frobenius over `A`. -/
theorem isFrobAt_iff {q : ℕ} {σ : G} {Q : Ideal B} (hcard : Nat.card (A ⧸ Q.under A) = q) :
    IsFrobAt q σ Q ↔ IsArithFrobAt A σ Q := by
  unfold IsFrobAt IsArithFrobAt AlgHom.IsArithFrobAt
  rw [hcard]
  rfl

end frobDef

variable (k : Type*) [Field k] [Fintype k]

/-- A domain over `F_q` whose elements all satisfy `x ^ q = x` is `F_q` itself. -/
theorem algebraMap_surjective_of_pow {L : Type*} [CommRing L] [IsDomain L] [Algebra k L]
    (h : ∀ x : L, x ^ Fintype.card k = x) : Function.Surjective (algebraMap k L) := by
  obtain ⟨hfin, hle⟩ := finite_card_le_of_pow Fintype.one_lt_card h
  rw [← Nat.card_eq_fintype_card] at hle
  exact ((algebraMap k L).injective.bijective_of_nat_card_le hle).2

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra k A] [Algebra k B]
  [IsScalarTower k A B]
variable {G : Type*} [Group G] [MulSemiringAction G B] [SMulCommClass G A B]

variable {k}

/-- Below a prime with a Frobenius element, the residue field is `k`. -/
theorem card_under_of_isFrobAt {σ : G} {Q : Ideal B} [(Q.under A).IsMaximal]
    (h : IsFrobAt (Fintype.card k) σ Q) : Nat.card (A ⧸ Q.under A) = Fintype.card k := by
  have hp : ∀ x : A ⧸ Q.under A, x ^ Fintype.card k = x := by
    intro x
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [← map_pow, ← sub_eq_zero, ← map_sub, Ideal.Quotient.eq_zero_iff_mem]
    exact pow_sub_mem_under h a
  rw [← Nat.card_eq_fintype_card]
  exact (Nat.card_eq_of_bijective _
    ⟨(algebraMap k (A ⧸ Q.under A)).injective, algebraMap_surjective_of_pow k hp⟩).symm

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

/-- Over a prime with residue field `k`, degrees over `k` and over that residue field agree. -/
theorem finrank_quotient_eq (Q : Ideal B) [Q.IsMaximal] [(Q.under A).IsMaximal] [Finite (B ⧸ Q)]
    (hcard : Nat.card (A ⧸ Q.under A) = Fintype.card k) :
    Module.finrank k (B ⧸ Q) = Module.finrank (A ⧸ Q.under A) (B ⧸ Q) := by
  letI := Ideal.Quotient.field (Q.under A)
  haveI : Finite (A ⧸ Q.under A) :=
    Nat.finite_of_card_ne_zero (by rw [hcard]; exact Fintype.card_ne_zero)
  haveI : Module.Finite (A ⧸ Q.under A) (B ⧸ Q) := Module.Finite.of_finite
  haveI : Module.Finite k (A ⧸ Q.under A) := Module.Finite.of_finite
  rw [← Module.finrank_mul_finrank k (A ⧸ Q.under A) (B ⧸ Q), finrank_under_eq_one Q hcard,
    one_mul]

variable [Finite G] [Algebra.IsInvariant A B G]

/-- A maximal ideal at which some `σ` is a Frobenius lies over a maximal ideal with residue
field `k`. -/
theorem under_of_isFrobAt {σ : G} {Q : Ideal B} [Q.IsMaximal]
    (h : IsFrobAt (Fintype.card k) σ Q) :
    (Q.under A).IsMaximal ∧ Nat.card (A ⧸ Q.under A) = Fintype.card k := by
  haveI := Algebra.IsInvariant.isIntegral A B G
  haveI : (Q.under A).IsMaximal := Ideal.IsMaximal.under A Q
  exact ⟨inferInstance, card_under_of_isFrobAt h⟩

end GaloisCount
