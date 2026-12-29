/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PPartitionLinearExtension

/-!
# The minimum of `maj - k des` over the linear extensions of a poset

Let `r` be the order of a naturally labelled poset on `m` elements, and let `depth x` be the largest
size of a chain that ends at `x`. Let `b₁ ≤ ⋯ ≤ b_m` be the depths in increasing order. Kim and Song
(arXiv 1704.05621, Proposition 3.4 and Corollary 3.5) prove that

`maj π - k des π + k (k + 1) / 2 ≥ b₁ + ⋯ + b_k`

for every linear extension `π` and every `k ≤ m`, and that some `π` gives equality.

* `isGreatest_depth`: `depth` is the largest size of a chain that ends at `x`.
* `sum_sort_le`: the inequality.
* `exists_eq`: equality occurs, for a linear extension with at most `k` descents.

Cut `π` into its decreasing blocks. A chain meets each block at most once, because the labels
increase along a chain. So the depth of the `j`-th entry of `π` is at most the number of its block,
and the left side is at least the sum of the block numbers of the first `k` entries. For equality,
list `k` elements of least depth first, by increasing depth and with decreasing labels in each
depth, and then the others with increasing labels.
-/

set_option autoImplicit false

namespace MathlibExt.LinearExtensionMajorIndex

open Finset MathlibExt.PPartitionLinearExtension

variable {m : ℕ}

/-! ### Depth -/

/-- One more than the largest depth of a predecessor with a smaller label. -/
def depth (r : Fin m → Fin m → Prop) [DecidableRel r] (y : Fin m) : ℕ :=
  1 + (univ.filter fun x : Fin m => x < y ∧ r x y).attach.sup fun x =>
    have : x.1 < y := (mem_filter.1 x.2).2.1
    depth r x.1
termination_by y

theorem depth_eq (r : Fin m → Fin m → Prop) [DecidableRel r] (y : Fin m) :
    depth r y = 1 + (univ.filter fun x : Fin m => x < y ∧ r x y).sup (depth r) := by
  rw [depth]
  exact congrArg _ (sup_attach (univ.filter fun x : Fin m => x < y ∧ r x y) (depth r))

variable {r : Fin m → Fin m → Prop} [DecidableRel r]

theorem one_le_depth (y : Fin m) : 1 ≤ depth r y := by rw [depth_eq]; omega

theorem depth_lt {x y : Fin m} (hxy : x < y) (h : r x y) : depth r x < depth r y := by
  rw [depth_eq r y]
  have h1 : x ∈ univ.filter fun x : Fin m => x < y ∧ r x y := mem_filter.2 ⟨mem_univ x, hxy, h⟩
  have h2 := le_sup (f := depth r) h1
  omega

/-- An element of depth at least two has a predecessor of depth one less. -/
theorem exists_pred {y : Fin m} (h : 1 < depth r y) :
    ∃ x, x < y ∧ r x y ∧ depth r y = depth r x + 1 := by
  have h1 := depth_eq r y
  have hne : (univ.filter fun x : Fin m => x < y ∧ r x y).Nonempty := by
    by_contra h0
    rw [not_nonempty_iff_eq_empty.1 h0, sup_empty] at h1
    simp at h1; omega
  obtain ⟨x, hx, hxe⟩ := exists_mem_eq_sup _ hne (depth r)
  obtain ⟨-, h2, h3⟩ := mem_filter.1 hx
  exact ⟨x, h2, h3, by omega⟩

/-- **The depth is the largest size of a chain that ends at `y`**, for a naturally labelled
partial order. -/
theorem isGreatest_depth (hr : ∀ x y, r x y → x ≤ y) (hrefl : ∀ x, r x x)
    (htrans : ∀ x y z, r x y → r y z → r x z) (y : Fin m) :
    IsGreatest {c | ∃ S : Finset (Fin m), (∀ a ∈ S, ∀ b ∈ S, r a b ∨ r b a) ∧ y ∈ S ∧
      (∀ a ∈ S, r a y) ∧ S.card = c} (depth r y) := by
  constructor
  · induction y using WellFoundedLT.induction with
    | ind y ih =>
      by_cases h : 1 < depth r y
      · obtain ⟨x, hxy, hrxy, hd⟩ := exists_pred h
        obtain ⟨S, h1, h2, h3, h4⟩ := ih x hxy
        have hle : ∀ a ∈ S, r a y := fun a ha => htrans _ _ _ (h3 a ha) hrxy
        refine ⟨insert y S, ?_, mem_insert_self _ _, ?_, ?_⟩
        · intro a ha b hb
          rcases mem_insert.1 ha with ha | ha <;> rcases mem_insert.1 hb with hb | hb
          · rw [ha, hb]; exact .inl (hrefl _)
          · rw [ha]; exact .inr (hle b hb)
          · rw [hb]; exact .inl (hle a ha)
          · exact h1 a ha b hb
        · intro a ha
          rcases mem_insert.1 ha with rfl | ha
          · exact hrefl _
          · exact hle a ha
        · rw [card_insert_of_notMem, h4, hd]
          exact fun hy => absurd (hr _ _ (h3 y hy)) (not_le.2 hxy)
      · have h1 := one_le_depth (r := r) y
        refine ⟨{y}, ?_, mem_singleton_self _, ?_, by rw [card_singleton]; omega⟩
        · intro a ha b hb
          rw [mem_singleton.1 ha, mem_singleton.1 hb]; exact .inl (hrefl _)
        · intro a ha
          rw [mem_singleton.1 ha]; exact hrefl _
  · rintro c ⟨S, h1, h2, h3, rfl⟩
    induction y using WellFoundedLT.induction generalizing S with
    | ind y ih =>
      rcases (S.erase y).eq_empty_or_nonempty with h0 | hne
      · have h4 := card_erase_of_mem h2
        rw [h0, card_empty] at h4
        have := one_le_depth (r := r) y
        omega
      · -- the largest of the other elements
        have hx := max'_mem _ hne
        set x := (S.erase y).max' hne
        obtain ⟨hxy, hxS⟩ := mem_erase.1 hx
        have hlt : x < y := lt_of_le_of_ne (hr _ _ (h3 x hxS)) hxy
        have h5 := ih x hlt (S.erase y)
          (fun a ha b hb => h1 a (mem_of_mem_erase ha) b (mem_of_mem_erase hb)) hx fun a ha => by
            rcases h1 a (mem_of_mem_erase ha) x hxS with h | h
            · exact h
            · rw [le_antisymm (le_max' _ a ha) (hr _ _ h)]; exact hrefl _
        have h6 := depth_lt hlt (h3 x hxS)
        have h7 := card_erase_add_one h2
        omega

/-! ### Sums of smallest values -/

theorem sum_perm {ι : Type*} (π : Equiv.Perm ι) (A : Finset ι) (f : ι → ℕ) :
    ∑ i ∈ A, f (π i) = ∑ x ∈ A.map π.toEmbedding, f x := (sum_map A π.toEmbedding f).symm

/-- A set below its complement has the smallest sum among the sets of its size. -/
theorem sum_le_of_lower {ι : Type*} [DecidableEq ι] {f : ι → ℕ} {S T : Finset ι}
    (hS : ∀ x ∈ S, ∀ y ∉ S, f x ≤ f y) (hcard : S.card = T.card) :
    ∑ x ∈ S, f x ≤ ∑ x ∈ T, f x := by
  have h1 : (S \ T).card = (T \ S).card := card_sdiff_comm hcard
  have h2 : ∑ x ∈ S \ T, f x ≤ ∑ x ∈ T \ S, f x := by
    rcases (S \ T).eq_empty_or_nonempty with h0 | hne
    · rw [h0]; simp
    · obtain ⟨x, hx, hmax⟩ := exists_max_image _ f hne
      calc ∑ x ∈ S \ T, f x ≤ (S \ T).card * f x := by
            rw [← smul_eq_mul]; exact sum_le_card_nsmul _ _ _ hmax
        _ = (T \ S).card * f x := by rw [h1]
        _ ≤ ∑ x ∈ T \ S, f x := by
            rw [← smul_eq_mul]
            exact card_nsmul_le_sum _ _ _ fun y hy =>
              hS x (mem_sdiff.1 hx).1 y (mem_sdiff.1 hy).2
  rw [← sum_inter_add_sum_sdiff S T f, ← sum_inter_add_sum_sdiff T S f, inter_comm T S]
  omega

/-- The first `k` places. -/
def firstPlaces (m k : ℕ) : Finset (Fin m) := univ.filter fun i => (i : ℕ) < k

theorem mem_firstPlaces {k : ℕ} {i : Fin m} : i ∈ firstPlaces m k ↔ (i : ℕ) < k := by
  simp [firstPlaces]

theorem card_firstPlaces {k : ℕ} (hk : k ≤ m) : (firstPlaces m k).card = k := by
  have h : firstPlaces m k = univ.map (Fin.castLEEmb hk) := by
    ext i
    simp only [mem_firstPlaces, mem_map, mem_univ, true_and]
    exact ⟨fun h => ⟨⟨i, h⟩, rfl⟩, fun ⟨j, hj⟩ => hj ▸ j.2⟩
  rw [h, card_map, card_fin]

/-- The sum of the `k` smallest values of `f`. -/
def smallSum (f : Fin m → ℕ) (k : ℕ) : ℕ := ∑ i ∈ firstPlaces m k, f (Tuple.sort f i)

/-- Any increasing rearrangement gives the same partial sums. -/
theorem smallSum_eq {f : Fin m → ℕ} {τ : Equiv.Perm (Fin m)} (hτ : Monotone (f ∘ τ)) (k : ℕ) :
    smallSum f k = ∑ i ∈ firstPlaces m k, f (τ i) := by
  have h : f ∘ Tuple.sort f = f ∘ τ := Tuple.unique_monotone (Tuple.monotone_sort f) hτ
  exact sum_congr rfl fun i _ => congrFun h i

theorem lower_sort (f : Fin m → ℕ) (k : ℕ) :
    ∀ x ∈ (firstPlaces m k).map (Tuple.sort f).toEmbedding,
      ∀ y ∉ (firstPlaces m k).map (Tuple.sort f).toEmbedding, f x ≤ f y := by
  intro x hx y hy
  obtain ⟨i, hi, rfl⟩ := mem_map.1 hx
  obtain ⟨j, rfl⟩ := (Tuple.sort f).surjective y
  have hj : ¬ (j : ℕ) < k := fun h =>
    hy (mem_map.2 ⟨j, mem_firstPlaces.2 h, rfl⟩)
  exact Tuple.monotone_sort f (Fin.le_def.2 (by have := mem_firstPlaces.1 hi; omega))

theorem smallSum_le {f : Fin m → ℕ} (k : ℕ) (π : Equiv.Perm (Fin m)) :
    smallSum f k ≤ ∑ i ∈ firstPlaces m k, f (π i) := by
  rw [smallSum, sum_perm, sum_perm]
  exact sum_le_of_lower (lower_sort f k) (by rw [card_map, card_map])

theorem smallSum_lt {f : Fin m → ℕ} (hf : ∀ x, 1 ≤ f x) {k l : ℕ} (hkl : k < l) (hl : l ≤ m) :
    smallSum f k < smallSum f l := by
  refine sum_lt_sum_of_subset (i := ⟨k, by omega⟩)
    (fun i hi => mem_firstPlaces.2 ((mem_firstPlaces.1 hi).trans hkl))
    (mem_firstPlaces.2 hkl) (by simp [mem_firstPlaces]) (hf _) fun _ _ _ => Nat.zero_le _

/-! ### Block numbers -/

/-- The number of the decreasing block that contains the place `j`. -/
def block (δ : ℕ → ℕ) (j : ℕ) : ℤ := j + 1 - ∑ i ∈ range j, (δ i : ℤ)

theorem block_succ (δ : ℕ → ℕ) (j : ℕ) : block δ (j + 1) = block δ j + (1 - δ j) := by
  rw [block, block, sum_range_succ]; push_cast; ring

theorem sum_block (δ : ℕ → ℕ) (k : ℕ) : ∑ j ∈ range k, block δ j =
    ((k + 1).choose 2 : ℕ) + ∑ i ∈ range k, ((i : ℤ) + 1 - k) * δ i := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 : ((k + 1 + 1).choose 2 : ℕ) = (k + 1) + (k + 1).choose 2 := by
      rw [Nat.choose_succ_succ' (k + 1) 1, Nat.choose_one_right]
    have h2 : ∑ i ∈ range k, ((i : ℤ) + 1 - (k + 1 : ℕ)) * δ i =
        ∑ i ∈ range k, ((i : ℤ) + 1 - k) * δ i - ∑ i ∈ range k, (δ i : ℤ) := by
      rw [← sum_sub_distrib]
      exact sum_congr rfl fun i _ => by push_cast; ring
    rw [sum_range_succ, ih, h1, sum_range_succ _ k, h2, block]
    push_cast; ring

theorem descent_le_one (π : Equiv.Perm (Fin m)) (i : ℕ) : descent π i ≤ 1 := by
  unfold descent; split_ifs <;> omega

theorem descent_eq_zero (π : Equiv.Perm (Fin m)) {i : ℕ} (hi : m ≤ i + 1) : descent π i = 0 := by
  unfold descent; rw [if_neg]; rintro ⟨h, -⟩; omega

/-- `maj π - k des π`, as one sum over any long enough range. -/
theorem maj_sub_des (π : Equiv.Perm (Fin m)) (k : ℤ) {N : ℕ} (hN : m - 1 ≤ N) :
    (maj (descent π) m : ℤ) - k * des (descent π) m =
      ∑ i ∈ range N, ((i : ℤ) + 1 - k) * descent π i := by
  have h1 : ∑ i ∈ range N, ((i : ℤ) + 1 - k) * descent π i =
      ∑ i ∈ range (m - 1), ((i : ℤ) + 1 - k) * descent π i := by
    refine (sum_subset (range_subset_range.2 hN) fun i _ hi => ?_).symm
    rw [descent_eq_zero π (by have := mt mem_range.2 hi; omega)]; simp
  rw [h1, maj, des]
  push_cast
  rw [mul_sum, ← sum_sub_distrib]
  exact sum_congr rfl fun i _ => by ring

/-- The left side of the inequality is at least the sum of the first `k` block numbers, with
equality if there is no descent after the place `k`. -/
theorem sum_block_le (π : Equiv.Perm (Fin m)) {k : ℕ} (hk : k ≤ m) :
    ∑ j ∈ range k, block (descent π) j ≤
        maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) ∧
      ((∀ i, k ≤ i → descent π i = 0) → ∑ j ∈ range k, block (descent π) j =
        maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ)) := by
  have h1 := maj_sub_des π k (Nat.sub_le m 1)
  have h2 : ∑ i ∈ range m, ((i : ℤ) + 1 - k) * descent π i =
      ∑ i ∈ range k, ((i : ℤ) + 1 - k) * descent π i +
        ∑ i ∈ range m \ range k, ((i : ℤ) + 1 - k) * descent π i := by
    rw [add_comm, sum_sdiff (range_subset_range.2 hk)]
  rw [sum_block, h1, h2]
  constructor
  · have : 0 ≤ ∑ i ∈ range m \ range k, ((i : ℤ) + 1 - k) * descent π i :=
      sum_nonneg fun i hi => mul_nonneg (by
        have := (mem_sdiff.1 hi).2; rw [mem_range] at this; omega) (Int.natCast_nonneg _)
    linarith
  · intro h
    have h3 : ∑ i ∈ range m \ range k, ((i : ℤ) + 1 - k) * descent π i = 0 :=
      sum_eq_zero fun i hi => by
        rw [h i (by have := (mem_sdiff.1 hi).2; rw [mem_range] at this; omega)]; simp
    rw [h3]; ring

theorem block_mono (π : Equiv.Perm (Fin m)) {i j : ℕ} (hij : i ≤ j) :
    block (descent π) i ≤ block (descent π) j := by
  induction j, hij using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih =>
    have := descent_le_one π j
    rw [block_succ]; omega

/-- If the label at `j` is larger than the label at an earlier place `i`, the block changes. -/
theorem block_lt (π : Equiv.Perm (Fin m)) {i j : Fin m} (hij : i < j) (h : π i < π j) :
    block (descent π) i < block (descent π) j := by
  by_contra hcon
  have heq : ∀ l : ℕ, (i : ℕ) ≤ l → l ≤ j → block (descent π) l = block (descent π) i :=
    fun l h1 h2 => le_antisymm ((block_mono π h2).trans (not_lt.1 hcon)) (block_mono π h1)
  have hdesc : ∀ l (hl : l < m), (i : ℕ) ≤ l → l ≤ j → π ⟨l, hl⟩ ≤ π i := by
    intro l hl h1
    induction l, h1 using Nat.le_induction with
    | base => intro _; exact le_rfl
    | succ l h1 ih =>
      intro h2
      have h3 := block_succ (descent π) l
      rw [heq l h1 (by omega), heq (l + 1) (by omega) h2] at h3
      have h4 : descent π l ≠ 0 := by omega
      unfold descent at h4
      split_ifs at h4 with h5
      · obtain ⟨_, h5⟩ := h5
        exact h5.le.trans (ih (by omega) (by omega))
      · exact absurd rfl h4
  exact absurd h (not_lt.2 (hdesc j j.2 (Fin.le_def.1 hij.le) le_rfl))

/-- The depth of an entry is at most the number of its block. -/
theorem depth_le_block {π : Equiv.Perm (Fin m)} (hπ : π ∈ linearExtensions r) (j : Fin m) :
    (depth r (π j) : ℤ) ≤ block (descent π) j := by
  induction j using WellFoundedLT.induction with
  | ind j ih =>
    by_cases h : 1 < depth r (π j)
    · obtain ⟨x, hx, hrx, hd⟩ := exists_pred h
      obtain ⟨i, rfl⟩ := π.surjective x
      have hij : i < j := lt_of_le_of_ne (mem_linearExtensions.1 hπ i j hrx) fun h => by
        rw [h] at hx; exact lt_irrefl _ hx
      have h1 := ih i hij
      have h2 := block_lt π hij hx
      rw [hd]; push_cast; omega
    · have h1 := block_mono π (Nat.zero_le j)
      have h2 : block (descent π) 0 = 1 := by simp [block]
      omega

theorem sum_firstPlaces {M : Type*} [AddCommMonoid M] {k : ℕ} (hk : k ≤ m) (f : ℕ → M) :
    ∑ i ∈ firstPlaces m k, f i = ∑ i ∈ range k, f i := by
  refine (sum_map (firstPlaces m k) Fin.valEmbedding f).symm.trans (sum_congr ?_ fun _ _ => rfl)
  ext i
  simp only [mem_map, mem_firstPlaces, mem_range, Fin.valEmbedding_apply]
  exact ⟨fun ⟨j, hj, h⟩ => h ▸ hj, fun h => ⟨⟨i, by omega⟩, h, rfl⟩⟩

/-- **Kim and Song, Proposition 3.4: the inequality.** -/
theorem sum_sort_le {π : Equiv.Perm (Fin m)} (hπ : π ∈ linearExtensions r) {k : ℕ} (hk : k ≤ m) :
    (smallSum (depth r) k : ℤ) ≤
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) := by
  refine le_trans ?_ (sum_block_le π hk).1
  rw [← sum_firstPlaces hk]
  refine le_trans (Int.ofNat_le.2 (smallSum_le k π)) ?_
  push_cast
  exact sum_le_sum fun i _ => depth_le_block hπ i

/-! ### Equality -/

/-- Let `S` contain `k` elements, none deeper than an element outside `S`. List `S` first, by
increasing depth and with decreasing labels in each depth, and then the others with increasing
labels. This linear extension gives equality. -/
theorem exists_of_lower (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (hk : k ≤ m) {S : Finset (Fin m)}
    (hScard : S.card = k) (hS : ∀ x ∈ S, ∀ y ∉ S, depth r x ≤ depth r y) :
    ∃ π ∈ linearExtensions r, (∀ i : Fin m, π i ∈ S ↔ (i : ℕ) < k) ∧
      (∀ i, k ≤ i → descent π i = 0) ∧ (smallSum (depth r) k : ℤ) =
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) := by
  -- depth first, then decreasing labels
  let μ : Fin m → ℕ := fun x => depth r x * m + (m - 1 - x)
  have hμ : ∀ x y, depth r x < depth r y → μ x < μ y := fun x y h => by
    have h1 : (depth r x + 1) * m ≤ depth r y * m := Nat.mul_le_mul_right m h
    have := x.2
    simp only [μ]; rw [add_mul, one_mul] at h1; omega
  have hμ' : ∀ x y, depth r x = depth r y → x < y → μ y < μ x := fun x y h hxy => by
    have := y.2; have := Fin.lt_def.1 hxy
    simp only [μ, h]; omega
  have hμd : ∀ x y, μ x ≤ μ y → depth r x ≤ depth r y := fun x y h => by
    by_contra hcon; exact absurd (hμ y x (not_le.1 hcon)) (not_lt.2 h)
  have hμinj : Function.Injective μ := fun x y h => by
    have hd := le_antisymm (hμd x y h.le) (hμd y x h.ge)
    rcases lt_trichotomy x y with hxy | hxy | hxy
    · exact absurd (hμ' x y hd hxy) (by rw [h]; exact lt_irrefl _)
    · exact hxy
    · exact absurd (hμ' y x hd.symm hxy) (by rw [h]; exact lt_irrefl _)
  -- the elements of `S` first, then the others with increasing labels
  obtain ⟨B, hB⟩ : ∃ B, ∀ x, μ x < B := ⟨univ.sup μ + 1, fun x =>
    Nat.lt_succ_of_le (le_sup (mem_univ x))⟩
  let κ : Fin m → ℕ := fun x => if x ∈ S then μ x else B + x
  have hκin : ∀ x ∈ S, κ x = μ x := fun x hx => if_pos hx
  have hκout : ∀ x ∉ S, κ x = B + x := fun x hx => if_neg hx
  have hκinj : Function.Injective κ := fun x y h => by
    by_cases hx : x ∈ S <;> by_cases hy : y ∈ S
    · rw [hκin x hx, hκin y hy] at h; exact hμinj h
    · rw [hκin x hx, hκout y hy] at h; have := hB x; omega
    · rw [hκout x hx, hκin y hy] at h; have := hB y; omega
    · rw [hκout x hx, hκout y hy] at h; exact Fin.ext (by omega)
  let π := Tuple.sort κ
  have hπ : StrictMono (κ ∘ π) :=
    (Tuple.monotone_sort κ).strictMono_of_injective (hκinj.comp π.injective)
  have hmem : ∀ i : Fin m, π i ∈ S ↔ (i : ℕ) < k := by
    have hsub : (univ.filter fun i => π i ∈ S) ⊆ firstPlaces m k := by
      intro i hi
      have hi := (mem_filter.1 hi).2
      have h1 : (firstPlaces m (i + 1)).map π.toEmbedding ⊆ S := by
        intro x hx
        obtain ⟨j, hj, rfl⟩ := mem_map.1 hx
        by_contra hjS
        have hjS : π j ∉ S := hjS
        have h2 : κ (π j) ≤ κ (π i) := hπ.monotone (Fin.le_def.2 (by
          have := mem_firstPlaces.1 hj; omega))
        rw [hκin _ hi, hκout _ hjS] at h2
        have := hB (π i); omega
      have h2 := card_le_card h1
      rw [card_map, card_firstPlaces i.2, hScard] at h2
      exact mem_firstPlaces.2 h2
    have hcard : (univ.filter fun i => π i ∈ S).card = k := by
      rw [← hScard, ← card_map π.toEmbedding]
      congr 1
      ext x
      simp only [mem_map, mem_filter, mem_univ, true_and]
      exact ⟨fun ⟨i, hi, h⟩ => h ▸ hi, fun hx => ⟨π.symm x, by simpa using hx, by simp⟩⟩
    have heq := eq_of_subset_of_card_le hsub (by rw [hcard, card_firstPlaces hk])
    intro i
    have := Finset.ext_iff.1 heq i
    simpa [mem_firstPlaces] using this
  have hext : π ∈ linearExtensions r := by
    refine mem_linearExtensions.2 fun i j hij => ?_
    rcases (hr _ _ hij).eq_or_lt with h | h
    · exact (π.injective h).le
    · refine (hπ.lt_iff_lt.1 ?_).le
      have hd := hμ _ _ (depth_lt h hij)
      show κ (π i) < κ (π j)
      by_cases hi : π i ∈ S <;> by_cases hj : π j ∈ S
      · rwa [hκin _ hi, hκin _ hj]
      · rw [hκin _ hi, hκout _ hj]; have := hB (π i); omega
      · exact absurd (hS _ hj _ hi) (not_le.2 (depth_lt h hij))
      · rw [hκout _ hi, hκout _ hj]; have := Fin.lt_def.1 h; omega
  have hlate : ∀ i, k ≤ i → descent π i = 0 := fun i hi => by
    unfold descent
    rw [if_neg]
    rintro ⟨h, hlt⟩
    have h1 : κ (π ⟨i, by omega⟩) < κ (π ⟨i + 1, h⟩) := hπ (Fin.lt_def.2 (Nat.lt_succ_self i))
    rw [hκout _ (mt (hmem _).1 (by simpa using hi)),
      hκout _ (mt (hmem _).1 (by simp; omega))] at h1
    have := Fin.lt_def.1 hlt; omega
  have hblock : ∀ j (hj : j < m), j < k → block (descent π) j ≤ depth r (π ⟨j, hj⟩) := by
    intro j
    induction j with
    | zero =>
      intro hj _
      have := one_le_depth (r := r) (π ⟨0, hj⟩)
      have h2 : block (descent π) 0 = 1 := by simp [block]
      omega
    | succ j ih =>
      intro hj hjk
      have h1 := ih (by omega) (by omega)
      have h2 : κ (π ⟨j, by omega⟩) < κ (π ⟨j + 1, hj⟩) := hπ (Fin.lt_def.2 (Nat.lt_succ_self j))
      rw [hκin _ ((hmem _).2 (by simp; omega)), hκin _ ((hmem _).2 hjk)] at h2
      have h3 := hμd _ _ h2.le
      rw [block_succ]
      by_cases hd : descent π j = 0
      · have h4 : π ⟨j, by omega⟩ < π ⟨j + 1, hj⟩ := by
          refine lt_of_le_of_ne (not_lt.1 fun h => ?_) (π.injective.ne (by simp))
          unfold descent at hd
          rw [if_pos ⟨hj, h⟩] at hd
          exact one_ne_zero hd
        have h5 : depth r (π ⟨j, by omega⟩) ≠ depth r (π ⟨j + 1, hj⟩) := fun h =>
          absurd (hμ' _ _ h h4) (not_lt.2 h2.le)
        rw [hd]; push_cast; omega
      · have := descent_le_one π j
        have h4 : descent π j = 1 := by omega
        rw [h4]; push_cast; omega
  refine ⟨π, hext, hmem, hlate, le_antisymm (sum_sort_le hext hk) ?_⟩
  rw [← (sum_block_le π hk).2 hlate, ← sum_firstPlaces hk]
  refine le_trans (sum_le_sum fun i hi => hblock i i.2 (mem_firstPlaces.1 hi)) ?_
  rw [← Nat.cast_sum]
  refine Nat.cast_le.2 ?_
  -- `S` has the smallest sum
  have h1 : ∑ i ∈ firstPlaces m k, depth r (π i) = ∑ x ∈ S, depth r x := by
    rw [sum_perm]
    refine sum_congr ?_ fun _ _ => rfl
    ext x
    simp only [mem_map, mem_firstPlaces]
    exact ⟨fun ⟨i, hi, h⟩ => h ▸ (hmem i).2 hi, fun hx =>
      ⟨π.symm x, (hmem _).1 (by simpa using hx), by simp⟩⟩
  show ∑ i ∈ firstPlaces m k, depth r (π i) ≤ _
  rw [h1, smallSum, sum_perm]
  exact sum_le_of_lower hS
    (by rw [hScard, card_map, card_firstPlaces hk])

/-- A linear extension without a descent after the place `k` has at most `k` descents. -/
theorem des_le_of_late {π : Equiv.Perm (Fin m)} {k : ℕ} (h : ∀ i, k ≤ i → descent π i = 0) :
    des (descent π) m ≤ k := by
  have h1 : des (descent π) m ≤ ∑ i ∈ range k, 1 := by
    rw [des]
    refine le_trans (sum_le_sum_of_ne_zero fun i _ hi => ?_)
      (sum_le_sum fun i _ => descent_le_one π i)
    exact mem_range.2 (not_le.1 fun h' => hi (h i h'))
  simpa using h1

/-- **Equality occurs**, for a linear extension with at most `k` descents. -/
theorem exists_eq (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (hk : k ≤ m) :
    ∃ π ∈ linearExtensions r, des (descent π) m ≤ k ∧ (smallSum (depth r) k : ℤ) =
      maj (descent π) m - k * des (descent π) m + ((k + 1).choose 2 : ℕ) := by
  obtain ⟨π, hπ, -, h, he⟩ := exists_of_lower (r := r) hr hk
    (S := (firstPlaces m k).map (Tuple.sort (depth r)).toEmbedding)
    (by rw [card_map, card_firstPlaces hk]) (lower_sort _ _)
  exact ⟨π, hπ, des_le_of_late h, he⟩

end MathlibExt.LinearExtensionMajorIndex
