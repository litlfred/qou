/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LinearExtensionMajorIndex

/-!
# Linear extensions with the least value of `maj - k des`

Let `r` be the order of a naturally labelled poset on `m` elements. For every linear extension `π`
and every `k ≤ m` one has `maj π - k des π + k (k + 1) / 2 ≥ b₁ + ⋯ + b_k`, where `b₁ ≤ ⋯ ≤ b_m` are
the depths of the elements (`LinearExtensionMajorIndex.sum_sort_le`). This file determines when
equality holds, and proves the other statements of Section 3 of Kim and Song, arXiv 1704.05621.

* `exists_truncate`, `exists_remove` (Lemma 3.1): the last descent of a linear extension can be
  removed.
* `kimSong_partition` (Lemma 3.3, corrected): the printed lemma omits that the sets
  `Bᵢ` have `k` elements together. Without this, empty sets are a counterexample.
* `eq_iff`: equality holds exactly when `π` has no descent after the place `k`, the depth of each of
  the first `k` entries is the number of its block, and no later entry has a smaller depth.
* `eq_iff_blocks` (Proposition 3.4, corrected): the same in terms of the decreasing blocks of `π`.
  The printed conditions must be completed by: the first `k` entries lie in the first `p` blocks.
  `printed_equality_fails` is a counterexample to the printed form.
* `exists_eq_with_descent_iff` (Corollary 3.5, second half, corrected): for `1 ≤ k`, equality occurs
  for some `π` with at least one descent exactly when two elements have the same depth `≤ k`. The
  printed corollary asks only that the poset is not a chain, and `printed_descent_fails` is a
  counterexample.
-/

set_option autoImplicit false

namespace MathlibExt.LinearExtensionEquality

open Finset MathlibExt.PPartitionLinearExtension LinearExtensionMajorIndex

variable {m : ℕ}

/-! ### Removal of descents -/

theorem descent_eq_one_iff {π : Equiv.Perm (Fin m)} {i : ℕ} :
    descent π i = 1 ↔ ∃ h : i + 1 < m, π ⟨i + 1, h⟩ < π ⟨i, by omega⟩ := by
  unfold descent; split_ifs with h <;> simp [h]

theorem descent_eq_zero_iff {π : Equiv.Perm (Fin m)} {i : ℕ} :
    descent π i = 0 ↔ ∀ h : i + 1 < m, π ⟨i, by omega⟩ < π ⟨i + 1, h⟩ := by
  constructor
  · intro h0 h
    refine lt_of_le_of_ne (not_lt.1 fun h' => ?_) (π.injective.ne (by simp))
    have := descent_eq_one_iff.2 ⟨h, h'⟩; omega
  · intro h
    have h1 := descent_le_one π i
    by_contra h0
    obtain ⟨h2, h3⟩ := descent_eq_one_iff.1 (show descent π i = 1 by omega)
    exact lt_asymm h3 (h h2)

variable {r : Fin m → Fin m → Prop} [DecidableRel r]

/-- The entries of a linear extension after a descent can be listed with increasing labels. This
removes the later descents and keeps the others. -/
theorem exists_truncate (hr : ∀ x y, r x y → x ≤ y) {π : Equiv.Perm (Fin m)}
    (hπ : π ∈ linearExtensions r) {t : ℕ} (ht : t = 0 ∨ descent π (t - 1) = 1) :
    ∃ σ ∈ linearExtensions r, (∀ i, i < t → descent σ i = descent π i) ∧
      ∀ i, t ≤ i → descent σ i = 0 := by
  let h : Fin m → ℕ := fun i => if (i : ℕ) < t then i else m + π i
  have hin : ∀ i : Fin m, (i : ℕ) < t → h i = i := fun i hi => if_pos hi
  have hout : ∀ i : Fin m, t ≤ i → h i = m + π i := fun i hi => if_neg (not_lt.2 hi)
  have hinj : Function.Injective h := fun i j hij => by
    have := i.2; have := j.2
    rcases lt_or_ge (i : ℕ) t with hi | hi <;> rcases lt_or_ge (j : ℕ) t with hj | hj
    · rw [hin i hi, hin j hj] at hij; exact Fin.ext hij
    · rw [hin i hi, hout j hj] at hij; omega
    · rw [hout i hi, hin j hj] at hij; omega
    · rw [hout i hi, hout j hj] at hij; exact π.injective (Fin.ext (by omega))
  let ρ := Tuple.sort h
  have hρ : StrictMono (h ∘ ρ) :=
    (Tuple.monotone_sort h).strictMono_of_injective (hinj.comp ρ.injective)
  have hfix : ∀ i : Fin m, (i : ℕ) < t → ρ i = i := by
    intro i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro hi
      obtain ⟨j, hj⟩ := ρ.surjective i
      have h1 : ∀ l (hl : l < m), l ≤ h (ρ ⟨l, hl⟩) := by
        intro l
        induction l with
        | zero => intro _; exact Nat.zero_le _
        | succ l ihl =>
          intro hl
          exact (ihl (by omega)).trans_lt (hρ (Fin.lt_def.2 (Nat.lt_succ_self l)))
      have h2 : (j : ℕ) ≤ i := by have := h1 j j.2; rwa [Fin.eta, hj, hin i hi] at this
      rcases (Fin.le_def.2 h2).lt_or_eq with h3 | h3
      · have h4 := ih j h3 (h2.trans_lt hi)
        rw [hj] at h4; exact absurd h4 h3.ne'
      · rwa [h3] at hj
  have hge : ∀ i : Fin m, t ≤ i → t ≤ ρ i := fun i hi => not_lt.1 fun h1 => by
    have h2 := ρ.injective (hfix (ρ i) h1); rw [h2] at h1; omega
  have hlt : ∀ i j : Fin m, t ≤ i → t ≤ j → (i < j ↔ π (ρ i) < π (ρ j)) := fun i j hi hj => by
    rw [← hρ.lt_iff_lt]
    show h (ρ i) < h (ρ j) ↔ _
    rw [hout _ (hge i hi), hout _ (hge j hj), Fin.lt_def]; omega
  refine ⟨ρ.trans π, mem_linearExtensions.2 fun i j hij => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · have hij : r (π (ρ i)) (π (ρ j)) := hij
    have h1 := mem_linearExtensions.1 hπ _ _ hij
    rcases lt_or_ge (i : ℕ) t with hi | hi <;> rcases lt_or_ge (j : ℕ) t with hj | hj
    · rwa [hfix i hi, hfix j hj] at h1
    · exact Fin.le_def.2 (by omega)
    · have := hge i hi; rw [hfix j hj] at h1; have := Fin.le_def.1 h1; omega
    · exact not_lt.1 fun h2 => absurd (hr _ _ hij) (not_le.2 ((hlt j i hj hi).1 h2))
  · rcases Nat.lt_or_ge (i + 1) t with h1 | h1
    · unfold descent
      refine if_congr ⟨fun ⟨h2, h3⟩ => ⟨h2, ?_⟩, fun ⟨h2, h3⟩ => ⟨h2, ?_⟩⟩ rfl rfl
      · rw [Equiv.trans_apply, Equiv.trans_apply, hfix _ h1, hfix _ hi] at h3; exact h3
      · rw [Equiv.trans_apply, Equiv.trans_apply, hfix _ h1, hfix _ hi]; exact h3
    · obtain rfl : t = i + 1 := by omega
      have hd := ht.resolve_left (Nat.succ_ne_zero i)
      rw [Nat.add_sub_cancel] at hd
      rw [hd]
      obtain ⟨h2, h3⟩ := descent_eq_one_iff.1 hd
      refine descent_eq_one_iff.2 ⟨h2, ?_⟩
      rw [Equiv.trans_apply, Equiv.trans_apply, hfix ⟨i, _⟩ (Nat.lt_succ_self i)]
      refine lt_of_le_of_lt ?_ h3
      obtain ⟨j, hj⟩ := ρ.surjective ⟨i + 1, h2⟩
      have hjt : i + 1 ≤ j := not_lt.1 fun h4 => by
        rw [hfix j h4] at hj; rw [hj] at h4; exact lt_irrefl _ h4
      refine le_trans ?_ (le_of_eq (congrArg π hj))
      exact not_lt.1 fun h4 => absurd ((hlt j ⟨i + 1, h2⟩ hjt le_rfl).2 h4)
        (not_lt.2 (Fin.le_def.2 hjt))
  · exact descent_eq_zero_iff.2 fun h1 =>
      (hlt ⟨i, by omega⟩ ⟨i + 1, h1⟩ hi (hi.trans (Nat.le_succ i))).1
        (Fin.lt_def.2 (Nat.lt_succ_self i))

/-- **Kim and Song, Lemma 3.1.** If `c` is the last descent of a linear extension, there is a linear
extension whose descents are the others. -/
theorem exists_remove (hr : ∀ x y, r x y → x ≤ y) {π : Equiv.Perm (Fin m)}
    (hπ : π ∈ linearExtensions r) {c : ℕ} (hc : ∀ i, c < i → descent π i = 0) :
    ∃ σ ∈ linearExtensions r, ∀ i, descent σ i = if i = c then 0 else descent π i := by
  have h : ∀ c, ∃ t ≤ c, (t = 0 ∨ descent π (t - 1) = 1) ∧
      ∀ i, t ≤ i → i < c → descent π i = 0 := by
    intro c
    induction c with
    | zero => exact ⟨0, le_rfl, .inl rfl, fun i _ h => absurd h (Nat.not_lt_zero i)⟩
    | succ c ih =>
      by_cases hd : descent π c = 1
      · exact ⟨c + 1, le_rfl, .inr hd, fun i h1 h2 => absurd h2 (not_lt.2 h1)⟩
      · obtain ⟨t, h1, h2, h3⟩ := ih
        refine ⟨t, h1.trans (Nat.le_succ c), h2, fun i h4 h5 => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h5 with h6 | rfl
        · exact h3 i h4 h6
        · have := descent_le_one π i; omega
  obtain ⟨t, htc, ht, hz⟩ := h c
  obtain ⟨σ, hσ, h1, h2⟩ := exists_truncate hr hπ ht
  refine ⟨σ, hσ, fun i => ?_⟩
  rcases lt_or_ge i t with hi | hi
  · rw [h1 i hi, if_neg (by omega)]
  · rw [h2 i hi]
    split_ifs with h3
    · rfl
    · rcases lt_or_gt_of_ne h3 with h4 | h4
      · exact (hz i hi h4).symm
      · exact (hc i h4).symm

/-! ### Equality -/

/-- The sum over `k` elements is the sum of the `k` smallest values exactly when no value outside is
smaller than a value inside. -/
theorem sum_eq_smallSum_iff {f : Fin m → ℕ} {A : Finset (Fin m)} {k : ℕ} (hk : k ≤ m)
    (hA : A.card = k) : ∑ x ∈ A, f x = smallSum f k ↔ ∀ x ∈ A, ∀ y ∉ A, f x ≤ f y := by
  have hS : ((firstPlaces m k).map (Tuple.sort f).toEmbedding).card = k := by
    rw [card_map, card_firstPlaces hk]
  have hle : ∀ B : Finset (Fin m), B.card = k → smallSum f k ≤ ∑ x ∈ B, f x := fun B hB => by
    rw [smallSum, sum_perm]; exact sum_le_of_lower (lower_sort f k) (hS.trans hB.symm)
  constructor
  · intro h x hx y hy
    by_contra hlt
    have hy' : y ∉ A.erase x := fun h' => hy (mem_of_mem_erase h')
    have h1 := hle (insert y (A.erase x)) (by
      rw [card_insert_of_notMem hy', card_erase_of_mem hx, hA]
      have := card_pos.2 ⟨x, hx⟩; omega)
    rw [sum_insert hy', ← h, ← add_sum_erase A f hx] at h1
    omega
  · intro h
    refine le_antisymm ?_ (hle A hA)
    rw [smallSum, sum_perm]; exact sum_le_of_lower h (hA.trans hS.symm)

/-- The left side of the inequality, minus the sum of the first `k` block numbers. -/
theorem sum_block_add (π : Equiv.Perm (Fin m)) {k : ℕ} (hk : k ≤ m) :
    maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) =
      ∑ j ∈ range k, block (descent π) j +
        ∑ i ∈ range m \ range k, ((i : ℤ) + 1 - k) * descent π i := by
  rw [sum_block, maj_sub_des π k (Nat.sub_le m 1), ← sum_sdiff (range_subset_range.2 hk)]
  ring

theorem sum_block_eq_iff (π : Equiv.Perm (Fin m)) {k : ℕ} (hk : k ≤ m) :
    ∑ j ∈ range k, block (descent π) j =
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) ↔
      ∀ i, k ≤ i → descent π i = 0 := by
  refine ⟨fun h i hi => ?_, fun h => (sum_block_le π hk).2 h⟩
  rcases Nat.lt_or_ge i m with him | him
  · rw [sum_block_add π hk, left_eq_add, sum_eq_zero_iff_of_nonneg] at h
    · rcases mul_eq_zero.1 (h i (by simp [him, hi])) with h1 | h1
      · omega
      · exact_mod_cast h1
    · intro j hj
      have := (mem_sdiff.1 hj).2
      rw [mem_range] at this
      exact mul_nonneg (by omega) (Int.natCast_nonneg _)
  · exact descent_eq_zero π (by omega)

theorem sum_first (π : Equiv.Perm (Fin m)) (k : ℕ) (f : Fin m → ℕ) :
    ∑ i ∈ firstPlaces m k, f (π i) = ∑ x ∈ (firstPlaces m k).map π.toEmbedding, f x :=
  sum_perm π _ f

theorem mem_first {π : Equiv.Perm (Fin m)} {k : ℕ} {i : Fin m} :
    π i ∈ (firstPlaces m k).map π.toEmbedding ↔ (i : ℕ) < k := by
  rw [← mem_firstPlaces]
  exact mem_map_equiv.trans (by rw [Equiv.symm_apply_apply])

/-- **When equality holds** in Proposition 3.4 of Kim and Song. -/
theorem eq_iff {π : Equiv.Perm (Fin m)} (hπ : π ∈ linearExtensions r) {k : ℕ} (hk : k ≤ m) :
    (smallSum (depth r) k : ℤ) =
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) ↔
      (∀ i, k ≤ i → descent π i = 0) ∧
      (∀ i : Fin m, (i : ℕ) < k → (depth r (π i) : ℤ) = block (descent π) i) ∧
      ∀ i j : Fin m, (i : ℕ) < k → k ≤ j → depth r (π i) ≤ depth r (π j) := by
  have hcard : ((firstPlaces m k).map π.toEmbedding).card = k := by
    rw [card_map, card_firstPlaces hk]
  have h1 := smallSum_le (f := depth r) k π
  have h2 : ∑ i ∈ firstPlaces m k, (depth r (π i) : ℤ) ≤
      ∑ i ∈ firstPlaces m k, block (descent π) i := sum_le_sum fun i _ => depth_le_block hπ i
  have h3 := (sum_block_le π hk).1
  have h4 := sum_eq_smallSum_iff (f := depth r) hk hcard
  have h5 : (∀ x ∈ (firstPlaces m k).map π.toEmbedding, ∀ y ∉ (firstPlaces m k).map π.toEmbedding,
      depth r x ≤ depth r y) ↔
      ∀ i j : Fin m, (i : ℕ) < k → k ≤ j → depth r (π i) ≤ depth r (π j) := by
    rw [← π.forall_congr_right (q := fun x => x ∈ (firstPlaces m k).map π.toEmbedding →
      ∀ y ∉ (firstPlaces m k).map π.toEmbedding, depth r x ≤ depth r y)]
    refine forall_congr' fun i => ?_
    rw [← π.forall_congr_right (q := fun y => y ∉ (firstPlaces m k).map π.toEmbedding →
      depth r (π i) ≤ depth r y), mem_first]
    simp only [mem_first, not_lt]
    exact ⟨fun h j hi => h hi j, fun h hi j => h j hi⟩
  rw [← sum_first, h5] at h4
  rw [← h4, ← sum_block_eq_iff π hk, ← sum_firstPlaces hk]
  rw [← sum_firstPlaces hk] at h3
  have h6 : (∀ i : Fin m, (i : ℕ) < k → (depth r (π i) : ℤ) = block (descent π) i) ↔
      ∑ i ∈ firstPlaces m k, (depth r (π i) : ℤ) = ∑ i ∈ firstPlaces m k, block (descent π) i := by
    rw [sum_eq_sum_iff_of_le fun i _ => depth_le_block hπ i]
    simp only [mem_firstPlaces]
  rw [h6]
  zify at h1 ⊢
  constructor
  · intro h; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h7, h8, h9⟩; linarith

/-- The labels of the `i`-th decreasing block, counted from `1`. -/
def blockSet (π : Equiv.Perm (Fin m)) (i : ℕ) : Finset (Fin m) :=
  univ.filter fun x => block (descent π) (π.symm x) = i

/-- The elements of depth `i`. -/
def level (r : Fin m → Fin m → Prop) [DecidableRel r] (i : ℕ) : Finset (Fin m) :=
  univ.filter fun x => depth r x = i

theorem mem_blockSet {π : Equiv.Perm (Fin m)} {i : ℕ} {j : Fin m} :
    π j ∈ blockSet π i ↔ block (descent π) j = i := by simp [blockSet]

theorem mem_level {i : ℕ} {x : Fin m} : x ∈ level r i ↔ depth r x = i := by simp [level]

/-- **Kim and Song, Proposition 3.4, the case of equality, corrected.** Let `p` satisfy
`|C₁| + ⋯ + |C_{p-1}| ≤ k ≤ |C₁| + ⋯ + |C_p|`, where `Cᵢ` is the set of the elements of depth `i`.
Equality holds exactly when `π` has no descent after the place `k`, the block `i` is `Cᵢ` for
`i < p`, the block `p` is contained in `C_p`, and the first `k` entries lie in the first `p`
blocks. -/
theorem eq_iff_blocks {π : Equiv.Perm (Fin m)} (hπ : π ∈ linearExtensions r) {k p : ℕ} (hk : k ≤ m)
    (h1 : (univ.filter fun x => depth r x < p).card ≤ k)
    (h2 : k ≤ (univ.filter fun x => depth r x ≤ p).card) :
    (smallSum (depth r) k : ℤ) =
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) ↔
      (∀ i, k ≤ i → descent π i = 0) ∧ (∀ i < p, blockSet π i = level r i) ∧
      blockSet π p ⊆ level r p ∧ ∀ i : Fin m, (i : ℕ) < k → block (descent π) i ≤ p := by
  have hcard : ((firstPlaces m k).map π.toEmbedding).card = k := by
    rw [card_map, card_firstPlaces hk]
  have hb := depth_le_block hπ
  rw [eq_iff hπ hk]
  refine and_congr_right fun _ => ⟨fun ⟨hE, hM⟩ => ?_, fun ⟨hB, hP, hF⟩ => ?_⟩
  · -- the elements of depth less than `p` come first
    have h3 : ∀ j : Fin m, k ≤ j → p ≤ depth r (π j) := fun j hj => by
      by_contra hlt
      have h4 : insert (π j) ((firstPlaces m k).map π.toEmbedding) ⊆
          univ.filter fun x => depth r x < p := by
        intro x hx
        refine mem_filter.2 ⟨mem_univ x, ?_⟩
        rcases mem_insert.1 hx with rfl | hx
        · exact not_le.1 hlt
        · obtain ⟨i, rfl⟩ := π.surjective x
          exact (hM i j (mem_first.1 hx) hj).trans_lt (not_le.1 hlt)
      have h5 := card_le_card h4
      rw [card_insert_of_notMem (mt mem_first.1 (not_lt.2 hj)), hcard] at h5
      omega
    have h4 : ∀ i : Fin m, (i : ℕ) < k → depth r (π i) ≤ p := fun i hi => by
      by_contra hlt
      have h5 : (univ.filter fun x => depth r x ≤ p) ⊆
          ((firstPlaces m k).map π.toEmbedding).erase (π i) := by
        intro x hx
        have hx := (mem_filter.1 hx).2
        obtain ⟨j, rfl⟩ := π.surjective x
        refine mem_erase.2 ⟨fun h => hlt (h ▸ hx), mem_first.2 (not_le.1 fun hj => ?_)⟩
        have := hM i j hi hj; omega
      have h6 := card_le_card h5
      rw [card_erase_of_mem (mem_first.2 hi), hcard] at h6
      omega
    refine ⟨fun i hi => ?_, fun x hx => ?_, fun i hi => ?_⟩
    · ext x
      obtain ⟨j, rfl⟩ := π.surjective x
      rw [mem_blockSet, mem_level]
      rcases lt_or_ge (j : ℕ) k with hj | hj
      · rw [← hE j hj]; exact Nat.cast_inj
      · have h5 := h3 j hj
        have h6 := hb j
        exact ⟨fun h => by omega, fun h => by omega⟩
    · obtain ⟨j, rfl⟩ := π.surjective x
      rw [mem_blockSet] at hx
      rw [mem_level]
      have h6 := hb j
      rcases lt_or_ge (j : ℕ) k with hj | hj
      · have := hE j hj; omega
      · have := h3 j hj; omega
    · rw [← hE i hi]; exact_mod_cast h4 i hi
  · have hE : ∀ i : Fin m, (i : ℕ) < k → (depth r (π i) : ℤ) = block (descent π) i := fun i hi => by
      have h3 := hF i hi
      have h0 : 0 ≤ block (descent π) i := (Int.natCast_nonneg _).trans (hb i)
      obtain ⟨b, hb'⟩ := Int.eq_ofNat_of_zero_le h0
      have h4 := mem_blockSet.2 hb'
      rw [hb'] at h3 ⊢
      rcases (Int.ofNat_le.1 h3).lt_or_eq with h5 | rfl
      · rw [hB b h5, mem_level] at h4; rw [h4]
      · rw [mem_level.1 (hP h4)]
    refine ⟨hE, fun i j hi hj => ?_⟩
    have h3 : p ≤ depth r (π j) := by
      by_contra hlt
      have hlt := not_le.1 hlt
      have h4 : π j ∈ blockSet π (depth r (π j)) := by rw [hB _ hlt]; exact mem_level.2 rfl
      rw [mem_blockSet] at h4
      have h5 : insert (π j) ((firstPlaces m k).map π.toEmbedding) ⊆
          univ.filter fun x => depth r x < p := by
        intro x hx
        refine mem_filter.2 ⟨mem_univ x, ?_⟩
        rcases mem_insert.1 hx with rfl | hx
        · exact hlt
        · obtain ⟨l, rfl⟩ := π.surjective x
          have hl := mem_first.1 hx
          have h6 := hE l hl
          have h7 := block_mono π (show (l : ℕ) ≤ j by omega)
          omega
      have h6 := card_le_card h5
      rw [card_insert_of_notMem (mt mem_first.1 (not_lt.2 hj)), hcard] at h6
      omega
    have h4 := hE i hi
    have h5 := hF i hi
    omega

/-- **The printed form of the equality case fails.** For two incomparable elements, `k = 2` and
`p = 1`, the identity satisfies the three printed conditions, but `3 ≠ 2`. -/
theorem printed_equality_fails :
    let r : Fin 2 → Fin 2 → Prop := fun x y => x = y
    let π : Equiv.Perm (Fin 2) := Equiv.refl _
    (univ.filter fun x => depth r x < 1).card < 2 ∧ 2 ≤ (univ.filter fun x => depth r x ≤ 1).card ∧
      π ∈ linearExtensions r ∧ (∀ i, 2 ≤ i → descent π i = 0) ∧
      (∀ i < 1, blockSet π i = level r i) ∧ blockSet π 1 ⊆ level r 1 ∧
      (smallSum (depth r) 2 : ℤ) ≠
        maj (descent π) 2 - (2 : ℕ) * des (descent π) 2 + ((2 + 1).choose 2 : ℕ) := by
  intro r π
  have hd : ∀ x, depth r x = 1 := fun x => by
    refine le_antisymm (not_lt.1 fun h => ?_) (one_le_depth x)
    obtain ⟨y, hy, hyx, -⟩ := exists_pred h
    exact hy.ne hyx
  have hπ : π ∈ linearExtensions r := mem_linearExtensions.2 fun _ _ h => le_of_eq h
  have h0 : (univ.filter fun x => depth r x < 1) = ∅ :=
    filter_eq_empty_iff.2 fun x _ => by rw [hd]; exact lt_irrefl 1
  have h1 : (univ.filter fun x => depth r x ≤ 1) = univ :=
    filter_eq_self.2 fun x _ => (hd x).le
  have hlate : ∀ i, 2 ≤ i → descent π i = 0 := fun i hi => descent_eq_zero π (by omega)
  have hc1 : (univ.filter fun x => depth r x < 1).card ≤ 2 := by rw [h0]; simp
  have hc2 : 2 ≤ (univ.filter fun x => depth r x ≤ 1).card := by rw [h1]; simp
  have hdes : descent π 0 = 0 := descent_eq_zero_iff.2 fun _ => by simp [π]
  have hb0 : block (descent π) 0 = 1 := by simp [block]
  have hb1 : block (descent π) 1 = 2 := by rw [block_succ, hb0, hdes]; norm_num
  refine ⟨by rw [h0]; simp, hc2, hπ, hlate, fun i hi => ?_, fun x _ => mem_level.2 (hd x), ?_⟩
  · obtain rfl : i = 0 := by omega
    ext x
    rw [mem_level, hd, ← π.apply_symm_apply x, mem_blockSet]
    have := block_mono π (Nat.zero_le (π.symm x))
    rw [hb0] at this
    constructor <;> intro h <;> omega
  · intro h
    have h3 := ((eq_iff_blocks hπ le_rfl hc1 hc2).1 h).2.2.2 1 (by simp)
    rw [show ((1 : Fin 2) : ℕ) = 1 from rfl, hb1] at h3
    omega

/-! ### Equality with a descent -/

theorem eq_refl_of_des_eq_zero {π : Equiv.Perm (Fin m)} (h : des (descent π) m = 0) :
    π = Equiv.refl _ := by
  have h0 : ∀ i, descent π i = 0 := fun i => by
    rcases Nat.lt_or_ge i (m - 1) with hi | hi
    · exact sum_eq_zero_iff.1 h i (mem_range.2 hi)
    · exact descent_eq_zero π (by omega)
  have h1 : StrictMono π := fun i j hij => by
    have h2 : ∀ l (hl : l < m), (i : ℕ) + 1 ≤ l → π i < π ⟨l, hl⟩ := by
      intro l hl h3
      induction l, h3 using Nat.le_induction with
      | base => exact descent_eq_zero_iff.1 (h0 i) hl
      | succ l h3 ih => exact (ih (by omega)).trans (descent_eq_zero_iff.1 (h0 l) hl)
    exact h2 j j.2 (Fin.lt_def.1 hij)
  have h2 : StrictMono π.symm := fun i j hij => by
    rw [← h1.lt_iff_lt, Equiv.apply_symm_apply, Equiv.apply_symm_apply]; exact hij
  refine Equiv.ext fun i => le_antisymm ?_ (h1.le_apply)
  have := h2.le_apply (x := π i)
  rwa [Equiv.symm_apply_apply] at this

theorem block_refl {π : Equiv.Perm (Fin m)} (h : π = Equiv.refl _) (j : ℕ) :
    block (descent π) j = j + 1 := by
  have h0 : ∀ i, descent π i = 0 := fun i => descent_eq_zero_iff.2 fun h' => by
    rw [h]; exact Fin.lt_def.2 (Nat.lt_succ_self i)
  simp [block, h0]

/-- **Kim and Song, Corollary 3.5, second half, corrected.** For `1 ≤ k ≤ m`, the least value is
attained by a linear extension with between `1` and `k` descents exactly when two elements have the
same depth `≤ k`. -/
theorem exists_eq_with_descent_iff (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (hk1 : 1 ≤ k) (hk : k ≤ m) :
    (∃ π ∈ linearExtensions r, 1 ≤ des (descent π) m ∧ des (descent π) m ≤ k ∧
      (smallSum (depth r) k : ℤ) =
        maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ)) ↔
      ∃ x y, x ≠ y ∧ depth r x = depth r y ∧ depth r x ≤ k := by
  constructor
  · rintro ⟨π, hπ, h1, -, h⟩
    obtain ⟨hL, hE, hM⟩ := (eq_iff hπ hk).1 h
    obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero (Nat.one_le_iff_ne_zero.1 h1)
    have hi1 : descent π i = 1 := by have := descent_le_one π i; omega
    obtain ⟨him, -⟩ := descent_eq_one_iff.1 hi1
    have hik : i < k := not_le.1 fun h' => hi (hL i h')
    have h2 := hE ⟨i, by omega⟩ hik
    have h3 := block_succ (descent π) i
    rw [hi1] at h3
    have h4 := depth_le_block hπ ⟨i + 1, him⟩
    have h5 : block (descent π) i ≤ i + 1 := by
      have : (0 : ℤ) ≤ ∑ i ∈ range i, (descent π i : ℤ) :=
        sum_nonneg fun _ _ => Int.natCast_nonneg _
      rw [block]; omega
    refine ⟨π ⟨i, by omega⟩, π ⟨i + 1, him⟩, π.injective.ne (by simp), ?_, ?_⟩
    · rcases Nat.lt_or_ge (i + 1) k with h6 | h6
      · have h7 := hE ⟨i + 1, him⟩ h6
        simp only at h2 h7; push_cast at h3; omega
      · have h7 := hM ⟨i, by omega⟩ ⟨i + 1, him⟩ hik h6
        simp only at h2 h4; push_cast at h3; omega
    · simp only at h2; omega
  · rintro ⟨x, y, hxy, hd, hdk⟩
    obtain ⟨π, hπ, -, hL, he⟩ := exists_of_lower (r := r) hr hk
      (S := (firstPlaces m k).map (Tuple.sort (depth r)).toEmbedding)
      (by rw [card_map, card_firstPlaces hk]) (lower_sort _ _)
    by_cases h0 : des (descent π) m = 0
    · -- the first `k` labels form a chain of depths `1, …, k`; exchange the last one
      have hπ1 := eq_refl_of_des_eq_zero h0
      obtain ⟨-, hE, hM⟩ := (eq_iff hπ hk).1 he
      have hE : ∀ i : Fin m, (i : ℕ) < k → depth r i = i + 1 := fun i hi => by
        have := hE i hi
        rw [block_refl hπ1, hπ1, Equiv.refl_apply] at this; exact_mod_cast this
      have hM : ∀ j : Fin m, k ≤ j → k ≤ depth r j := fun j hj => by
        have := hM ⟨k - 1, by omega⟩ j (by simp; omega) hj
        rw [hπ1, Equiv.refl_apply, Equiv.refl_apply, hE _ (by simp; omega)] at this
        simp only at this; omega
      obtain ⟨z, hz, hzd⟩ : ∃ z : Fin m, k ≤ z ∧ depth r z = k := by
        rcases Nat.lt_or_ge x k with hx | hx
        · rcases Nat.lt_or_ge y k with hy | hy
          · rw [hE x hx, hE y hy] at hd; exact absurd (Fin.ext (by omega)) hxy
          · exact ⟨y, hy, le_antisymm (hd ▸ hdk) (hM y hy)⟩
        · exact ⟨x, hx, le_antisymm hdk (hM x hx)⟩
      have hz' : z ∉ firstPlaces m (k - 1) := fun h => by
        have := mem_firstPlaces.1 h; omega
      obtain ⟨σ, hσ, hmem, hL', he'⟩ := exists_of_lower (r := r) hr hk
        (S := insert z (firstPlaces m (k - 1)))
        (by rw [card_insert_of_notMem hz', card_firstPlaces (by omega)]; omega)
        fun a ha b hb => by
          have h1 : depth r a ≤ k := by
            rcases mem_insert.1 ha with rfl | ha
            · exact hzd.le
            · have := mem_firstPlaces.1 ha
              rw [hE a (by omega)]; omega
          have h2 : k ≤ depth r b := by
            rcases Nat.lt_or_ge b k with h | h
            · have : ¬ (b : ℕ) < k - 1 := fun h' => hb (mem_insert_of_mem (mem_firstPlaces.2 h'))
              rw [hE b h]; omega
            · exact hM b h
          exact h1.trans h2
      refine ⟨σ, hσ, Nat.one_le_iff_ne_zero.2 fun h1 => ?_, des_le_of_late hL', he'⟩
      have h2 := hmem z
      rw [eq_refl_of_des_eq_zero h1, Equiv.refl_apply] at h2
      have := h2.1 (mem_insert_self _ _); omega
    · exact ⟨π, hπ, Nat.one_le_iff_ne_zero.2 h0, des_le_of_late hL, he⟩

/-- **The printed form of Corollary 3.5 fails.** Three elements with `0` below `1` and `2` do not
form a chain, but for `k = 1` no linear extension with a descent attains the least value. -/
theorem printed_descent_fails :
    let r : Fin 3 → Fin 3 → Prop := fun x y => x = y ∨ x = 0
    (¬ r 1 2 ∧ ¬ r 2 1) ∧ ¬ ∃ π ∈ linearExtensions r, 1 ≤ des (descent π) 3 ∧
      des (descent π) 3 ≤ 1 ∧ (smallSum (depth r) 1 : ℤ) =
        maj (descent π) 3 - (1 : ℕ) * des (descent π) 3 + ((1 + 1).choose 2 : ℕ) := by
  intro r
  refine ⟨by simp [r], fun h => ?_⟩
  have hr : ∀ x y, r x y → x ≤ y := by
    rintro x y (rfl | rfl)
    · exact le_rfl
    · exact Fin.zero_le _
  obtain ⟨x, y, hxy, hd, hd1⟩ := (exists_eq_with_descent_iff hr le_rfl (by norm_num)).1 h
  have h0 : ∀ z, depth r z ≤ 1 → z = 0 := fun z hz => by
    by_contra hne
    have h1 := depth_lt (Fin.pos_of_ne_zero hne) (show r 0 z from .inr rfl)
    have := one_le_depth (r := r) 0; omega
  exact hxy ((h0 x hd1).trans (h0 y (hd ▸ hd1)).symm)

/-! ### Kim and Song, Lemma 3.3 -/

section Partition

variable {ι : Type*} [DecidableEq ι] {U A : Finset ι} {f g : ι → ℕ}

/-- The difference of the two sides of the inequality below, as a sum of three terms `≥ 0`. -/
theorem partition_add (hAU : A ⊆ U) (p : ℕ) :
    ∑ x ∈ A, (f x : ℤ) = (∑ x ∈ U with g x < p, ((g x : ℤ) - p) + p * A.card) +
      (∑ x ∈ A, ((f x : ℤ) - g x) + ∑ x ∈ A with ¬ g x < p, ((g x : ℤ) - p) +
        ∑ x ∈ (U \ A) with g x < p, ((p : ℤ) - g x)) := by
  have h1 : ∑ x ∈ U with g x < p, ((g x : ℤ) - p) =
      ∑ x ∈ (U \ A) with g x < p, ((g x : ℤ) - p) + ∑ x ∈ A with g x < p, ((g x : ℤ) - p) := by
    simp only [sum_filter]; rw [sum_sdiff hAU]
  have h2 := sum_filter_add_sum_filter_not A (fun x => g x < p) fun x => (g x : ℤ) - p
  have h3 : ∑ x ∈ (U \ A) with g x < p, ((p : ℤ) - g x) =
      -∑ x ∈ (U \ A) with g x < p, ((g x : ℤ) - p) := by
    rw [← sum_neg_distrib]; exact sum_congr rfl fun _ _ => by ring
  have h4 : ∑ x ∈ A, ((g x : ℤ) - p) = ∑ x ∈ A, (g x : ℤ) - A.card * p := by
    rw [sum_sub_distrib, sum_const, nsmul_eq_mul]
  have h5 : ∑ x ∈ A, ((f x : ℤ) - g x) = ∑ x ∈ A, (f x : ℤ) - ∑ x ∈ A, (g x : ℤ) :=
    sum_sub_distrib _ _
  rw [h4] at h2
  rw [h1, h3, h5]
  linear_combination -h2

/-- **Kim and Song, Lemma 3.3, corrected**, for functions: `g x` is the number of the set `C` that
contains `x`, and `f x ≥ g x` that of the set `B`. The sum of `f` over `A` is at least the sum of
the `|A|` smallest values of `g`. -/
theorem partition_le (hAU : A ⊆ U) (hgf : ∀ x ∈ A, g x ≤ f x) (p : ℕ) :
    ∑ x ∈ U with g x < p, ((g x : ℤ) - p) + p * A.card ≤ ∑ x ∈ A, (f x : ℤ) := by
  rw [partition_add (g := g) hAU p]
  refine le_add_of_nonneg_right (add_nonneg (add_nonneg ?_ ?_) ?_) <;>
    refine sum_nonneg fun x hx => ?_
  · have := hgf x hx; omega
  · have := (mem_filter.1 hx).2; omega
  · have := (mem_filter.1 hx).2; omega

/-- **Equality in Lemma 3.3**: `f = g` on `A`, no element of `A` has a value above `p`, and `A`
contains every element with a value below `p`. -/
theorem partition_eq_iff (hAU : A ⊆ U) (hgf : ∀ x ∈ A, g x ≤ f x) (p : ℕ) :
    ∑ x ∈ U with g x < p, ((g x : ℤ) - p) + p * A.card = ∑ x ∈ A, (f x : ℤ) ↔
      (∀ x ∈ A, f x = g x ∧ g x ≤ p) ∧ ∀ x ∈ U, g x < p → x ∈ A := by
  have h1 : ∀ x ∈ A, 0 ≤ (f x : ℤ) - g x := fun x hx => by have := hgf x hx; omega
  have h2 : ∀ x ∈ A.filter fun x => ¬ g x < p, 0 ≤ (g x : ℤ) - p := fun x hx => by
    have := (mem_filter.1 hx).2; omega
  have h3 : ∀ x ∈ (U \ A).filter fun x => g x < p, 0 ≤ (p : ℤ) - g x := fun x hx => by
    have := (mem_filter.1 hx).2; omega
  rw [partition_add (g := g) hAU p, left_eq_add,
    add_eq_zero_iff_of_nonneg (add_nonneg (sum_nonneg h1) (sum_nonneg h2)) (sum_nonneg h3),
    add_eq_zero_iff_of_nonneg (sum_nonneg h1) (sum_nonneg h2), sum_eq_zero_iff_of_nonneg h1,
    sum_eq_zero_iff_of_nonneg h2, sum_eq_zero_iff_of_nonneg h3]
  constructor
  · rintro ⟨⟨h4, h5⟩, h6⟩
    refine ⟨fun x hx => ⟨by have := h4 x hx; omega, ?_⟩, fun x hx hp => ?_⟩
    · by_contra hlt
      have := h5 x (mem_filter.2 ⟨hx, by omega⟩); omega
    · by_contra hA
      have := h6 x (mem_filter.2 ⟨mem_sdiff.2 ⟨hx, hA⟩, hp⟩); omega
  · rintro ⟨h4, h5⟩
    refine ⟨⟨fun x hx => by rw [(h4 x hx).1, sub_self], fun x hx => ?_⟩, fun x hx => ?_⟩
    · have := (h4 x (mem_filter.1 hx).1).2; have := (mem_filter.1 hx).2; omega
    · have h6 := mem_filter.1 hx
      exact absurd (h5 x (mem_sdiff.1 h6.1).1 h6.2) (mem_sdiff.1 h6.1).2

/-- **Kim and Song, Lemma 3.3, corrected.** Let `C₁, C₂, …` be disjoint, and let `B₁, …, B_r` be
disjoint with `Bᵢ ⊆ C₁ ∪ ⋯ ∪ Cᵢ`. Then for every `p`
`Σ i |Bᵢ| ≥ Σ_{i < p} i |Cᵢ| + p (k - Σ_{i < p} |Cᵢ|)`, where `k = Σ |Bᵢ|`. Equality holds exactly
when `Bᵢ = Cᵢ` for `i < p`, `B_p ⊆ C_p`, and `Bᵢ` is empty for `i > p`. The printed lemma leaves out
that the sets `Bᵢ` have `k` elements together. -/
theorem kimSong_partition {r p : ℕ} {B C : ℕ → Finset ι}
    (hC : ∀ i j x, x ∈ C i → x ∈ C j → i = j) (hB : ∀ i j x, x ∈ B i → x ∈ B j → i = j)
    (hBr : ∀ i, i ∉ Icc 1 r → B i = ∅) (hBC : ∀ i, B i ⊆ (Icc 1 i).biUnion C) :
    let k : ℤ := ∑ i ∈ Icc 1 r, ((B i).card : ℤ)
    let low : ℤ := ∑ i ∈ Ico 1 p, (i : ℤ) * (C i).card +
      p * (k - ∑ i ∈ Ico 1 p, ((C i).card : ℤ))
    low ≤ ∑ i ∈ Icc 1 r, (i : ℤ) * (B i).card ∧
      (low = ∑ i ∈ Icc 1 r, (i : ℤ) * (B i).card ↔
        (∀ i ∈ Ico 1 p, B i = C i) ∧ B p ⊆ C p ∧ ∀ i, p < i → B i = ∅) := by
  intro k low
  let N := r + p
  let U := (Icc 1 N).biUnion C
  let A := (Icc 1 r).biUnion B
  let g : ι → ℕ := fun x => ∑ i ∈ Icc 1 N, if x ∈ C i then i else 0
  let f : ι → ℕ := fun x => ∑ i ∈ Icc 1 r, if x ∈ B i then i else 0
  have hg : ∀ i ∈ Icc 1 N, ∀ x ∈ C i, g x = i := fun i hi x hx => by
    show ∑ j ∈ Icc 1 N, (if x ∈ C j then j else 0) = i
    rw [sum_eq_single_of_mem i hi fun j _ hj => if_neg fun h => hj (hC j i x h hx), if_pos hx]
  have hf : ∀ i ∈ Icc 1 r, ∀ x ∈ B i, f x = i := fun i hi x hx => by
    show ∑ j ∈ Icc 1 r, (if x ∈ B j then j else 0) = i
    rw [sum_eq_single_of_mem i hi fun j _ hj => if_neg fun h => hj (hB j i x h hx), if_pos hx]
  have hBC' : ∀ i ∈ Icc 1 r, ∀ x ∈ B i, ∃ j ∈ Icc 1 N, j ≤ i ∧ x ∈ C j := fun i hi x hx => by
    obtain ⟨j, hj, hxj⟩ := mem_biUnion.1 (hBC i hx)
    have := mem_Icc.1 hi; have := mem_Icc.1 hj
    exact ⟨j, mem_Icc.2 ⟨by omega, by simp only [N]; omega⟩, by omega, hxj⟩
  have hAU : A ⊆ U := fun x hx => by
    obtain ⟨i, hi, hx⟩ := mem_biUnion.1 hx
    obtain ⟨j, hj, -, hxj⟩ := hBC' i hi x hx
    exact mem_biUnion.2 ⟨j, hj, hxj⟩
  have hgf : ∀ x ∈ A, g x ≤ f x := fun x hx => by
    obtain ⟨i, hi, hx⟩ := mem_biUnion.1 hx
    obtain ⟨j, hj, hji, hxj⟩ := hBC' i hi x hx
    rwa [hf i hi x hx, hg j hj x hxj]
  have hAsum : ∀ w : ι → ℤ, ∑ x ∈ A, w x = ∑ i ∈ Icc 1 r, ∑ x ∈ B i, w x := fun w =>
    sum_biUnion fun i _ j _ hij => disjoint_left.2 fun x h1 h2 => hij (hB i j x h1 h2)
  have hcard : (A.card : ℤ) = k := by
    rw [card_eq_sum_ones, Nat.cast_sum, hAsum]
    exact sum_congr rfl fun i _ => by simp
  have hsum : ∑ x ∈ A, (f x : ℤ) = ∑ i ∈ Icc 1 r, (i : ℤ) * (B i).card := by
    rw [hAsum]
    refine sum_congr rfl fun i hi => ?_
    rw [sum_congr rfl fun x hx => by rw [hf i hi x hx], sum_const, nsmul_eq_mul, mul_comm]
  have hUlow : U.filter (fun x => g x < p) = (Ico 1 p).biUnion C := by
    ext x
    rw [mem_filter, mem_biUnion, mem_biUnion]
    constructor
    · rintro ⟨⟨i, hi, hx⟩, h⟩
      rw [hg i hi x hx] at h
      exact ⟨i, mem_Ico.2 ⟨(mem_Icc.1 hi).1, h⟩, hx⟩
    · rintro ⟨i, hi, hx⟩
      have hi' := mem_Ico.1 hi
      have hi : i ∈ Icc 1 N := mem_Icc.2 ⟨hi'.1, by simp only [N]; omega⟩
      exact ⟨⟨i, hi, hx⟩, by rw [hg i hi x hx]; exact hi'.2⟩
  have hlow : ∑ x ∈ U with g x < p, ((g x : ℤ) - p) + p * A.card = low := by
    rw [hUlow, sum_biUnion fun i _ j _ hij => disjoint_left.2 fun x h1 h2 => hij (hC i j x h1 h2),
      hcard]
    have h : ∀ i ∈ Ico 1 p, ∑ x ∈ C i, ((g x : ℤ) - p) =
        (i : ℤ) * (C i).card - p * (C i).card := fun i hi => by
      have hi' := mem_Ico.1 hi
      have hi : i ∈ Icc 1 N := mem_Icc.2 ⟨hi'.1, by simp only [N]; omega⟩
      rw [sum_congr rfl fun x hx => by rw [hg i hi x hx], sum_const, nsmul_eq_mul]; ring
    rw [sum_congr rfl h, sum_sub_distrib, ← mul_sum]
    show _ = ∑ i ∈ Ico 1 p, (i : ℤ) * (C i).card + p * (k - ∑ i ∈ Ico 1 p, ((C i).card : ℤ))
    ring
  rw [← hlow, ← hsum]
  refine ⟨partition_le hAU hgf p, (partition_eq_iff hAU hgf p).trans ?_⟩
  have hBr' : ∀ i, ∀ x ∈ B i, i ∈ Icc 1 r := fun i x hx => by
    by_contra h; rw [hBr i h] at hx; exact absurd hx (notMem_empty x)
  constructor
  · rintro ⟨h1, h2⟩
    -- an element of `B i` lies in `C i`, and `i ≤ p`
    have h3 : ∀ i, ∀ x ∈ B i, x ∈ C i ∧ i ≤ p := fun i x hx => by
      have hi := hBr' i x hx
      obtain ⟨j, hj, -, hxj⟩ := hBC' i hi x hx
      obtain ⟨h4, h5⟩ := h1 x (mem_biUnion.2 ⟨i, hi, hx⟩)
      rw [hf i hi x hx, hg j hj x hxj] at h4
      rw [hg j hj x hxj] at h5
      subst h4; exact ⟨hxj, h5⟩
    refine ⟨fun i hi => Subset.antisymm (fun x hx => (h3 i x hx).1) fun x hx => ?_,
      fun x hx => (h3 p x hx).1, fun i hi => eq_empty_of_forall_notMem fun x hx => ?_⟩
    · have hi' := mem_Ico.1 hi
      have hi : i ∈ Icc 1 N := mem_Icc.2 ⟨hi'.1, by simp only [N]; omega⟩
      have h4 := h2 x (mem_biUnion.2 ⟨i, hi, hx⟩) (by rw [hg i hi x hx]; exact hi'.2)
      obtain ⟨j, -, hxj⟩ := mem_biUnion.1 h4
      rwa [hC i j x hx (h3 j x hxj).1]
    · exact absurd (h3 i x hx).2 (not_le.2 hi)
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun x hx => ?_, fun x hx hlt => ?_⟩
    · obtain ⟨i, hi, hx⟩ := mem_biUnion.1 hx
      have hi1 := (mem_Icc.1 hi).1
      have hip : i ≤ p := not_lt.1 fun h => by
        rw [h3 i h] at hx; exact absurd hx (notMem_empty x)
      have hiN : i ∈ Icc 1 N := mem_Icc.2 ⟨hi1, by simp only [N]; omega⟩
      have hxC : x ∈ C i := by
        rcases hip.lt_or_eq with h | rfl
        · rwa [← h1 i (mem_Ico.2 ⟨hi1, h⟩)]
        · exact h2 hx
      rw [hf i hi x hx, hg i hiN x hxC]; exact ⟨rfl, hip⟩
    · obtain ⟨i, hi, hx⟩ := mem_biUnion.1 hx
      rw [hg i hi x hx] at hlt
      rw [← h1 i (mem_Ico.2 ⟨(mem_Icc.1 hi).1, hlt⟩)] at hx
      exact mem_biUnion.2 ⟨i, hBr' i x hx, hx⟩

end Partition

end MathlibExt.LinearExtensionEquality
