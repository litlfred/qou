import BraidKnotOctonion.MurphyRestricted
import BraidKnotOctonion.MurphySimpleAnyRing
import BraidKnotOctonion.SchenstedPartitionShape
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.CharP.Basic

/-!
# The least `m` with `[m] = 0`, and the restricted partitions of `4`

Over a domain the least `m ≥ 1` with `[m] = 1 + q + ⋯ + q^{m-1} = 0` is the order of `q` when `q ≠ 1`, and
the characteristic when `q = 1`. For `[2] = 0` the restricted partitions of `4` are `(2,1,1)` and `(1⁴)`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyRestricted

open QOU.BraidKnot.RowWords QOU.BraidKnot.MurphyWords Finset

/-- `[m] = 0` exactly when `q ^ m = 1`, for `q ≠ 1` in a domain. -/
theorem qn_eq_zero_iff {K : Type*} [CommRing K] [IsDomain K] {q : K} (h1 : q ≠ 1) (m : ℕ) :
    qn q m = 0 ↔ q ^ m = 1 := by
  have h := geom_sum_mul q m
  rw [← sub_eq_zero (a := q ^ m), ← h, mul_eq_zero, or_iff_left (sub_ne_zero.2 h1)]; rfl

/-- For `q ≠ 1` the least `m ≥ 1` with `[m] = 0` is the order of `q`. -/
theorem least_order {K : Type*} [CommRing K] [IsDomain K] {q : K} (h1 : q ≠ 1) (e : ℕ) (he : 1 ≤ e) :
    (qn q e = 0 ∧ ∀ m, 1 ≤ m → m < e → qn q m ≠ 0) ↔ orderOf q = e := by
  simp only [ne_eq, qn_eq_zero_iff h1]
  rw [orderOf_eq_iff he]
  exact and_congr_right fun _ => ⟨fun h m a b => h m b a, fun h m a b => h m b a⟩

/-- For `q = 1` it is the characteristic, over every commutative ring. -/
theorem least_char {K : Type*} [CommRing K] (p : ℕ) [CharP K p] (hp : 0 < p) :
    qn (1 : K) p = 0 ∧ ∀ m, 1 ≤ m → m < p → qn (1 : K) m ≠ 0 := by
  have h : ∀ m, qn (1 : K) m = m := fun m => by simp [qn]
  refine ⟨by rw [h, CharP.cast_eq_zero], fun m h1 h2 h0 => ?_⟩
  rw [h, CharP.cast_eq_zero_iff K p] at h0
  exact absurd (Nat.le_of_dvd h1 h0) (not_le.2 h2)

/-- A weakly decreasing list of positive numbers with sum `4` has all differences below `2` exactly when it
is `2, 1, 1` or `1, 1, 1, 1`. -/
theorem sorted_four (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (hp : ∀ x ∈ l, 0 < x) (h4 : l.sum = 4) :
    (∀ j, l.getD j 0 - l.getD (j + 1) 0 < 2) ↔ l = [2, 1, 1] ∨ l = [1, 1, 1, 1] := by
  constructor
  · intro h
    have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
    rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨e, l⟩⟩⟩⟩⟩ <;>
      simp only [List.pairwise_cons, List.mem_cons, List.getD_cons_zero, List.getD_cons_succ, List.getD_nil,
        List.sum_cons, List.sum_nil, forall_eq_or_imp, List.cons.injEq, reduceCtorEq] at * <;> first
        | omega
        | (obtain ⟨p1, p2, p3, -⟩ := hp; clear h; simp only [and_true, and_false, or_false, false_or]; omega)
        | (obtain ⟨p1, p2, p3, p4, -⟩ := hp; clear h; simp only [and_true, and_false, or_false, false_or]; omega)
  · rintro (rfl | rfl) <;> intro j <;> rcases j with _ | _ | _ | _ | _ | j <;> simp

/-- The number `4` has five partitions. -/
theorem card_partition_four : Fintype.card (Nat.Partition 4) = 5 := by
  let S : Finset (Multiset ℕ) := {{4}, {3, 1}, {2, 2}, {2, 1, 1}, {1, 1, 1, 1}}
  have h : (univ : Finset (Nat.Partition 4)).image Nat.Partition.parts = S := by
    ext m
    simp only [mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨p, rfl⟩
      have hs : (p.parts.sort (· ≥ ·)).Pairwise (· ≥ ·) := Multiset.pairwise_sort _ _
      have hc : ((p.parts.sort (· ≥ ·) : List ℕ) : Multiset ℕ) = p.parts := Multiset.sort_eq _ _
      have hp : ∀ x ∈ p.parts.sort (· ≥ ·), 0 < x := fun x hx => p.parts_pos ((Multiset.mem_sort _).mp hx)
      have h4 : (p.parts.sort (· ≥ ·)).sum = 4 := by rw [← Multiset.sum_coe, hc, p.parts_sum]
      rw [← hc]
      revert hs hp h4
      generalize p.parts.sort (· ≥ ·) = l
      intro hs hp h4
      have : l = [4] ∨ l = [3, 1] ∨ l = [2, 2] ∨ l = [2, 1, 1] ∨ l = [1, 1, 1, 1] := by
        rcases l with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨e, l⟩⟩⟩⟩⟩ <;>
          simp only [List.pairwise_cons, List.mem_cons, List.sum_cons, List.sum_nil, forall_eq_or_imp,
            List.cons.injEq, reduceCtorEq] at * <;> first
            | omega
            | (obtain ⟨p1, -⟩ := hp; simp only [and_true, and_false, or_false, false_or]; omega)
            | (obtain ⟨p1, p2, -⟩ := hp; simp only [and_true, and_false, or_false, false_or]; omega)
            | (obtain ⟨p1, p2, p3, -⟩ := hp; simp only [and_true, and_false, or_false, false_or]; omega)
            | (obtain ⟨p1, p2, p3, p4, -⟩ := hp; simp only [and_true, and_false, or_false, false_or]; omega)
      rcases this with rfl | rfl | rfl | rfl | rfl <;> decide
    · intro hm
      have hS : ∀ m ∈ S, (∀ i ∈ m, 0 < i) ∧ m.sum = 4 := by decide
      exact ⟨⟨m, fun {i} hi => (hS m hm).1 i hi, (hS m hm).2⟩, rfl⟩
  rw [← card_univ, ← card_image_of_injective _ (fun p r h => Nat.Partition.ext h), h]
  decide

/-- The restricted partitions of `4` for `[2] = 0` are `(2,1,1)` and `(1,1,1,1)`. -/
theorem restricted_four {K : Type*} [CommRing K] {q : K} [Invertible q] [Nontrivial K]
    (h2 : qn q 2 = 0) (p : Nat.Partition 4) :
    Restricted (n := 3) q p ↔ p.parts = {2, 1, 1} ∨ p.parts = {1, 1, 1, 1} := by
  have hm : ∀ m, 1 ≤ m → m < 2 → qn q m ≠ 0 := fun m a b => by
    obtain rfl : m = 1 := by omega
    simp [qn]
  rw [restricted_iff (n := 3) p (by norm_num) h2 hm]
  have hs : (p.parts.sort (· ≥ ·)).Pairwise (· ≥ ·) := Multiset.pairwise_sort _ _
  have hr : rows (n := 3) p = p.parts.sort (· ≥ ·) :=
    YoungDiagram.rowLens_ofRowLens_eq_self (hw := hs.sortedGE) (fun x hx => p.parts_pos ((Multiset.mem_sort _).mp hx))
  have hc : ((p.parts.sort (· ≥ ·) : List ℕ) : Multiset ℕ) = p.parts := Multiset.sort_eq _ _
  rw [hr, sorted_four _ hs (fun x hx => p.parts_pos ((Multiset.mem_sort _).mp hx))
    (by rw [← Multiset.sum_coe, hc, p.parts_sum])]
  constructor
  · rintro (h | h) <;> rw [h] at hc <;> [left; right] <;> rw [← hc] <;> rfl
  · rintro (h | h) <;> [left; right] <;> refine List.Perm.eq_of_pairwise (le := (· ≥ ·))
      (fun a b _ _ x y => le_antisymm y x) hs (by simp) (Multiset.coe_eq_coe.1 (hc.trans (h.trans rfl)))

end QOU.BraidKnot.MurphyRestricted
