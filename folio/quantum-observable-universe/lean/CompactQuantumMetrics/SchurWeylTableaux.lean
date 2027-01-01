import CompactQuantumMetrics.OqSLStrandEndomorphisms
import BraidKnotOctonion.SchenstedPartitionShape
import HeckeTemperleyLieb.SytMathlibBridge

/-!
# Lattice words are standard tableaux

A word of length `M` in the letters `0, …, n - 1` is a lattice word if every beginning of it contains at least as many letters `x`
as letters `x + 1`, for every `x`. Write the position `k` into the row with the number `c k`, each time in the next free column.

* `card_lat`: for a Young diagram `μ` with `M` cells and at most `n` rows this identifies the lattice words with `μ.rowLen x` letters
  `x`, for every `x`, with the standard tableaux of shape `μ`.
* `card_latPair`: **the pairs of lattice words of the same content are as many as the pairs of standard tableaux of the same shape**,
  `∑ (number of standard tableaux of shape λ)²` over the partitions `λ` of `M` with at most `n` parts.

This is combinatorics of finite words; no ring and no parameter occurs.
-/

set_option autoImplicit false

namespace QuantumSchurWeyl

open Finset Function QOU.AlgebraicSubstrate.OqMat.WordTower QOU.Mathlib

variable {n M : ℕ}

theorem cnt_mono (c : W n M) (x : Fin n) {s t : ℕ} (h : s ≤ t) : cnt c s x ≤ cnt c t x :=
  card_le_card fun k hk => by
    rw [mem_filter] at hk ⊢
    exact ⟨hk.1, hk.2.1.trans_le h, hk.2.2⟩

theorem cnt_lt (c : W n M) (k : Fin M) {t : ℕ} (h : (k : ℕ) < t) : cnt c k (c k) < cnt c t (c k) := by
  have h1 := cnt_succ c k (c k)
  rw [ite_eq_left rfl] at h1
  have h2 := cnt_mono c (c k) (Nat.succ_le_of_lt h)
  have h3 : cnt c (k + 1) (c k) = cnt c k.1.succ (c k) := rfl
  omega

/-- The cell of the position `k`. -/
def cell (c : W n M) (k : Fin M) : ℕ × ℕ := (c k, cnt c k (c k))

theorem cell_injective (c : W n M) : Injective (cell c) := by
  have h : ∀ k l : Fin M, k < l → cell c k ≠ cell c l := fun k l hkl he => by
    have h1 : c k = c l := Fin.ext (congrArg Prod.fst he)
    have h2 : cnt c k (c k) = cnt c l (c l) := congrArg Prod.snd he
    have h3 := cnt_lt c k (t := l) hkl
    rw [← h1] at h2
    omega
  intro k l he
  rcases lt_trichotomy k l with h1 | h1 | h1
  · exact absurd he (h k l h1)
  · exact h1
  · exact absurd he.symm (h l k h1)

/-- The word has `μ.rowLen x` letters `x`, for every `x`. -/
def HasShape (μ : YoungDiagram) (c : W n M) : Prop := ∀ x : Fin n, cnt c M x = μ.rowLen x

theorem cell_mem {μ : YoungDiagram} {c : W n M} (h : HasShape μ c) (k : Fin M) : cell c k ∈ μ :=
  YoungDiagram.mem_iff_lt_rowLen.2 ((cnt_lt c k k.2).trans_eq (h (c k)))

theorem exists_cell {μ : YoungDiagram} (hμ : μ.cells.card = M) {c : W n M} (h : HasShape μ c) {i j : ℕ} (hij : (i, j) ∈ μ) :
    ∃ k, cell c k = (i, j) := by
  have h1 : univ.image (cell c) = μ.cells := eq_of_subset_of_card_le
    (fun x hx => by
      obtain ⟨k, -, rfl⟩ := mem_image.1 hx
      exact cell_mem h k)
    (by rw [card_image_of_injective _ (cell_injective c), card_univ, Fintype.card_fin, hμ])
  have h2 : (i, j) ∈ univ.image (cell c) := by rw [h1]; exact hij
  obtain ⟨k, -, hk⟩ := mem_image.1 h2
  exact ⟨k, hk⟩

/-- The standard tableau of a lattice word. -/
noncomputable def tab {μ : YoungDiagram} (hμ : μ.cells.card = M) (c : W n M) (hc : Lat c) (h : HasShape μ c) :
    QOU.BraidKnot.StandardYoungTableau μ where
  entry i j := open Classical in if hij : (i, j) ∈ μ then (exists_cell hμ h hij).choose else 0
  lt_card i j hij := by
    rw [dite_eq_left hij]; exact (Fin.is_lt _).trans_eq hμ.symm
  zero_off i j hij := dite_eq_right hij
  inj_on i j i' j' hij hij' he := by
    rw [dite_eq_left hij, dite_eq_left hij'] at he
    have h1 := (exists_cell hμ h hij).choose_spec
    rw [Fin.ext he, (exists_cell hμ h hij').choose_spec] at h1
    exact ⟨(congrArg Prod.fst h1).symm, (congrArg Prod.snd h1).symm⟩
  row_strict i j hij := by
    have hij' : (i, j) ∈ μ := μ.up_left_mem le_rfl (Nat.le_succ j) hij
    rw [dite_eq_left hij, dite_eq_left hij']
    have h1 := (exists_cell hμ h hij').choose_spec
    have h2 := (exists_cell hμ h hij).choose_spec
    generalize (exists_cell hμ h hij').choose = k at h1 ⊢
    generalize (exists_cell hμ h hij).choose = l at h2 ⊢
    by_contra hlt
    have h3 : c k = c l := Fin.ext ((congrArg Prod.fst h1).trans (congrArg Prod.fst h2).symm)
    have h4 : cnt c k (c k) = j := congrArg Prod.snd h1
    have h5 : cnt c l (c l) = j + 1 := congrArg Prod.snd h2
    have h6 := cnt_mono c (c k) (not_lt.1 hlt)
    rw [h3] at h4 h6
    omega
  col_strict i j hij := by
    have hij' : (i, j) ∈ μ := μ.up_left_mem (Nat.le_succ i) le_rfl hij
    rw [dite_eq_left hij, dite_eq_left hij']
    have h1 := (exists_cell hμ h hij').choose_spec
    have h2 := (exists_cell hμ h hij).choose_spec
    generalize (exists_cell hμ h hij').choose = k at h1 ⊢
    generalize (exists_cell hμ h hij).choose = l at h2 ⊢
    by_contra hlt
    have h3 : (c k : ℕ) = i := congrArg Prod.fst h1
    have h3' : (c l : ℕ) = i + 1 := congrArg Prod.fst h2
    have h4 : cnt c k (c k) = j := congrArg Prod.snd h1
    have h5 : cnt c l (c l) = j := congrArg Prod.snd h2
    have h6 := hc (l + 1) (c k) (c l) (by omega)
    have h7 := cnt_lt c l (t := l + 1) (Nat.lt_succ_self _)
    have hne : l ≠ k := fun e => by rw [e, h3] at h3'; omega
    have h8 : (l : ℕ) + 1 ≤ k := Nat.lt_of_le_of_ne (not_lt.1 hlt) fun e => hne (Fin.ext e)
    have h9 := cnt_mono c (c k) h8
    omega

theorem tab_entry {μ : YoungDiagram} (hμ : μ.cells.card = M) (c : W n M) (hc : Lat c) (h : HasShape μ c) (k : Fin M) :
    (tab hμ c hc h).entry (cell c k).1 (cell c k).2 = k := by
  have h1 : ((cell c k).1, (cell c k).2) ∈ μ := cell_mem h k
  change (if hij : ((cell c k).1, (cell c k).2) ∈ μ then ((exists_cell hμ h hij).choose : ℕ) else 0) = k
  rw [dite_eq_left h1]
  exact congrArg Fin.val (cell_injective c (exists_cell hμ h h1).choose_spec)

theorem exists_entry {μ : YoungDiagram} (T : QOU.BraidKnot.StandardYoungTableau μ) {k : ℕ} (hk : k < μ.cells.card) :
    ∃ p : ℕ × ℕ, p ∈ μ ∧ T.entry p.1 p.2 = k := by
  have h1 : μ.cells.image (fun p => T.entry p.1 p.2) = range μ.cells.card := eq_of_subset_of_card_le
    (fun x hx => by
      obtain ⟨p, hp, rfl⟩ := mem_image.1 hx
      exact mem_range.2 (T.lt_card _ _ hp))
    (by
      rw [card_range, card_image_of_injOn]
      intro p hp p' hp' he
      have h2 := T.inj_on p.1 p.2 p'.1 p'.2 hp hp' he
      exact Prod.ext h2.1 h2.2)
  have h2 : k ∈ μ.cells.image fun p => T.entry p.1 p.2 := by rw [h1]; exact mem_range.2 hk
  obtain ⟨p, hp, h3⟩ := mem_image.1 h2
  exact ⟨p, hp, h3⟩

theorem entry_lt_iff {μ : YoungDiagram} (T : QOU.BraidKnot.StandardYoungTableau μ) {i j j' : ℕ} (h : (i, j) ∈ μ) (h' : (i, j') ∈ μ) :
    T.entry i j < T.entry i j' ↔ j < j' := by
  refine ⟨fun hlt => ?_, fun hlt => QOU.BraidKnot.row_mono T i hlt h'⟩
  by_contra hj
  rcases (not_lt.1 hj).eq_or_lt with h1 | h1
  · rw [h1] at hlt; exact lt_irrefl _ hlt
  · exact lt_asymm hlt (QOU.BraidKnot.row_mono T i h1 h)

/-- Every standard tableau comes from a lattice word. -/
theorem exists_word {μ : YoungDiagram} (hμ : μ.cells.card = M) (hn : ∀ p ∈ μ, p.1 < n) (T : QOU.BraidKnot.StandardYoungTableau μ) :
    ∃ c : W n M, Lat c ∧ HasShape μ c ∧ ∀ k, cell c k ∈ μ ∧ T.entry (cell c k).1 (cell c k).2 = k := by
  have hex : ∀ k : Fin M, ∃ p : ℕ × ℕ, p ∈ μ ∧ T.entry p.1 p.2 = k := fun k => exists_entry T (k.2.trans_eq hμ.symm)
  choose p hp hk using hex
  let c : W n M := fun k => ⟨(p k).1, hn _ (hp k)⟩
  -- the letters `x` before `t` are the cells of the row `x` with an entry below `t`
  have hcnt : ∀ (t : ℕ) (x : Fin n), cnt c t x = #{j ∈ range (μ.rowLen x) | T.entry x j < t} := fun t x => by
    refine card_bij (fun k _ => (p k).2) (fun k h => ?_) (fun k h l h' he => ?_) (fun j h => ?_)
    · rw [mem_filter] at h ⊢
      have h1 : (p k).1 = x := congrArg Fin.val h.2.2
      refine ⟨mem_range.2 (YoungDiagram.mem_iff_lt_rowLen.1 (by rw [← h1]; exact hp k)), ?_⟩
      rw [← h1, hk]; exact h.2.1
    · have h1 : (p k).1 = x := congrArg Fin.val (mem_filter.1 h).2.2
      have h2 : (p l).1 = x := congrArg Fin.val (mem_filter.1 h').2.2
      refine Fin.ext ?_
      rw [← hk k, ← hk l, h1, h2]
      exact congrArg _ he
    · rw [mem_filter, mem_range] at h
      have h1 : ((x : ℕ), j) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.2 h.1
      have h2 : T.entry x j < M := (T.lt_card _ _ h1).trans_eq hμ
      have h3 := T.inj_on _ _ _ _ (hp ⟨_, h2⟩) h1 (hk ⟨_, h2⟩)
      exact ⟨⟨_, h2⟩, mem_filter.2 ⟨mem_univ _, h.2, Fin.ext h3.1⟩, h3.2⟩
  have hcell : ∀ k, cell c k = p k := fun k => by
    refine Prod.ext rfl ?_
    change cnt c k (c k) = (p k).2
    have h1 : ∀ j ∈ range (μ.rowLen (p k).1), (T.entry (p k).1 j < k ↔ j < (p k).2) := fun j hj => by
      rw [← hk k]
      exact entry_lt_iff T (YoungDiagram.mem_iff_lt_rowLen.2 (mem_range.1 hj)) (hp k)
    rw [hcnt]
    change #{j ∈ range (μ.rowLen (p k).1) | T.entry (p k).1 j < k} = _
    rw [filter_congr h1]
    have h2 : ({j ∈ range (μ.rowLen (p k).1) | j < (p k).2} : Finset ℕ) = range (p k).2 := by
      ext j
      have h3 : (p k).2 < μ.rowLen (p k).1 := YoungDiagram.mem_iff_lt_rowLen.1 (hp k)
      simp only [mem_filter, mem_range]
      omega
    rw [h2, card_range]
  refine ⟨c, fun t x y hxy => ?_, fun x => ?_, fun k => ?_⟩
  · rw [hcnt, hcnt]
    refine card_le_card fun j hj => ?_
    rw [mem_filter, mem_range] at hj ⊢
    have h1 : ((x : ℕ) + 1, j) ∈ μ := by rw [hxy]; exact YoungDiagram.mem_iff_lt_rowLen.2 hj.1
    have h2 := T.col_strict x j h1
    rw [hxy] at h2
    exact ⟨YoungDiagram.mem_iff_lt_rowLen.1 (μ.up_left_mem (Nat.le_succ _) le_rfl h1), h2.trans hj.2⟩
  · rw [hcnt, filter_true_of_mem, card_range]
    intro j hj
    exact (T.lt_card _ _ (YoungDiagram.mem_iff_lt_rowLen.2 (mem_range.1 hj))).trans_eq hμ
  · rw [hcell]; exact ⟨hp k, hk k⟩

/-- **The lattice words with row lengths `μ` are as many as the standard tableaux of shape `μ`.** -/
theorem card_lat {μ : YoungDiagram} (hμ : μ.cells.card = M) (hn : ∀ p ∈ μ, p.1 < n) :
    Nat.card {c : W n M // Lat c ∧ HasShape μ c} = numStandardYoungTableaux μ := by
  have h1 : Bijective fun c : {c : W n M // Lat c ∧ HasShape μ c} => tab hμ c.1 c.2.1 c.2.2 := by
    refine ⟨fun c d he => Subtype.ext (funext fun k => ?_), fun T => ?_⟩
    · have h1 := tab_entry hμ c.1 c.2.1 c.2.2 k
      have he' : tab hμ c.1 c.2.1 c.2.2 = tab hμ d.1 d.2.1 d.2.2 := he
      rw [he', ← tab_entry hμ d.1 d.2.1 d.2.2 k] at h1
      exact Fin.ext ((tab hμ d.1 d.2.1 d.2.2).inj_on _ _ _ _ (cell_mem c.2.2 k) (cell_mem d.2.2 k) h1).1
    · obtain ⟨c, hc, hs, hk⟩ := exists_word hμ hn T
      refine ⟨⟨c, hc, hs⟩, ?_⟩
      have h2 : ∀ i j, (tab hμ c hc hs).entry i j = T.entry i j := fun i j => by
        by_cases hij : (i, j) ∈ μ
        · obtain ⟨k, h3⟩ := exists_cell hμ hs hij
          have h4 := tab_entry hμ c hc hs k
          have h5 := (hk k).2
          rw [h3] at h4 h5
          exact h4.trans h5.symm
        · rw [(tab hμ c hc hs).zero_off i j hij, T.zero_off i j hij]
      change tab hμ c hc hs = T
      generalize tab hμ c hc hs = S at h2
      cases S; cases T
      congr
      exact funext fun i => funext fun j => h2 i j
  rw [Nat.card_congr (Equiv.ofBijective _ h1), ← QOU.BraidKnot.numSYT_eq_natCard, QOU.BraidKnot.numSYT_eq_numStandardYoungTableaux]

/-! ### Pairs -/

theorem lat_le {c : W n M} (hc : Lat c) (t : ℕ) : ∀ {x y : Fin n}, x ≤ y → cnt c t y ≤ cnt c t x := by
  have h : ∀ (k : ℕ) (x y : Fin n), (x : ℕ) + k = y → cnt c t y ≤ cnt c t x := by
    intro k
    induction k with
    | zero => intro x y hxy; rw [Fin.ext hxy]
    | succ k ih =>
      intro x y hxy
      exact (hc t ⟨x + k, by omega⟩ y hxy).trans (ih x ⟨x + k, by omega⟩ rfl)
  exact fun {x y} hxy => h (y - x) x y (by have : (x : ℕ) ≤ y := hxy; omega)

/-- The Young diagram whose rows are as long as the letters are frequent. -/
def shapeOf (c : W n M) (hc : Lat c) : YoungDiagram where
  cells := (univ : Finset (Fin n)).biUnion fun x => (range (cnt c M x)).image fun j => ((x : ℕ), j)
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ ⟨h1, h2⟩ h
    simp only [coe_biUnion, coe_image, Set.mem_iUnion, Set.mem_image, mem_coe, mem_univ, mem_range, Prod.mk.injEq, exists_prop,
      true_and] at h ⊢
    obtain ⟨x, k, hk, rfl, rfl⟩ := h
    have h1' : i' ≤ (x : ℕ) := h1
    have h2' : j' ≤ k := h2
    have hi : i' < n := h1'.trans_lt x.2
    exact ⟨⟨i', hi⟩, j', (h2'.trans_lt hk).trans_le (lat_le hc M (x := ⟨i', hi⟩) h1'), rfl, rfl⟩

theorem mem_shapeOf {c : W n M} {hc : Lat c} {i j : ℕ} : (i, j) ∈ shapeOf c hc ↔ ∃ x : Fin n, (x : ℕ) = i ∧ j < cnt c M x := by
  rw [← YoungDiagram.mem_cells]
  simp only [shapeOf, mem_biUnion, mem_image, mem_univ, mem_range, Prod.mk.injEq, true_and]
  exact ⟨fun ⟨x, k, h1, h2, h3⟩ => ⟨x, h2, h3 ▸ h1⟩, fun ⟨x, h1, h2⟩ => ⟨x, j, h2, h1, rfl⟩⟩

theorem hasShape_shapeOf (c : W n M) (hc : Lat c) : HasShape (shapeOf c hc) c := fun x => by
  have h : ∀ j, j < (shapeOf c hc).rowLen x ↔ j < cnt c M x := fun j => by
    rw [← YoungDiagram.mem_iff_lt_rowLen, mem_shapeOf]
    exact ⟨fun ⟨y, h1, h2⟩ => by rwa [← Fin.ext h1], fun h1 => ⟨x, rfl, h1⟩⟩
  exact (eq_of_forall_lt_iff h).symm

theorem HasShape.card {μ : YoungDiagram} (hn : ∀ p ∈ μ, p.1 < n) {c : W n M} (h : HasShape μ c) : μ.cells.card = M := by
  have h1 : univ.image (cell c) = μ.cells := by
    refine Subset.antisymm (fun x hx => ?_) fun p hp => ?_
    · obtain ⟨k, -, rfl⟩ := mem_image.1 hx
      exact cell_mem h k
    · -- the letter `p.1` occurs more than `p.2` times
      have h2 : p.2 < cnt c M ⟨p.1, hn p hp⟩ := by rw [h]; exact YoungDiagram.mem_iff_lt_rowLen.1 hp
      have h3 : ∀ t ≤ M, p.2 < cnt c t ⟨p.1, hn p hp⟩ → ∃ k, cell c k = p := by
        intro t
        induction t with
        | zero => intro _ h4; rw [cnt_zero] at h4; omega
        | succ t ih =>
          intro ht h4
          by_cases h5 : p.2 < cnt c t ⟨p.1, hn p hp⟩
          · exact ih (by omega) h5
          · have h6 := cnt_succ c ⟨t, ht⟩ ⟨p.1, hn p hp⟩
            change cnt c (t + 1) _ = cnt c t _ + _ at h6
            split_ifs at h6 with h7
            · refine ⟨⟨t, ht⟩, Prod.ext (congrArg Fin.val h7) ?_⟩
              change cnt c t (c ⟨t, ht⟩) = p.2
              rw [h7]; omega
            · omega
      obtain ⟨k, hk⟩ := h3 M le_rfl h2
      exact mem_image.2 ⟨k, mem_univ _, hk⟩
  rw [← h1, card_image_of_injective _ (cell_injective c), card_univ, Fintype.card_fin]

theorem HasShape.unique {μ ν : YoungDiagram} (hμ : ∀ p ∈ μ, p.1 < n) (hν : ∀ p ∈ ν, p.1 < n) {c : W n M} (h : HasShape μ c)
    (h' : HasShape ν c) : μ = ν := by
  refine YoungDiagram.ext (Finset.ext fun p => ?_)
  have h1 : ∀ {μ ν : YoungDiagram}, (∀ p ∈ μ, p.1 < n) → HasShape μ c → HasShape ν c → p ∈ μ → p ∈ ν := fun hμ h h' hp =>
    YoungDiagram.mem_iff_lt_rowLen.2 (by
      have h2 := YoungDiagram.mem_iff_lt_rowLen.1 hp
      rwa [← h ⟨p.1, hμ p hp⟩, h'] at h2)
  exact ⟨h1 hμ h h', h1 hν h' h⟩

theorem parts_card (p : Nat.Partition M) : p.parts.card ≤ n ↔ ∀ c ∈ partitionShape p, c.1 < n := by
  have h1 : (partitionShape p).rowLens = p.parts.sort (· ≥ ·) :=
    YoungDiagram.rowLens_ofRowLens_eq_self fun x hx => p.parts_pos ((Multiset.mem_sort _).mp hx)
  have h2 : p.parts.card = (partitionShape p).colLen 0 := by
    rw [← YoungDiagram.length_rowLens, h1, Multiset.length_sort]
  rw [h2]
  refine ⟨fun h c hc => ?_, fun h => ?_⟩
  · have h3 : (c.1, 0) ∈ partitionShape p := (partitionShape p).up_left_mem le_rfl (Nat.zero_le _) hc
    exact (YoungDiagram.mem_iff_lt_colLen.1 h3).trans_le h
  · by_contra h3
    exact lt_irrefl _ (h (n, 0) (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 h3)))

/-- **The pairs of lattice words of the same content, counted by standard tableaux.** -/
theorem card_latPair (n M : ℕ) :
    Nat.card (LatPair n M) = ∑ p : Nat.Partition M with p.parts.card ≤ n, numStandardYoungTableaux (partitionShape p) ^ 2 := by
  let I := {p : Nat.Partition M // p.parts.card ≤ n}
  let C : I → Type := fun p => {c : W n M // Lat c ∧ HasShape (partitionShape p.1) c}
  have hfin : ∀ p, Finite (C p) := fun p => Subtype.finite
  let f : (Σ p : I, C p × C p) → LatPair n M := fun x =>
    ⟨(x.2.1.1, x.2.2.1), x.2.1.2.1, x.2.2.2.1, fun y => (x.2.1.2.2 y).trans (x.2.2.2.2 y).symm⟩
  have hf : Bijective f := by
    refine ⟨?_, ?_⟩
    · rintro ⟨p, c, d⟩ ⟨p', c', d'⟩ he
      have h1 : c.1 = c'.1 := congrArg (fun z : LatPair n M => z.1.1) he
      have h2 : d.1 = d'.1 := congrArg (fun z : LatPair n M => z.1.2) he
      have h3 : p = p' := Subtype.ext (partitionShape_injective
        (HasShape.unique ((parts_card p.1).1 p.2) ((parts_card p'.1).1 p'.2) c.2.2 (by rw [h1]; exact c'.2.2)))
      subst h3
      rw [Subtype.ext h1, Subtype.ext h2]
    · rintro ⟨⟨c, d⟩, hc, hd, hcd⟩
      have h1 : ∀ p ∈ shapeOf c hc, p.1 < n := fun p hp => by
        obtain ⟨x, hx, -⟩ := mem_shapeOf.1 hp
        rw [← hx]; exact x.2
      obtain ⟨p, hp⟩ := exists_partitionShape_eq (shapeOf c hc) ((hasShape_shapeOf c hc).card h1)
      refine ⟨⟨⟨p, (parts_card p).2 (by rw [hp]; exact h1)⟩, ⟨c, hc, ?_⟩, ⟨d, hd, ?_⟩⟩, rfl⟩
      · rw [hp]; exact hasShape_shapeOf c hc
      · rw [hp]; exact fun x => (hcd x).symm.trans (hasShape_shapeOf c hc x)
  rw [← Nat.card_congr (Equiv.ofBijective f hf), Nat.card_sigma]
  have h1 : ∀ p : I, Nat.card (C p × C p) = numStandardYoungTableaux (partitionShape p.1) ^ 2 := fun p => by
    rw [Nat.card_prod, card_lat (partitionShape_card p.1) ((parts_card p.1).1 p.2), sq]
  rw [sum_congr rfl fun p _ => h1 p]
  exact (sum_subtype _ (fun p => by simp) fun p => numStandardYoungTableaux (partitionShape p) ^ 2).symm

end QuantumSchurWeyl
