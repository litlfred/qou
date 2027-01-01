import Mathlib.Algebra.Group.UniqueProds.Basic
import Mathlib.Algebra.MonoidAlgebra.NoZeroDivisors
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Tactic

/-!
# Even and odd weights of an exterior algebra

Let `w a`, for `a` in a finite set `α` with `N` elements, be elements of an additive commutative group `G`. The exterior
algebra on vectors of weight `w a` has one basis vector for each subset `s`, of weight `wt w s = ∑_{a ∈ s} w a`. Write
`evens w` and `odds w` for the multisets of the weights of the subsets with an even and with an odd number of elements. The
weights of a dual are the negatives.

* `wt_compl`: the complement of `s` has weight `∑ w - wt w s`.
* `neg_evens_add_of_odd`, `neg_evens_add_of_even`, `neg_odds_add_of_even`: for `N` odd the dual of the even part is the odd
  part shifted by `-∑ w`. For `N` even the dual of each part is the same part shifted by `-∑ w`. No hypothesis on `G`.
* `neg_evens_eq_odds_iff`: **the even part is dual to the odd part exactly if `N` is odd and `∑ w = 0`.** Here `G` is torsion-free
  with unique sums (for example `ℤⁿ`), and no `w a` is zero.
* `neg_evens_eq_evens_iff`, `neg_odds_eq_odds_iff`: for `N` even each part is dual to itself exactly if `∑ w = 0`.

If some `w a` is zero, the even and the odd part have the same weights, whatever `N` is, so that hypothesis cannot be dropped.

Reference: N. Bourbaki, *Algebra I*, Chapter III, §7.
-/

set_option autoImplicit false

namespace MathlibExt.ExteriorWeights

open Finset

variable {α G : Type*} [Fintype α] [DecidableEq α] [AddCommGroup G] (w : α → G)

/-- The weight of a subset. -/
def wt (s : Finset α) : G := ∑ a ∈ s, w a

/-- The weights of the subsets with an even number of elements. -/
def evens : Multiset G := (univ.filter fun s : Finset α => Even s.card).val.map (wt w)

/-- The weights of the subsets with an odd number of elements. -/
def odds : Multiset G := (univ.filter fun s : Finset α => Odd s.card).val.map (wt w)

theorem wt_compl (s : Finset α) : wt w sᶜ = ∑ a, w a - wt w s := by
  rw [eq_sub_iff_add_eq, wt, wt, add_comm, sum_add_sum_compl]

/-- The complement matches the subsets with property `P` to those with property `Q`. -/
theorem map_compl {P Q : Finset α → Prop} [DecidablePred P] [DecidablePred Q] (h : ∀ s, P s ↔ Q sᶜ) :
    (((univ.filter P).val.map (wt w)).map fun g => -g + ∑ a, w a) = (univ.filter Q).val.map (wt w) := by
  have e : univ.filter Q = (univ.filter P).map (⟨compl, compl_injective⟩ : Finset α ↪ Finset α) := by
    ext s
    simp only [mem_filter, mem_univ, true_and, mem_map, Function.Embedding.coeFn_mk]
    constructor
    · intro hs
      exact ⟨sᶜ, (h _).2 (by rwa [compl_compl]), compl_compl s⟩
    · rintro ⟨t, ht, rfl⟩
      exact (h t).1 ht
  rw [e, map_val, Multiset.map_map, Multiset.map_map]
  refine Multiset.map_congr rfl fun s _ => ?_
  change -wt w s + _ = wt w sᶜ
  rw [wt_compl]; abel

theorem card_compl_add (s : Finset α) : sᶜ.card + s.card = Fintype.card α := by
  rw [add_comm]; exact card_add_card_compl s

theorem neg_evens_add_of_odd (hN : Odd (Fintype.card α)) :
    ((evens w).map fun g => -g + ∑ a, w a) = odds w :=
  map_compl w fun s => by
    rw [← card_compl_add s] at hN
    constructor
    · intro h; by_contra h'; rw [Nat.not_odd_iff_even] at h'; exact Nat.not_even_iff_odd.2 hN (h'.add h)
    · intro h; by_contra h'; rw [Nat.not_even_iff_odd] at h'; exact Nat.not_even_iff_odd.2 hN (h.add_odd h')

theorem neg_evens_add_of_even (hN : Even (Fintype.card α)) :
    ((evens w).map fun g => -g + ∑ a, w a) = evens w :=
  map_compl w fun s => by
    rw [← card_compl_add s, Nat.even_add] at hN
    exact hN.symm

theorem neg_odds_add_of_even (hN : Even (Fintype.card α)) :
    ((odds w).map fun g => -g + ∑ a, w a) = odds w :=
  map_compl w fun s => by
    rw [← card_compl_add s, Nat.even_add] at hN
    rw [← Nat.not_even_iff_odd, ← Nat.not_even_iff_odd, hN]

omit [DecidableEq α] in
theorem zero_mem_evens : (0 : G) ∈ evens w :=
  Multiset.mem_map.2 ⟨∅, mem_filter.2 ⟨mem_univ _, by simp⟩, sum_empty⟩

/-- A finite multiset that a shift does not change is empty, or the shift is zero. -/
theorem shift_eq_zero [IsAddTorsionFree G] {M : Multiset G} (hM : M ≠ 0) {g : G} (h : M.map (· + g) = M) : g = 0 := by
  have h1 := congrArg Multiset.sum h
  rw [Multiset.sum_map_add, Multiset.map_id', Multiset.map_const', Multiset.sum_replicate, add_eq_left] at h1
  exact (nsmul_eq_zero_iff_right (by rwa [Ne, Multiset.card_eq_zero])).1 h1

theorem map_neg_add (M : Multiset G) (g : G) : (M.map fun a => -a + g) = (M.map Neg.neg).map (· + g) := by
  rw [Multiset.map_map]; rfl

omit [DecidableEq α] in
theorem evens_ne_zero : evens w ≠ 0 := fun h => by
  have := zero_mem_evens w
  rw [h] at this
  exact Multiset.notMem_zero _ this

omit [DecidableEq α] in
theorem odds_ne_zero [Nonempty α] : odds w ≠ 0 := fun h => by
  obtain ⟨a⟩ := ‹Nonempty α›
  have : wt w {a} ∈ odds w := Multiset.mem_map.2 ⟨{a}, mem_filter.2 ⟨mem_univ _, by simp⟩, rfl⟩
  rw [h] at this
  exact Multiset.notMem_zero _ this

/-- **For `N` even, the even part is dual to itself exactly if the weights add to zero.** -/
theorem neg_evens_eq_evens_iff [IsAddTorsionFree G] (hN : Even (Fintype.card α)) :
    (evens w).map Neg.neg = evens w ↔ ∑ a, w a = 0 := by
  have h := neg_evens_add_of_even w hN
  rw [map_neg_add] at h
  constructor
  · intro e; rw [e] at h; exact shift_eq_zero (evens_ne_zero w) h
  · intro e; rwa [e, Multiset.map_congr rfl fun a _ => add_zero a, Multiset.map_id'] at h

/-- **For `N` even, the odd part is dual to itself exactly if the weights add to zero.** -/
theorem neg_odds_eq_odds_iff [IsAddTorsionFree G] [Nonempty α] (hN : Even (Fintype.card α)) :
    (odds w).map Neg.neg = odds w ↔ ∑ a, w a = 0 := by
  have h := neg_odds_add_of_even w hN
  rw [map_neg_add] at h
  constructor
  · intro e; rw [e] at h; exact shift_eq_zero (odds_ne_zero w) h
  · intro e; rwa [e, Multiset.map_congr rfl fun a _ => add_zero a, Multiset.map_id'] at h

/-- The sum of a multiset of weights in the group ring. -/
noncomputable def ch (M : Multiset G) : AddMonoidAlgebra ℤ G := (M.map fun g => AddMonoidAlgebra.single g 1).sum

theorem prod_one_sub :
    ∏ a, (1 - AddMonoidAlgebra.single (w a) (1 : ℤ)) = ch (evens w) - ch (odds w) := by
  have h1 : ∀ s : Finset α, ∏ a ∈ s, -AddMonoidAlgebra.single (w a) (1 : ℤ) =
      (-1) ^ s.card * AddMonoidAlgebra.single (wt w s) 1 := fun s => by
    rw [prod_neg, wt]
    congr 1
    induction s using Finset.induction_on with
    | empty => simp [AddMonoidAlgebra.one_def]
    | insert a s ha ih => rw [prod_insert ha, sum_insert ha, ih, AddMonoidAlgebra.single_mul_single, one_mul]
  have h2 : ∀ P : Finset α → Prop, ∀ [DecidablePred P], ch ((univ.filter P).val.map (wt w)) =
      ∑ s ∈ univ.filter P, AddMonoidAlgebra.single (wt w s) (1 : ℤ) := fun P _ => by
    rw [ch, Multiset.map_map]; rfl
  simp only [sub_eq_add_neg]
  rw [prod_one_add, powerset_univ, sum_congr rfl fun s _ => h1 s, evens, odds, h2, h2,
    ← sum_filter_add_sum_filter_not univ (fun s : Finset α => Even s.card)]
  congr 1
  · exact sum_congr rfl fun s hs => by rw [(mem_filter.1 hs).2.neg_one_pow, one_mul]
  · rw [← sum_neg_distrib]
    simp only [Nat.not_even_iff_odd]
    exact sum_congr rfl fun s hs => by rw [(mem_filter.1 hs).2.neg_one_pow, neg_one_mul]

/-- If no weight is zero, the even and the odd part have different weights. -/
theorem evens_ne_odds [UniqueSums G] (hw : ∀ a, w a ≠ 0) : evens w ≠ odds w := fun h => by
  have h1 := prod_one_sub w
  rw [h, sub_self, prod_eq_zero_iff] at h1
  obtain ⟨a, -, ha⟩ := h1
  rw [sub_eq_zero, AddMonoidAlgebra.one_def] at ha
  have := congrArg (fun f : AddMonoidAlgebra ℤ G => f.coeff 0) ha
  simp [hw a] at this

/-- **The even part is dual to the odd part exactly if `N` is odd and the weights add to zero.** -/
theorem neg_evens_eq_odds_iff [IsAddTorsionFree G] [UniqueSums G] (hw : ∀ a, w a ≠ 0) :
    (evens w).map Neg.neg = odds w ↔ Odd (Fintype.card α) ∧ ∑ a, w a = 0 := by
  constructor
  · intro e
    rcases Nat.even_or_odd (Fintype.card α) with hN | hN
    · exfalso
      have h1 := neg_evens_add_of_even w hN
      have h2 := neg_odds_add_of_even w hN
      have e' : (odds w).map Neg.neg = evens w := by
        rw [← e, Multiset.map_map]
        exact (Multiset.map_congr rfl fun a _ => neg_neg a).trans (Multiset.map_id' _)
      rw [map_neg_add, e] at h1
      rw [map_neg_add, e'] at h2
      have h3 : (evens w).map (· + (∑ a, w a + ∑ a, w a)) = evens w := by
        conv_rhs => rw [← h1, ← h2, Multiset.map_map]
        exact Multiset.map_congr rfl fun a _ => (add_assoc _ _ _).symm
      have h4 := shift_eq_zero (evens_ne_zero w) h3
      have h5 : ∑ a, w a = 0 := by
        rw [← two_nsmul] at h4
        exact (nsmul_eq_zero_iff_right two_ne_zero).1 h4
      refine evens_ne_odds w hw ?_
      rw [← h1, h5]
      exact (Multiset.map_congr rfl fun a _ => add_zero a).trans (Multiset.map_id' _)
    · refine ⟨hN, ?_⟩
      have h := neg_evens_add_of_odd w hN
      rw [map_neg_add, e] at h
      refine shift_eq_zero (M := odds w) (fun h0 => evens_ne_zero w ?_) h
      rw [h0, Multiset.map_eq_zero] at e
      exact e
  · rintro ⟨hN, hs⟩
    have h := neg_evens_add_of_odd w hN
    rwa [map_neg_add, hs, Multiset.map_congr rfl fun a _ => add_zero a, Multiset.map_id'] at h

end MathlibExt.ExteriorWeights
