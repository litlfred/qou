import Leitner2005.RingTheory.GroebnerShirshov.PBWUniversal
import Mathlib.RingTheory.MvPolynomial.MonomialOrder.DegLex
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors

/-!
# The units of an enveloping algebra are scalars

Let `L` be a Lie algebra with a basis `B` over a commutative ring `k`. The PBW basis gives a `k`-linear isomorphism
`sym : U(L) ≃ k[X_a]`. It is not multiplicative, but it is multiplicative in the top degree (`sym_mul`), because
reordering a word changes it only by shorter words. If `k` is a domain, the degrees of two factors therefore add, so
`U(L)` has no zero divisors and its units are the units of `k`.
-/

namespace GroebnerShirshov.PBW

open MvPolynomial

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u v w

variable {A : Type u} [LinearOrder A] {k : Type v} [CommRing k]
variable {L : Type w} [LieRing L] [LieAlgebra k L]

local notation "ιU" => UniversalEnvelopingAlgebra.ι k

/-- Polynomials all of whose monomials have degree less than `n`. -/
def LowDeg (A : Type u) (k : Type v) [CommRing k] (n : ℕ) : Submodule k (MvPolynomial A k) where
  carrier := {p | ∀ m ∈ p.support, m.degree < n}
  zero_mem' := by simp
  add_mem' := fun {p q} hp hq m hm => by

    by_contra hd
    have h1 := notMem_support_iff.1 fun h => hd (hp m h)
    have h2 := notMem_support_iff.1 fun h => hd (hq m h)
    exact mem_support_iff.1 hm (by rw [MvPolynomial.coeff_add, h1, h2, add_zero])
  smul_mem' := fun c p hp m hm => hp m (support_smul hm)

omit [LinearOrder A] in
theorem LowDeg.mono {m n : ℕ} (h : m ≤ n) {p : MvPolynomial A k} (hp : p ∈ LowDeg A k m) : p ∈ LowDeg A k n :=
  fun x hx => (hp x hx).trans_le h

/-- The product of a word in the basis. -/
noncomputable def uword (B : Module.Basis A k L) (w : List A) : UniversalEnvelopingAlgebra k L :=
  (w.map fun a => ιU (B a)).prod

omit [LinearOrder A] in
theorem uword_append (B : Module.Basis A k L) (v w : List A) : uword B (v ++ w) = uword B v * uword B w := by
  simp [uword]

/-- The commutative monomial of a word. -/
noncomputable def mon (k : Type v) [CommRing k] (w : List A) : MvPolynomial A k := (w.map X).prod

omit [LinearOrder A] in
theorem mon_append (v w : List A) : mon k (v ++ w) = mon k v * mon k w := by simp [mon]

omit [LinearOrder A] in
theorem mon_perm {v w : List A} (h : v.Perm w) : mon k v = mon k w := (h.map X).prod_eq

theorem mon_mem (w : List A) : mon k w ∈ LowDeg A k (w.length + 1) := by
  intro m hm
  rw [mon, prod_X_eq_monomial] at hm
  have := Finset.mem_singleton.1 (support_monomial_subset hm)
  rw [this, Nat.lt_succ_iff]
  refine le_of_eq ?_
  have h := Finsupp.card_toMultiset (Multiset.toFinsupp (w : Multiset A))
  rw [Multiset.toFinsupp_toMultiset, Multiset.coe_card] at h
  exact h.symm

/-- The linear isomorphism `U(L) ≃ k[X_a]` that sends sorted words to monomials. -/
noncomputable def sym (B : Module.Basis A k L) : UniversalEnvelopingAlgebra k L ≃ₗ[k] MvPolynomial A k :=
  (pbwBasisUEA B).equiv (basisMonomials A k) sortedEquivFinsupp

theorem sym_sorted (B : Module.Basis A k L) (w : Sorted A) : sym B (uword B w.1) = mon k w.1 := by
  rw [uword, ← pbwBasisUEA_apply, sym, Module.Basis.equiv_apply, coe_basisMonomials, mon, prod_X_eq_monomial]; rfl

/-- The span of the words of length less than `n`. -/
noncomputable def Short (B : Module.Basis A k L) (n : ℕ) : Submodule k (UniversalEnvelopingAlgebra k L) :=
  Submodule.span k (uword B '' {w | w.length < n})

omit [LinearOrder A] in
theorem uword_mem (B : Module.Basis A k L) {w : List A} {n : ℕ} (h : w.length < n) : uword B w ∈ Short B n :=
  Submodule.subset_span ⟨w, h, rfl⟩

omit [LinearOrder A] in
theorem ctx_mem (B : Module.Basis A k L) (v w : List A) (x : L) {n : ℕ} (h : v.length + w.length + 1 < n) :
    uword B v * ιU x * uword B w ∈ Short B n := by
  have hx : (ιU x : UniversalEnvelopingAlgebra k L) = ∑ a ∈ (B.repr x).support, B.repr x a • ιU (B a) := by
    conv_lhs => rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
    exact (map_sum (ιU : L →ₗ⁅k⁆ UniversalEnvelopingAlgebra k L).toLinearMap _ _).trans
      (Finset.sum_congr rfl fun a _ => map_smul _ _ _)
  rw [hx, Finset.mul_sum, Finset.sum_mul]
  refine Submodule.sum_mem _ fun a _ => ?_
  rw [mul_smul_comm, smul_mul_assoc]
  refine Submodule.smul_mem _ _ ?_
  have e : uword B v * ιU (B a) * uword B w = uword B (v ++ a :: w) := by
    rw [uword_append, mul_assoc]; simp [uword]
  rw [e]
  exact uword_mem B (by simp; omega)

omit [LinearOrder A] in
/-- Reordering a word changes it by shorter words. -/
theorem word_perm (B : Module.Basis A k L) {v w : List A} (h : v.Perm w) :
    ∀ u : List A, uword B (u ++ v) - uword B (u ++ w) ∈ Short B (u.length + v.length) := by
  induction h with
  | nil => intro u; rw [sub_self]; exact Submodule.zero_mem _
  | @cons a v w h ih =>
    intro u
    have := ih (u ++ [a])
    simpa [Nat.add_assoc, Nat.add_comm 1] using this
  | swap a b w =>
    intro u
    have e : uword B (u ++ b :: a :: w) - uword B (u ++ a :: b :: w) = uword B u * ιU ⁅B b, B a⁆ * uword B w := by
      simp only [uword_append]
      simp only [uword, List.map_cons, List.prod_cons, LieHom.map_lie, LieRing.of_associative_ring_bracket]
      noncomm_ring
    rw [e]
    exact ctx_mem B u w _ (by simp; omega)
  | @trans v w z h h' ih ih' =>
    intro u
    have h2 := ih' u
    rw [← h.length_eq] at h2
    simpa using Submodule.add_mem _ (ih u) h2

theorem sym_word (B : Module.Basis A k L) : ∀ n : ℕ, ∀ w : List A, w.length = n →
    sym B (uword B w) - mon k w ∈ LowDeg A k n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro w hw
    have hs : ∀ x ∈ Short B n, sym B x ∈ LowDeg A k n := by
      intro x hx
      refine Submodule.span_induction (p := fun x _ => sym B x ∈ LowDeg A k n) ?_ ?_ ?_ ?_ hx
      · rintro _ ⟨v, hv, rfl⟩
        have h1 := LowDeg.mono (Nat.le_of_lt hv) (ih _ hv v rfl)
        have h2 : mon k v ∈ LowDeg A k n := LowDeg.mono hv (mon_mem v)
        simpa using Submodule.add_mem _ h1 h2
      · simp
      · intro x y _ _ h h'; simpa using Submodule.add_mem _ h h'
      · intro c x _ h; simpa using Submodule.smul_mem _ _ h
    let v : Sorted A := ⟨w.mergeSort (· ≤ ·), List.isChain_iff_pairwise.mpr (by simpa using List.pairwise_mergeSort' (· ≤ ·) w)⟩
    have hp : w.Perm v.1 := (List.mergeSort_perm w _).symm
    have h1 := hs _ (by simpa [hw] using word_perm B hp [])
    rw [map_sub, sym_sorted, ← mon_perm hp] at h1
    exact h1

theorem LowDeg.mul {m n : ℕ} {p q : MvPolynomial A k} (hp : p ∈ LowDeg A k m) (hq : q ∈ LowDeg A k (n + 1)) :
    p * q ∈ LowDeg A k (m + n) := by

  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_add.1 (support_mul p q hx)
  have h1 := hp a ha
  have h2 := hq b hb
  rw [map_add]
  omega

theorem mem_short (B : Module.Basis A k L) {n : ℕ} {x : UniversalEnvelopingAlgebra k L}
    (hx : sym B x ∈ LowDeg A k n) : x ∈ Short B n := by
  have e : x = ∑ m ∈ (sym B x).support, (sym B x).coeff m • uword B (sortedEquivFinsupp.symm m).1 := by
    apply (sym B).injective
    conv_lhs => rw [(sym B x).as_sum]
    rw [map_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [map_smul, sym_sorted, mon, prod_X_eq_monomial, smul_monomial, smul_eq_mul, mul_one]
    have e := sortedEquivFinsupp.apply_symm_apply m
    change Multiset.toFinsupp ((sortedEquivFinsupp.symm m).1 : Multiset A) = m at e
    rw [e]
  rw [e]
  refine Submodule.sum_mem _ fun m hm => Submodule.smul_mem _ _ (uword_mem B ?_)
  have h := Finsupp.card_toMultiset (sortedEquivFinsupp (sortedEquivFinsupp.symm m))
  have h' : (sortedEquivFinsupp (sortedEquivFinsupp.symm m)) =
    Multiset.toFinsupp ((sortedEquivFinsupp.symm m).1 : Multiset A) := rfl
  conv_lhs at h => rw [h', Multiset.toFinsupp_toMultiset, Multiset.coe_card]
  rw [sortedEquivFinsupp.apply_symm_apply] at h
  rw [h]
  exact hx m hm

/-- **`sym` is multiplicative in the top degree.** -/
theorem sym_mul (B : Module.Basis A k L) {a b : ℕ} {x y : UniversalEnvelopingAlgebra k L}
    (hx : sym B x ∈ LowDeg A k (a + 1)) (hy : sym B y ∈ LowDeg A k (b + 1)) :
    sym B (x * y) - sym B x * sym B y ∈ LowDeg A k (a + b) := by
  refine Submodule.span_induction (p := fun x _ => sym B (x * y) - sym B x * sym B y ∈ LowDeg A k (a + b))
    ?_ ?_ ?_ ?_ (mem_short B hx)
  · rintro _ ⟨v, hv, rfl⟩
    refine Submodule.span_induction
      (p := fun y _ => sym B (uword B v * y) - sym B (uword B v) * sym B y ∈ LowDeg A k (a + b))
      ?_ ?_ ?_ ?_ (mem_short B hy)
    · rintro _ ⟨w, hw, rfl⟩
      have hv' : v.length ≤ a := Nat.lt_succ_iff.1 hv
      have hw' : w.length ≤ b := Nat.lt_succ_iff.1 hw
      have h1 := sym_word B _ (v ++ w) rfl
      have h2 := sym_word B _ v rfl
      have h3 := sym_word B _ w rfl
      have h4 : sym B (uword B w) ∈ LowDeg A k (w.length + 1) := by
        have := Submodule.add_mem _ (LowDeg.mono (Nat.le_succ _) h3) (mon_mem (k := k) w)
        rwa [sub_add_cancel] at this
      have h5 := LowDeg.mul h2 h4
      have h6 := LowDeg.mul h3 (mon_mem (k := k) v)
      rw [uword_append, mon_append, List.length_append] at h1
      have e : sym B (uword B v * uword B w) - sym B (uword B v) * sym B (uword B w) =
          (sym B (uword B v * uword B w) - mon k v * mon k w) -
            (sym B (uword B v) - mon k v) * sym B (uword B w) - (sym B (uword B w) - mon k w) * mon k v := by ring
      rw [e]
      exact Submodule.sub_mem _ (Submodule.sub_mem _ (LowDeg.mono (by omega) h1) (LowDeg.mono (by omega) h5))
        (LowDeg.mono (by omega) h6)
    · simp
    · intro x y _ _ h h'
      have := Submodule.add_mem _ h h'
      convert this using 1
      rw [mul_add, map_add, map_add]; ring
    · intro c x _ h
      have := Submodule.smul_mem _ c h
      convert this using 1
      rw [mul_smul_comm, map_smul, map_smul, mul_smul_comm, smul_sub]
  · simp
  · intro x y _ _ h h'
    have := Submodule.add_mem _ h h'
    convert this using 1
    rw [add_mul, map_add, map_add]; ring
  · intro c x _ h
    have := Submodule.smul_mem _ c h
    convert this using 1
    rw [smul_mul_assoc, map_smul, map_smul, smul_mul_assoc, smul_sub]

omit [LinearOrder A] in
theorem mem_lowDeg_iff {p : MvPolynomial A k} {n : ℕ} : p ∈ LowDeg A k (n + 1) ↔ p.totalDegree ≤ n := by
  rw [totalDegree, Finset.sup_le_iff]
  exact forall₂_congr fun m _ => Nat.lt_succ_iff

theorem sym_one (B : Module.Basis A k L) : sym B 1 = 1 := by
  have := sym_sorted B ⟨[], List.isChain_nil⟩
  simpa [uword, mon] using this

/-- **The units of `U(L)` are scalars**, for a Lie algebra with a basis over a domain. -/
theorem exists_algebraMap_eq_of_mul_eq_one [IsDomain k] (B : Module.Basis A k L)
    {x y : UniversalEnvelopingAlgebra k L} (h : x * y = 1) : ∃ c : k, x = algebraMap k _ c := by
  have h1 : (1 : UniversalEnvelopingAlgebra k L) ≠ 0 := fun e => one_ne_zero (α := MvPolynomial A k) (by
    rw [← sym_one B, e, map_zero])
  have hx : sym B x ≠ 0 := fun e => h1 (by rw [← h, (sym B).map_eq_zero_iff.1 e, zero_mul])
  have hy : sym B y ≠ 0 := fun e => h1 (by rw [← h, (sym B).map_eq_zero_iff.1 e, mul_zero])
  have hm := sym_mul B (x := x) (y := y) (a := (sym B x).totalDegree) (b := (sym B y).totalDegree) (mem_lowDeg_iff.2 le_rfl) (mem_lowDeg_iff.2 le_rfl)
  have hd := totalDegree_mul_of_isDomain hx hy
  rw [h, sym_one] at hm
  have h0 : (sym B x).totalDegree = 0 := by
    by_contra hne
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero
      (show (sym B x).totalDegree + (sym B y).totalDegree ≠ 0 by omega)
    rw [hn] at hm hd
    have h2 : (1 : MvPolynomial A k) ∈ LowDeg A k (n + 1) := mem_lowDeg_iff.2 (by rw [totalDegree_one]; omega)
    have h3 := Submodule.sub_mem _ h2 hm
    rw [sub_sub_cancel] at h3
    have := mem_lowDeg_iff.1 h3
    omega
  refine ⟨(sym B x).coeff 0, (sym B).injective ?_⟩
  rw [Algebra.algebraMap_eq_smul_one, map_smul, sym_one, smul_eq_C_mul, mul_one]
  exact totalDegree_eq_zero_iff_eq_C.1 h0

end GroebnerShirshov.PBW
