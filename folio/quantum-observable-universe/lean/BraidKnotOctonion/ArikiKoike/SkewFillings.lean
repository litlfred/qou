import BraidKnotOctonion.ArikiKoike.Boxes
import Mathlib.Data.Fintype.List
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Standard fillings of a skew shape, cut into pieces

A standard filling of the skew shape `t / s` is written as the list of its boxes in the order of their
entries: each box of `t` that is not in `s` occurs once, and the box above and the box to the left of a box
are in `s` or occur before it (`Good`, `fillings`). `Good.isLowerSet`: then `t` is a shape if `s` is.

`sum_fillings_cut`: cut the standard fillings of `t / s` into pieces of given sizes. A sum over the fillings
of a product of functions of the pieces is the sum over the chains of shapes from `s` to `t` with these
sizes of the product of the sums over the fillings of the steps.
-/

set_option autoImplicit false

namespace ArikiKoike

variable {ι : Type*} [DecidableEq ι]

/-- In the list, every box comes after the box above it and the box to its left, if these are not in
`s`. -/
def Good (s : Finset (Box ι)) : List (Box ι) → Prop
  | [] => True
  | b :: l => ((0 < b.row → ⟨b.comp, b.row - 1, b.col⟩ ∈ s) ∧
      (0 < b.col → ⟨b.comp, b.row, b.col - 1⟩ ∈ s)) ∧ Good (insert b s) l

instance decidableGood : ∀ (s : Finset (Box ι)) (l : List (Box ι)), Decidable (Good s l)
  | _, [] => inferInstanceAs (Decidable True)
  | s, b :: l => @instDecidableAnd _ _ _ (decidableGood (insert b s) l)

theorem good_append (s : Finset (Box ι)) (l l' : List (Box ι)) :
    Good s (l ++ l') ↔ Good s l ∧ Good (s ∪ l.toFinset) l' := by
  induction l generalizing s with
  | nil => simp [Good]
  | cons b l ih =>
    rw [List.cons_append, Good, Good, ih, ← and_assoc, List.toFinset_cons, Finset.insert_union,
      Finset.union_insert]

omit [DecidableEq ι] in
/-- A set of boxes is a shape if it contains the box above and the box to the left of each box. -/
theorem isLowerSet_of_neighbours {s : Finset (Box ι)}
    (h : ∀ b ∈ s, (0 < b.row → ⟨b.comp, b.row - 1, b.col⟩ ∈ s) ∧
      (0 < b.col → ⟨b.comp, b.row, b.col - 1⟩ ∈ s)) : IsLowerSet (s : Set (Box ι)) := by
  suffices H : ∀ N : ℕ, ∀ a b : Box ι, b ≤ a → a ∈ s → a.row - b.row + (a.col - b.col) = N → b ∈ s from
    fun a b hba ha => H _ a b hba ha rfl
  intro N
  induction N with
  | zero =>
    rintro a b ⟨hc, hr, hl⟩ ha hN
    rwa [show b = a from Box.ext hc (by omega) (by omega)]
  | succ N ih =>
    rintro a b ⟨hc, hr, hl⟩ ha hN
    by_cases h1 : b.row < a.row
    · exact ih ⟨a.comp, a.row - 1, a.col⟩ b ⟨hc, by dsimp; omega, hl⟩ ((h a ha).1 (by omega))
        (by dsimp; omega)
    · exact ih ⟨a.comp, a.row, a.col - 1⟩ b ⟨hc, hr, by dsimp; omega⟩ ((h a ha).2 (by omega))
        (by dsimp; omega)

theorem good_iff (s : Finset (Box ι)) (l : List (Box ι)) :
    Good s l ↔ ∀ (k : ℕ) (hk : k < l.length),
      (0 < l[k].row → ⟨l[k].comp, l[k].row - 1, l[k].col⟩ ∈ s ∨
        ∃ (j : ℕ) (hj : j < k), l[j] = ⟨l[k].comp, l[k].row - 1, l[k].col⟩) ∧
      (0 < l[k].col → ⟨l[k].comp, l[k].row, l[k].col - 1⟩ ∈ s ∨
        ∃ (j : ℕ) (hj : j < k), l[j] = ⟨l[k].comp, l[k].row, l[k].col - 1⟩) := by
  induction l generalizing s with
  | nil => simp [Good]
  | cons a l ih =>
    have key : ∀ (k : ℕ) (hk : k < l.length) (b : Box ι),
        (b ∈ insert a s ∨ ∃ (j : ℕ) (hj : j < k), l[j] = b) ↔
          b ∈ s ∨ ∃ (j : ℕ) (hj : j < k + 1), (a :: l)[j]'(by simp; omega) = b := by
      intro k hk b
      rw [Finset.mem_insert]
      constructor
      · rintro ((rfl | h) | ⟨j, hj, e⟩)
        · exact Or.inr ⟨0, Nat.succ_pos k, rfl⟩
        · exact Or.inl h
        · exact Or.inr ⟨j + 1, Nat.succ_lt_succ hj, e⟩
      · rintro (h | ⟨j, hj, e⟩)
        · exact Or.inl (Or.inr h)
        · cases j with
          | zero => exact Or.inl (Or.inl e.symm)
          | succ j => exact Or.inr ⟨j, by omega, e⟩
    rw [Good, ih]
    constructor
    · rintro ⟨h1, h2⟩ k hk
      cases k with
      | zero => exact ⟨fun h => Or.inl (h1.1 h), fun h => Or.inl (h1.2 h)⟩
      | succ k =>
        have hk' : k < l.length := by simpa using hk
        exact ⟨fun h => (key k hk' _).1 ((h2 k hk').1 h), fun h => (key k hk' _).1 ((h2 k hk').2 h)⟩
    · intro h
      refine ⟨⟨fun h0 => ?_, fun h0 => ?_⟩, fun k hk => ?_⟩
      · exact ((h 0 (Nat.succ_pos _)).1 h0).resolve_right fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero j)
      · exact ((h 0 (Nat.succ_pos _)).2 h0).resolve_right fun ⟨j, hj, _⟩ => absurd hj (Nat.not_lt_zero j)
      · have h' := h (k + 1) (by simpa using hk)
        exact ⟨fun h0 => (key k hk _).2 (h'.1 h0), fun h0 => (key k hk _).2 (h'.2 h0)⟩

/-- Adding the boxes of a standard filling to a shape gives a shape. -/
theorem Good.isLowerSet {s : Finset (Box ι)} {l : List (Box ι)} (h : Good s l)
    (hs : IsLowerSet (s : Set (Box ι))) :
    IsLowerSet ((s ∪ l.toFinset : Finset (Box ι)) : Set (Box ι)) := by
  induction l generalizing s with
  | nil => simpa using hs
  | cons b l ih =>
    rw [List.toFinset_cons, Finset.union_insert, ← Finset.insert_union]
    refine ih h.2 (isLowerSet_of_neighbours fun x hx => ?_)
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact ⟨fun h0 => Finset.mem_insert_of_mem (h.1.1 h0),
        fun h0 => Finset.mem_insert_of_mem (h.1.2 h0)⟩
    · exact ⟨fun _ => Finset.mem_insert_of_mem 
        (@hs x ⟨x.comp, x.row - 1, x.col⟩ ⟨rfl, Nat.sub_le _ _, le_rfl⟩ hx),
        fun _ => Finset.mem_insert_of_mem 
          (@hs x ⟨x.comp, x.row, x.col - 1⟩ ⟨rfl, le_rfl, Nat.sub_le _ _⟩ hx)⟩

/-- The standard fillings of `t / s`. -/
def fillings (s t : Finset (Box ι)) : Finset (List (Box ι)) :=
  (t \ s).val.lists.toFinset.filter (Good s)

theorem mem_fillings {s t : Finset (Box ι)} {l : List (Box ι)} :
    l ∈ fillings s t ↔ l.Nodup ∧ l.toFinset = t \ s ∧ Good s l := by
  rw [fillings, Finset.mem_filter, Multiset.mem_toFinset, Multiset.mem_lists_iff, ← and_assoc]
  refine and_congr_left fun _ => ⟨fun h => ?_, fun h => ?_⟩
  · have h1 : l.Nodup := by
      have := (t \ s).nodup
      rw [h] at this
      exact Multiset.coe_nodup.1 this
    refine ⟨h1, Finset.val_injective ?_⟩
    rw [h, List.toFinset_val, h1.dedup]
    rfl
  · rw [← h.2, List.toFinset_val, h.1.dedup]
    rfl

theorem length_of_mem_fillings {s t : Finset (Box ι)} {l : List (Box ι)} (h : l ∈ fillings s t) :
    l.length = (t \ s).card := by
  obtain ⟨h1, h2, -⟩ := mem_fillings.1 h
  rw [← h2, List.toFinset_card_of_nodup h1]

/-- If the skew shape `t / s` has a standard filling and `s` is a shape, then `t` is a shape. -/
theorem isLowerSet_of_mem_fillings {s t : Finset (Box ι)} {l : List (Box ι)} (h : l ∈ fillings s t)
    (hst : s ⊆ t) (hs : IsLowerSet (s : Set (Box ι))) : IsLowerSet (t : Set (Box ι)) := by
  obtain ⟨-, h2, h3⟩ := mem_fillings.1 h
  have := h3.isLowerSet hs
  rwa [h2, Finset.union_sdiff_of_subset hst] at this

variable {R : Type*} [CommRing R]

/-- **Cutting a standard filling after `a` boxes.** -/
theorem sum_fillings_append {s t : Finset (Box ι)} (hst : s ⊆ t) {a : ℕ} (ha : a ≤ (t \ s).card)
    (F : List (Box ι) → List (Box ι) → R) :
    ∑ l ∈ fillings s t, F (l.take a) (l.drop a) =
      ∑ v ∈ t.powerset with s ⊆ v ∧ (v \ s).card = a,
        ∑ l ∈ fillings s v, ∑ l' ∈ fillings v t, F l l' := by
  simp_rw [← Finset.sum_product' (f := F)]
  rw [Finset.sum_sigma']
  refine Finset.sum_bij' (fun l _ => ⟨s ∪ (l.take a).toFinset, l.take a, l.drop a⟩)
    (fun x _ => x.2.1 ++ x.2.2) (fun l hl => ?_) (fun x hx => ?_) (fun l _ => List.take_append_drop _ _)
    (fun x hx => ?_) (fun l _ => rfl)
  · obtain ⟨h1, h2, h3⟩ := mem_fillings.1 hl
    have hlen := length_of_mem_fillings hl
    rw [← List.take_append_drop a l] at h1 h2 h3
    rw [good_append] at h3
    obtain ⟨n1, n2, n3⟩ := List.nodup_append'.1 h1
    rw [List.toFinset_append] at h2
    have hd : Disjoint s (l.take a).toFinset := Finset.disjoint_right.2 fun b hb =>
      (Finset.mem_sdiff.1 (h2 ▸ Finset.mem_union_left _ hb)).2
    have e1 : (s ∪ (l.take a).toFinset) \ s = (l.take a).toFinset :=
      Finset.union_sdiff_cancel_left hd
    refine Finset.mem_sigma.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.union_subset hst
      fun b hb => (Finset.mem_sdiff.1 (h2 ▸ Finset.mem_union_left _ hb)).1),
      Finset.subset_union_left, ?_⟩, Finset.mem_product.2 ⟨mem_fillings.2 ⟨n1, e1.symm, h3.1⟩,
      mem_fillings.2 ⟨n2, ?_, h3.2⟩⟩⟩
    · rw [e1, List.toFinset_card_of_nodup n1, List.length_take, hlen, min_eq_left ha]
    · ext b
      have h4 := Finset.ext_iff.1 h2 b
      have h5 := @n3 b
      simp only [Finset.mem_union, List.mem_toFinset, Finset.mem_sdiff] at h4 ⊢
      tauto
  · obtain ⟨v, l, l'⟩ := x
    simp only [Finset.mem_sigma, Finset.mem_filter, Finset.mem_powerset, Finset.mem_product] at hx
    obtain ⟨⟨hvt, hsv, -⟩, hl, hl'⟩ := hx
    obtain ⟨n1, e1, g1⟩ := mem_fillings.1 hl
    obtain ⟨n2, e2, g2⟩ := mem_fillings.1 hl'
    refine mem_fillings.2 ⟨List.nodup_append'.2 ⟨n1, n2, fun b hb hb' => ?_⟩, ?_,
      (good_append _ _ _).2 ⟨g1, by rwa [e1, Finset.union_sdiff_of_subset hsv]⟩⟩
    · exact (Finset.mem_sdiff.1 (e2 ▸ List.mem_toFinset.2 hb')).2
        (Finset.mem_sdiff.1 (e1 ▸ List.mem_toFinset.2 hb)).1
    · rw [List.toFinset_append, e1, e2, Finset.union_comm, Finset.sdiff_union_sdiff_cancel hvt hsv]
  · obtain ⟨v, l, l'⟩ := x
    simp only [Finset.mem_sigma, Finset.mem_filter, Finset.mem_powerset, Finset.mem_product] at hx
    obtain ⟨⟨hvt, hsv, hc⟩, hl, hl'⟩ := hx
    have hlen : l.length = a := (length_of_mem_fillings hl).trans hc
    have e : s ∪ l.toFinset = v := by
      rw [(mem_fillings.1 hl).2.1, Finset.union_sdiff_of_subset hsv]
    simp only [List.take_left' hlen, List.drop_left' hlen, e]

/-- The product of functions `W j` of the pieces of a list, with `a j` entries in the piece `j`. -/
def cutProd : {m : ℕ} → (Fin m → ℕ) → (Fin m → List (Box ι) → R) → List (Box ι) → R
  | 0, _, _, _ => 1
  | _ + 1, a, W, l => W 0 (l.take (a 0)) * cutProd (fun j => a j.succ) (fun j => W j.succ) (l.drop (a 0))

/-- The chains `s = v 0 ⊆ v 1 ⊆ … ⊆ v m = t` with `a j` boxes in `v (j + 1)` that are not in `v j`. -/
def chains (s t : Finset (Box ι)) {m : ℕ} (a : Fin m → ℕ) : Finset (Fin (m + 1) → Finset (Box ι)) :=
  (Fintype.piFinset fun _ => t.powerset).filter fun v => v 0 = s ∧ v (Fin.last m) = t ∧
    ∀ j : Fin m, v j.castSucc ⊆ v j.succ ∧ (v j.succ \ v j.castSucc).card = a j

theorem mem_chains {s t : Finset (Box ι)} {m : ℕ} {a : Fin m → ℕ} {v : Fin (m + 1) → Finset (Box ι)} :
    v ∈ chains s t a ↔ (∀ j, v j ⊆ t) ∧ v 0 = s ∧ v (Fin.last m) = t ∧
      ∀ j : Fin m, v j.castSucc ⊆ v j.succ ∧ (v j.succ \ v j.castSucc).card = a j := by
  simp [chains]

/-- The first step of a chain. -/
theorem sum_chains_succ {s t : Finset (Box ι)} (hst : s ⊆ t) {m : ℕ} (a : Fin (m + 1) → ℕ)
    (F : (Fin (m + 2) → Finset (Box ι)) → R) :
    ∑ v ∈ chains s t a, F v = ∑ x ∈ t.powerset with s ⊆ x ∧ (x \ s).card = a 0,
      ∑ v ∈ chains x t fun j => a j.succ, F (Fin.cons s v) := by
  rw [Finset.sum_sigma']
  refine Finset.sum_bij' (fun v _ => ⟨v 1, Fin.tail v⟩) (fun x _ => Fin.cons s x.2)
    (fun v hv => ?_) (fun x hx => ?_) (fun v hv => ?_) (fun x hx => ?_) (fun v hv => ?_)
  · obtain ⟨h1, h2, h3, h4⟩ := mem_chains.1 hv
    refine Finset.mem_sigma.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (h1 1), ?_⟩,
      mem_chains.2 ⟨fun j => h1 j.succ, rfl, h3, fun j => ?_⟩⟩
    · have := h4 0
      rwa [Fin.castSucc_zero, h2] at this
    · have := h4 j.succ
      rwa [Fin.castSucc_succ] at this
  · obtain ⟨x, v⟩ := x
    simp only [Finset.mem_sigma, Finset.mem_filter, Finset.mem_powerset] at hx
    obtain ⟨⟨hxt, hsx, hc⟩, hv⟩ := hx
    obtain ⟨h1, h2, h3, h4⟩ := mem_chains.1 hv
    refine mem_chains.2 ⟨fun j => ?_, rfl, h3, fun j => ?_⟩
    · refine Fin.cases hst (fun j => ?_) j
      exact h1 j
    · refine Fin.cases ?_ (fun j => ?_) j
      · change s ⊆ v 0 ∧ (v 0 \ s).card = a 0
        rw [h2]; exact ⟨hsx, hc⟩
      · exact h4 j
  · have := (mem_chains.1 hv).2.1
    subst this
    exact Fin.cons_self_tail v
  · obtain ⟨x, v⟩ := x
    simp only [Finset.mem_sigma] at hx
    have := (mem_chains.1 hx.2).2.1
    subst this
    rfl
  · have := (mem_chains.1 hv).2.1
    subst this
    exact congrArg F (Fin.cons_self_tail v).symm

/-- **Cutting a standard filling into pieces of given sizes.** -/
theorem sum_fillings_cut {m : ℕ} (a : Fin m → ℕ) (W : Fin m → List (Box ι) → R) :
    ∀ {s t : Finset (Box ι)}, s ⊆ t → ∑ j, a j = (t \ s).card →
      ∑ l ∈ fillings s t, cutProd a W l =
        ∑ v ∈ chains s t a, ∏ j, ∑ l ∈ fillings (v j.castSucc) (v j.succ), W j l := by
  induction m with
  | zero =>
    intro s t hst h
    have e : s = t := hst.antisymm (Finset.sdiff_eq_empty_iff_subset.1 (Finset.card_eq_zero.1 (by simpa using h.symm)))
    subst e
    have h1 : fillings s s = {[]} := by
      ext l
      rw [mem_fillings, Finset.sdiff_self, List.toFinset_eq_empty_iff, Finset.mem_singleton]
      refine ⟨fun h => h.2.1, ?_⟩
      rintro rfl
      exact ⟨List.nodup_nil, rfl, trivial⟩
    have h2 : chains s s a = {fun _ => s} := by
      ext v
      rw [mem_chains, Finset.mem_singleton]
      refine ⟨fun h => funext fun j => ?_, ?_⟩
      · rw [Fin.fin_one_eq_zero j, h.2.1]
      · rintro rfl
        exact ⟨fun _ => subset_rfl, rfl, rfl, fun j => j.elim0⟩
    simp [h1, h2, cutProd]
  | succ m ih =>
    intro s t hst h
    rw [Fin.sum_univ_succ] at h
    simp only [cutProd]
    rw [sum_fillings_append hst (by omega) fun l l' => W 0 l * cutProd _ _ l', sum_chains_succ hst]
    refine Finset.sum_congr rfl fun x hx => ?_
    obtain ⟨hxt, hsx, hc⟩ := Finset.mem_filter.1 hx
    have hxt := Finset.mem_powerset.1 hxt
    have hcard : ∑ j : Fin m, a j.succ = (t \ x).card := by
      have e1 := Finset.card_sdiff_add_card_eq_card hst
      have e2 := Finset.card_sdiff_add_card_eq_card hsx
      have e3 := Finset.card_sdiff_add_card_eq_card hxt
      omega
    simp_rw [← Finset.mul_sum, ← Finset.sum_mul, ih (fun j => a j.succ) (fun j => W j.succ) hxt hcard,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun v hv => ?_
    rw [Fin.prod_univ_succ]
    have := (mem_chains.1 hv).2.1
    subst this
    rfl

end ArikiKoike
