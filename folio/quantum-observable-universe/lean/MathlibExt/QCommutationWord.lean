import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.List.FinRange
import Mathlib.Data.List.Sort

/-!
# Moments of words in scalar-commuting letters

Let `x : ℕ × σ → A` be letters in an algebra `A` over a commutative ring `R`, where letters with
different first index commute up to a scalar: `x a * x p = c p a • (x p * x a)` for `p.1 < a.1`.
Then a word can be sorted by first index at the cost of one factor `c` for each inversion
(`prod_eq_sortFactor_smul`).

Let `φ : A →ₗ[R] R` be multiplicative on naturally ordered products, that is, products of blocks with
strictly increasing first indices. Then the value of `φ` on any word is the product of the inversion
factors and of the values on the blocks (`map_prod_eq`). For a word whose index pattern is a pair
partition `V` this gives one factor `φ (x w * x (V w))` for each pair (`map_ofFn_pair`), and a word in
which some index occurs once has value `0` when `φ` vanishes on letters (`map_ofFn_singleton`).

These are the algebraic steps in the proof of Theorems 2 and 3 of [blitvic2012-clt], after
Speicher.

-- Ref: [blitvic2012-clt] §3, proof of Theorem 3 (arXiv:1205.4003v1, pp. 9–11)
-/

namespace QCommutationWord

variable {R A σ : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The product of the inversion factors of a word. -/
def sortFactor (c : ℕ × σ → ℕ × σ → R) : List (ℕ × σ) → R
  | [] => 1
  | a :: l => (l.map fun p => if p.1 < a.1 then c p a else 1).prod * sortFactor c l

/-- The preorder "first index at most". -/
abbrev idxLe (a b : ℕ × σ) : Prop := a.1 ≤ b.1

instance : Std.Total (α := ℕ × σ) idxLe := ⟨fun a b => le_total a.1 b.1⟩
instance : IsTrans (ℕ × σ) idxLe := ⟨fun _ _ _ h h' => le_trans h h'⟩

variable {x : ℕ × σ → A} {c : ℕ × σ → ℕ × σ → R}

theorem mul_prod_orderedInsert (hx : ∀ a p, p.1 < a.1 → x a * x p = c p a • (x p * x a))
    (a : ℕ × σ) (l : List (ℕ × σ)) (hl : l.Pairwise idxLe) :
    x a * (l.map x).prod = (l.map fun p => if p.1 < a.1 then c p a else 1).prod •
      ((l.orderedInsert idxLe a).map x).prod := by
  induction l with
  | nil => simp
  | cons b l ih =>
    have hs := List.pairwise_cons.1 hl
    by_cases h : a.1 ≤ b.1
    · have h1 : ((b :: l).map fun p => if p.1 < a.1 then c p a else 1).prod = 1 := by
        refine List.prod_eq_one fun y hy => ?_
        obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hy
        rw [if_neg]
        rcases List.mem_cons.1 hp with rfl | hp
        · exact not_lt.2 h
        · exact not_lt.2 (h.trans (hs.1 p hp))
      rw [h1, one_smul, List.orderedInsert, if_pos h]
      simp only [List.map_cons, List.prod_cons]
    · have hb : b.1 < a.1 := not_le.1 h
      rw [List.orderedInsert, if_neg h, List.map_cons, List.prod_cons,
        List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, if_pos hb, ← mul_assoc,
        hx a b hb, smul_mul_assoc, mul_assoc, ih hs.2, mul_smul_comm, smul_smul]

/-- **A word equals its sorted form times its inversion factors.** -/
theorem prod_eq_sortFactor_smul (hx : ∀ a p, p.1 < a.1 → x a * x p = c p a • (x p * x a))
    (l : List (ℕ × σ)) :
    (l.map x).prod = sortFactor c l • ((l.insertionSort idxLe).map x).prod := by
  induction l with
  | nil => simp [sortFactor]
  | cons a l ih =>
    have hp : ((l.insertionSort idxLe).map fun p => if p.1 < a.1 then c p a else 1).prod
        = (l.map fun p => if p.1 < a.1 then c p a else 1).prod :=
      ((List.perm_insertionSort _ l).map _).prod_eq
    rw [show (a :: l).insertionSort idxLe = (l.insertionSort idxLe).orderedInsert idxLe a from rfl,
      List.map_cons, List.prod_cons, ih, mul_smul_comm,
      mul_prod_orderedInsert hx a _ (List.pairwise_insertionSort _ l), hp, smul_smul,
      sortFactor, mul_comm (sortFactor c l)]

theorem filter_orderedInsert (j : ℕ) (a : ℕ × σ) (l : List (ℕ × σ)) :
    (l.orderedInsert idxLe a).filter (fun p => p.1 = j) = (a :: l).filter (fun p => p.1 = j) := by
  induction l with
  | nil => rfl
  | cons b l ih =>
    by_cases h : a.1 ≤ b.1
    · rw [List.orderedInsert, if_pos h]
    · rw [List.orderedInsert, if_neg h, List.filter_cons, ih]
      by_cases hb : b.1 = j
      · have ha : a.1 ≠ j := by omega
        simp [hb, ha]
      · simp [List.filter_cons, hb]

/-- Sorting by first index is stable. -/
theorem filter_insertionSort (j : ℕ) (l : List (ℕ × σ)) :
    (l.insertionSort idxLe).filter (fun p => p.1 = j) = l.filter (fun p => p.1 = j) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [show (a :: l).insertionSort idxLe = (l.insertionSort idxLe).orderedInsert idxLe a from rfl,
      filter_orderedInsert, List.filter_cons, List.filter_cons, ih]

theorem sorted_eq_append (M : ℕ) (l : List (ℕ × σ)) (hl : l.Pairwise idxLe)
    (hM : ∀ p ∈ l, p.1 < M + 1) :
    l = l.filter (fun p => p.1 < M) ++ l.filter (fun p => p.1 = M) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hs := List.pairwise_cons.1 hl
    have hr := ih hs.2 fun p hp => hM p (List.mem_cons_of_mem _ hp)
    by_cases h : a.1 < M
    · have h' : a.1 ≠ M := by omega
      simp only [List.filter_cons, h, h', decide_true, decide_false, if_true, List.cons_append]
      simp only [Bool.false_eq_true, if_false]
      rw [← hr]
    · have h' : a.1 = M := by have := hM a List.mem_cons_self; omega
      have h0 : l.filter (fun p => p.1 < M) = [] := by
        refine List.filter_eq_nil_iff.2 fun p hp => ?_
        have : a.1 ≤ p.1 := hs.1 p hp
        simp; omega
      rw [h0, List.nil_append] at hr
      simp only [List.filter_cons, h', lt_irrefl, decide_false, decide_true, if_true, h0,
        Bool.false_eq_true, if_false, List.nil_append]
      rw [← hr]

theorem sorted_eq_flatMap (M : ℕ) (l : List (ℕ × σ)) (hl : l.Pairwise idxLe)
    (hM : ∀ p ∈ l, p.1 < M) :
    l = (List.range M).flatMap fun j => l.filter (fun p => p.1 = j) := by
  induction M generalizing l with
  | zero =>
    cases l with
    | nil => rfl
    | cons a l => exact absurd (hM a List.mem_cons_self) (Nat.not_lt_zero _)
  | succ M ih =>
    have h1 := ih (l.filter fun p => p.1 < M) (hl.filter _)
      fun p hp => by simpa using (List.mem_filter.1 hp).2
    rw [List.range_succ, List.flatMap_append, List.flatMap_singleton]
    conv_lhs => rw [sorted_eq_append M l hl hM, h1]
    congr 1
    refine List.flatMap_congr fun j hj => ?_
    rw [List.filter_filter]
    refine List.filter_congr fun p _ => ?_
    have := List.mem_range.1 hj
    by_cases h : p.1 = j <;> simp [h, this]

/-- `φ` is multiplicative on naturally ordered products: products of nonempty blocks of letters
with strictly increasing first indices. -/
def Factors (φ : A →ₗ[R] R) (x : ℕ × σ → A) : Prop :=
  ∀ blocks : List (ℕ × List σ), blocks.Pairwise (fun b b' => b.1 < b'.1) →
    (∀ b ∈ blocks, b.2 ≠ []) →
    φ (blocks.map fun b => (b.2.map fun s => x (b.1, s)).prod).prod
      = (blocks.map fun b => φ (b.2.map fun s => x (b.1, s)).prod).prod

omit [Ring A] in
theorem map_filter_snd (j : ℕ) (l : List (ℕ × σ)) :
    ((l.filter fun p => p.1 = j).map Prod.snd).map (fun s => x (j, s))
      = (l.filter fun p => p.1 = j).map x := by
  rw [List.map_map]
  refine List.map_congr_left fun p hp => ?_
  have : p.1 = j := by simpa using (List.mem_filter.1 hp).2
  show x (j, p.2) = x p
  rw [← this]

theorem prod_filter_ne_one {S : Type*} [Monoid S] (P : ℕ → Prop) [DecidablePred P] (f : ℕ → S)
    (l : List ℕ) (h : ∀ j ∈ l, ¬ P j → f j = 1) :
    ((l.filter P).map f).prod = (l.map f).prod := by
  induction l with
  | nil => rfl
  | cons j l ih =>
    have ih' := ih fun i hi => h i (List.mem_cons_of_mem _ hi)
    by_cases hj : P j
    · simp [hj, ih']
    · simp [hj, ih', h j List.mem_cons_self hj]

theorem map_prod_sorted {φ : A →ₗ[R] R} (h1 : φ 1 = 1) (hφ : Factors φ x) (M : ℕ)
    (l : List (ℕ × σ)) (hl : l.Pairwise idxLe) (hM : ∀ p ∈ l, p.1 < M) :
    φ (l.map x).prod
      = ((List.range M).map fun j => φ ((l.filter fun p => p.1 = j).map x).prod).prod := by
  let P : ℕ → Prop := fun j => (l.filter fun p => p.1 = j).isEmpty = false
  have key := hφ (((List.range M).filter P).map
      fun j => (j, (l.filter fun p => p.1 = j).map Prod.snd)) ?_ ?_
  · rw [List.map_map, List.map_map] at key
    simp only [Function.comp_def, map_filter_snd] at key
    have hz (j : ℕ) (hj : ¬ P j) : ((l.filter fun p => p.1 = j).map x).prod = 1 := by
      have h : (l.filter fun p => p.1 = j) = [] :=
        List.isEmpty_iff.1 (Bool.eq_true_of_not_eq_false hj)
      rw [h]; rfl
    rw [prod_filter_ne_one P _ _ fun j _ hj => hz j hj,
      prod_filter_ne_one P _ _ fun j _ hj => by rw [hz j hj, h1]] at key
    rw [← key]
    congr 1
    conv_lhs => rw [sorted_eq_flatMap M l hl hM]
    rw [List.map_flatMap, List.flatMap_def, List.prod_flatten, List.map_map]
    rfl
  · have : ((List.range M).filter P).Pairwise (· < ·) := (List.pairwise_lt_range (n := M)).filter _
    exact List.pairwise_map.2 this
  · intro b hb
    obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hb
    have : P j := by simpa using (List.mem_filter.1 hj).2
    intro e
    have h : (l.filter fun p => p.1 = j) = [] := List.map_eq_nil_iff.1 e
    change (l.filter fun p => p.1 = j).isEmpty = false at this
    rw [h] at this
    exact Bool.noConfusion this

/-- **The value of `φ` on a word**: the inversion factors times the values on the blocks. -/
theorem map_prod_eq {φ : A →ₗ[R] R} (hx : ∀ a p, p.1 < a.1 → x a * x p = c p a • (x p * x a))
    (h1 : φ 1 = 1) (hφ : Factors φ x) (M : ℕ) (l : List (ℕ × σ)) (hM : ∀ p ∈ l, p.1 < M) :
    φ (l.map x).prod = sortFactor c l *
      ((List.range M).map fun j => φ ((l.filter fun p => p.1 = j).map x).prod).prod := by
  rw [prod_eq_sortFactor_smul hx, map_smul, smul_eq_mul,
    map_prod_sorted h1 hφ M _ (List.pairwise_insertionSort _ l)
      fun p hp => hM p ((List.mem_insertionSort _).1 hp)]
  simp only [filter_insertionSort]

/-! ### Words indexed by `Fin m` -/

theorem sortFactor_ofFn (c : ℕ × σ → ℕ × σ → R) {m : ℕ} (f : Fin m → ℕ × σ) :
    sortFactor c (List.ofFn f)
      = ∏ k, ∏ l, if k < l ∧ (f l).1 < (f k).1 then c (f l) (f k) else 1 := by
  induction m with
  | zero => simp [sortFactor]
  | succ m ih =>
    rw [List.ofFn_succ, sortFactor, ih, Fin.prod_univ_succ, List.map_ofFn, List.prod_ofFn]
    congr 1
    · rw [Fin.prod_univ_succ]
      simp [Fin.succ_pos]
    · refine Finset.prod_congr rfl fun k _ => ?_
      rw [Fin.prod_univ_succ]
      simp [Fin.not_lt_zero, Fin.succ_lt_succ_iff]

theorem filter_ofFn {m : ℕ} (f : Fin m → ℕ × σ) (j : ℕ) :
    (List.ofFn f).filter (fun p => p.1 = j)
      = ((List.finRange m).filter fun k => (f k).1 = j).map f := by
  rw [List.ofFn_eq_map, List.filter_map]
  rfl

/-- If some index occurs exactly once and `φ` vanishes on letters, the word has value `0`. -/
theorem map_ofFn_singleton {φ : A →ₗ[R] R}
    (hx : ∀ a p, p.1 < a.1 → x a * x p = c p a • (x p * x a)) (h1 : φ 1 = 1) (hφ : Factors φ x)
    (h0 : ∀ a, φ (x a) = 0) {m : ℕ} (f : Fin m → ℕ × σ) (k : Fin m)
    (hk : ∀ l, (f l).1 = (f k).1 → l = k) : φ (List.ofFn fun k => x (f k)).prod = 0 := by
  have hM : ∀ p ∈ List.ofFn f, p.1 < (∑ k, (f k).1) + 1 := by
    intro p hp
    obtain ⟨l, rfl⟩ := (List.mem_ofFn' _ _).1 hp
    exact Nat.lt_succ_of_le (Finset.single_le_sum (f := fun k => (f k).1)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ l))
  have h := map_prod_eq hx h1 hφ _ (List.ofFn f) hM
  rw [List.map_ofFn] at h
  rw [show (List.ofFn fun k => x (f k)) = List.ofFn (x ∘ f) from rfl, h]
  refine mul_eq_zero_of_right _ (List.prod_eq_zero ?_)
  refine List.mem_map.2 ⟨(f k).1, List.mem_range.2 (hM _ ((List.mem_ofFn' _ _).2 ⟨k, rfl⟩)), ?_⟩
  have hs : (List.finRange m).filter (fun l => (f l).1 = (f k).1) = [k] := by
    refine List.Perm.eq_of_pairwise (le := (· < ·)) (fun a b _ _ h h' => (lt_asymm h h').elim)
      ((List.pairwise_lt_finRange m).filter _) (List.pairwise_singleton _ _) ?_
    refine (List.perm_ext_iff_of_nodup ((List.nodup_finRange m).filter _)
      (List.nodup_singleton _)).2 fun l => ?_
    simp only [List.mem_filter, List.mem_finRange, true_and, decide_eq_true_eq, List.mem_singleton]
    exact ⟨hk l, fun h => by rw [h]⟩
  rw [filter_ofFn, hs]
  simpa using h0 (f k)

/-- **The value on a word whose index pattern is a pair partition `V`.** -/
theorem map_ofFn_pair {φ : A →ₗ[R] R}
    (hx : ∀ a p, p.1 < a.1 → x a * x p = c p a • (x p * x a)) (h1 : φ 1 = 1) (hφ : Factors φ x)
    {m : ℕ} (f : Fin m → ℕ × σ) (V : Fin m → Fin m) (hV : ∀ k, V k ≠ k ∧ V (V k) = k)
    (hf : ∀ k l, (f l).1 = (f k).1 ↔ l = k ∨ l = V k) :
    φ (List.ofFn fun k => x (f k)).prod
      = (∏ k, ∏ l, if k < l ∧ (f l).1 < (f k).1 then c (f l) (f k) else 1) *
        ∏ w ∈ Finset.univ.filter (fun w => w < V w), φ (x (f w) * x (f (V w))) := by
  have hM : ∀ p ∈ List.ofFn f, p.1 < (∑ k, (f k).1) + 1 := by
    intro p hp
    obtain ⟨l, rfl⟩ := (List.mem_ofFn' _ _).1 hp
    exact Nat.lt_succ_of_le (Finset.single_le_sum (f := fun k => (f k).1)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ l))
  have h := map_prod_eq hx h1 hφ _ (List.ofFn f) hM
  rw [List.map_ofFn] at h
  rw [show (List.ofFn fun k => x (f k)) = List.ofFn (x ∘ f) from rfl, h, sortFactor_ofFn]
  congr 1
  set M := (∑ k, (f k).1) + 1
  rw [← List.prod_toFinset _ (List.nodup_range), List.toFinset_range]
  have hinj : ∀ w ∈ Finset.univ.filter (fun w => w < V w),
      ∀ w' ∈ Finset.univ.filter (fun w => w < V w), (f w).1 = (f w').1 → w = w' := by
    intro w hw w' hw' e
    rcases (hf w' w).1 e with h | h
    · exact h
    · have h3 := (Finset.mem_filter.1 hw).2
      have h4 := (Finset.mem_filter.1 hw').2
      rw [h, (hV w').2] at h3
      exact absurd h3 (lt_asymm h4)
  rw [← Finset.prod_subset (s₁ := (Finset.univ.filter fun w => w < V w).image fun w => (f w).1),
    Finset.prod_image hinj]
  · refine Finset.prod_congr rfl fun w hw => ?_
    have hw := (Finset.mem_filter.1 hw).2
    have hs : (List.finRange m).filter (fun l => (f l).1 = (f w).1) = [w, V w] := by
      refine List.Perm.eq_of_pairwise (le := (· < ·)) (fun a b _ _ h h' => (lt_asymm h h').elim)
        ((List.pairwise_lt_finRange m).filter _) (by simpa using hw) ?_
      refine (List.perm_ext_iff_of_nodup ((List.nodup_finRange m).filter _)
        (by simpa using hw.ne)).2 fun l => ?_
      simp only [List.mem_filter, List.mem_finRange, true_and, decide_eq_true_eq, List.mem_cons,
        List.not_mem_nil, or_false]
      exact hf w l
    rw [filter_ofFn, hs]
    simp
  · intro j hj
    obtain ⟨w, -, rfl⟩ := Finset.mem_image.1 hj
    exact Finset.mem_range.2 (hM _ ((List.mem_ofFn' _ _).2 ⟨w, rfl⟩))
  · intro j _ hj
    have : (List.ofFn f).filter (fun p => p.1 = j) = [] := by
      refine List.filter_eq_nil_iff.2 fun p hp => ?_
      obtain ⟨l, rfl⟩ := (List.mem_ofFn' _ _).1 hp
      intro e
      have e : (f l).1 = j := by simpa using e
      refine hj (Finset.mem_image.2 ?_)
      rcases lt_or_gt_of_ne (hV l).1 with h | h
      · refine ⟨V l, Finset.mem_filter.2 ⟨Finset.mem_univ _, by rwa [(hV l).2]⟩, ?_⟩
        exact ((hf l (V l)).2 (Or.inr rfl)).trans e
      · exact ⟨l, Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩, e⟩
    rw [this]
    simpa using h1

end QCommutationWord
