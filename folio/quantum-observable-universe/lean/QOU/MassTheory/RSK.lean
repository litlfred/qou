import Mathlib.Data.List.Basic
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic
import BraidKnotOctonion.SchenstedRSKPairInjective

/-!
# Robinson–Schensted–Knuth Correspondence

Bijection: permutations of {1,...,k} ↔ pairs (P, Q) of SYT of the
same shape λ ⊢ k. Implies Burnside's identity k! = Σ dim(λ)².

§6 proves the correspondence for the map `rskRaw` of §3, on all words in `ℕ`: words correspond
one to one to pairs `(P, Q)` of one shape with `P` semistandard and `Q` standard. The inverse is
reverse row insertion (`rskInv`). The proof identifies `rskRaw` with `Schensted.insertWordRec`
and uses the two halves proved there.

## References

- [knuth1970] D. Knuth, Permutations, matrices, and generalized Young tableaux.
- [sagan2001] B. Sagan, *The Symmetric Group*, §3.1–3.3.
-/

namespace QOU.Archimedean.RSK

/-! ## §1  Row insertion (inductive definition) -/

/-- Row bump: insert x into a strictly sorted list.
    Inductive on the list, replacing the first element > x.
    Returns (new_row, bumped_element_or_none). -/
def rowBump : List ℕ → ℕ → List ℕ × Option ℕ
  | [], x => ([x], none)
  | a :: rest, x =>
    if x < a then
      (x :: rest, some a)  -- x replaces a, a is bumped
    else
      let (rest', bumped) := rowBump rest x
      (a :: rest', bumped)

/-- rowBump on empty list. -/
@[simp] theorem rowBump_nil (x : ℕ) : rowBump [] x = ([x], none) := rfl

/-- rowBump when x < head. -/
theorem rowBump_lt (a : ℕ) (rest : List ℕ) (x : ℕ) (h : x < a) :
    rowBump (a :: rest) x = (x :: rest, some a) := by
  simp [rowBump, h]

/-- rowBump when x ≥ head. -/
theorem rowBump_ge (a : ℕ) (rest : List ℕ) (x : ℕ) (h : ¬(x < a)) :
    rowBump (a :: rest) x =
    let (rest', bumped) := rowBump rest x
    (a :: rest', bumped) := by
  simp [rowBump, h]

/-- rowBump preserves length or adds 1. -/
theorem rowBump_length (row : List ℕ) (x : ℕ) :
    (rowBump row x).1.length =
    row.length + (if (rowBump row x).2.isNone then 1 else 0) := by
  induction row with
  | nil => simp [rowBump]
  | cons a rest ih =>
    simp only [rowBump]
    split
    · simp  -- x < a: length preserved (replacement)
    · -- x ≥ a: result is (a :: rest', bumped') where (rest', bumped') = rowBump rest x
      -- LHS = 1 + rest'.length = 1 + rest.length + correction (by ih)
      -- RHS = (a :: rest).length + correction = 1 + rest.length + correction
      simp only [List.length_cons]
      have h := ih
      omega

/-- Elements of `(rowBump row x).1` are either from `row` or equal to `x`.
    This is the key structural lemma: row-bump substitutes at most one element. -/
theorem rowBump_mem (row : List ℕ) (x b : ℕ)
    (hb : b ∈ (rowBump row x).1) : b ∈ row ∨ b = x := by
  induction row with
  | nil => simp [rowBump] at hb; right; exact hb
  | cons a rest ih =>
    simp only [rowBump] at hb
    split at hb
    · -- x < a: result = x :: rest
      simp at hb
      rcases hb with rfl | hr
      · right; rfl
      · left; exact List.mem_cons_of_mem a hr
    · -- x ≥ a: result = a :: (rowBump rest x).1
      simp at hb
      rcases hb with rfl | hr
      · left; exact List.mem_cons_self
      · rcases ih hr with hrest | hx
        · left; exact List.mem_cons_of_mem a hrest
        · right; exact hx

/-- The bumped element (if any) is > x. -/
theorem rowBump_bumped_gt (row : List ℕ) (x : ℕ) (b : ℕ)
    (hsort : row.Pairwise (· < ·))
    (hbump : (rowBump row x).2 = some b) :
    x < b := by
  induction row with
  | nil => simp [rowBump] at hbump
  | cons a rest ih =>
    simp only [rowBump] at hbump
    split at hbump
    · -- x < a: bumped = a
      simp at hbump
      obtain rfl := hbump
      assumption
    · -- x ≥ a: recurse
      next hge =>
      have hsort_rest : rest.Pairwise (· < ·) := by
        cases hsort with
        | cons h1 h2 => exact h2
      exact ih hsort_rest (by simpa using hbump)

/-- rowBump preserves sortedness (for fresh x ∉ row). -/
theorem rowBump_sorted (row : List ℕ) (x : ℕ)
    (hsort : row.Pairwise (· < ·))
    (hfresh : x ∉ row) :
    (rowBump row x).1.Pairwise (· < ·) := by
  induction row with
  | nil => simp [rowBump]
  | cons a rest ih =>
    simp only [rowBump]
    split
    · -- x < a: result = x :: rest, need x < all of rest
      next hlt =>
      rw [List.pairwise_cons] at hsort
      refine List.pairwise_cons.mpr ⟨?_, hsort.2⟩
      intro b hb
      exact lt_trans hlt (hsort.1 b hb)
    · -- x ≥ a: result = a :: (rowBump rest x).1
      next hge =>
      have ha_ne : x ≠ a := by
        intro heq; exact hfresh (heq ▸ List.mem_cons_self)
      have hax : a < x := by omega
      have hfresh_rest : x ∉ rest := by
        intro hm; exact hfresh (List.mem_cons_of_mem a hm)
      rw [List.pairwise_cons] at hsort
      have ih_result := ih hsort.2 hfresh_rest
      -- Need: a < all elements of (rowBump rest x).1.  Use rowBump_mem:
      refine List.pairwise_cons.mpr ⟨?_, ih_result⟩
      intro b hb
      rcases rowBump_mem rest x b hb with hrest | rfl
      · exact hsort.1 b hrest
      · exact hax

/-! ## §2  Schensted insertion (cascade) -/

/-- Cascade rowBump through rows. Returns new rows and placement position. -/
def schenstedInsertRows : List (List ℕ) → ℕ → List (List ℕ) × (ℕ × ℕ)
  | [], x => ([[x]], (0, 0))
  | row :: rest, x =>
    let (newRow, bumped) := rowBump row x
    match bumped with
    | none => (newRow :: rest, (0, newRow.length - 1))
    | some b =>
      let (restRows, (r, c)) := schenstedInsertRows rest b
      (newRow :: restRows, (r + 1, c))

/-- Schensted insertion adds exactly one cell. -/
theorem schenstedInsertRows_size (rows : List (List ℕ)) (x : ℕ) :
    ((schenstedInsertRows rows x).1.map List.length).sum =
    (rows.map List.length).sum + 1 := by
  induction rows generalizing x with
  | nil => simp [schenstedInsertRows]
  | cons row rest ih =>
    have hlen := rowBump_length row x
    simp only [schenstedInsertRows]
    -- Case-split on whether rowBump bumps a value or appends
    cases hbump : (rowBump row x).2 with
    | none =>
      -- appended at current row: length grows by 1 (from hlen)
      simp only [List.map_cons, List.sum_cons]
      simp [hbump] at hlen
      omega
    | some b =>
      -- bumped: length of new row preserved; recurse with b on rest
      simp only [List.map_cons, List.sum_cons]
      simp [hbump] at hlen
      have := ih b
      omega

/-! ## §3  RSK map -/

/-- Build recording tableau by adding val at position (r, c). -/
def addEntry (rows : List (List ℕ)) (val r : ℕ) : List (List ℕ) :=
  if r < rows.length then
    rows.mapIdx fun i row => if i = r then row ++ [val] else row
  else
    rows ++ [[val]]

/-- The RSK map on raw row data (no invariant proofs). -/
def rskRaw (w : List ℕ) : List (List ℕ) × List (List ℕ) :=
  w.zipIdx.foldl (fun (pR, qR) (x, i) =>
    let (newP, (r, _)) := schenstedInsertRows pR x
    (newP, addEntry qR (i + 1) r)
  ) ([], [])

/-! ## §4  Burnside identity (concrete verifications) -/

/-- k! = Σ dim(λ)² for k = 3. -/
theorem burnside_3 : 1 + 4 + 1 = Nat.factorial 3 := by decide

/-- k! = Σ dim(λ)² for k = 4. -/
theorem burnside_4 : 1 + 9 + 4 + 9 + 1 = Nat.factorial 4 := by decide

/-- k! = Σ dim(λ)² for k = 5. -/
theorem burnside_5 : 1 + 16 + 25 + 36 + 25 + 16 + 1 = Nat.factorial 5 := by decide

/-- k! = Σ dim(λ)² for k = 6.
    Partitions of 6 with irrep dimensions (hook-length formula):
    (6)→1, (5,1)→5, (4,2)→9, (4,1,1)→10, (3,3)→5, (3,2,1)→16,
    (3,1,1,1)→10, (2,2,2)→5, (2,2,1,1)→9, (2,1,1,1,1)→5, (1⁶)→1. -/
theorem burnside_6 :
    1 + 25 + 81 + 100 + 25 + 256 + 100 + 25 + 81 + 25 + 1 = Nat.factorial 6 := by
  decide

/-! ## §5  Fomin identity (concrete) -/

/-- Fomin at k=4, μ=(3): Σ dim(λ)·m_{(3)}^λ = 4!/6·1 = 4.
    dims: 1,3,2,3,1. mults: 1,1,0,0,0. sum = 1+3 = 4. -/
theorem fomin_k4_sym : 1 * 1 + 3 * 1 + 2 * 0 + 3 * 0 + 1 * 0 = 24 / 6 * 1 := by decide

/-- Fomin at k=4, μ=(2,1): mults 0,1,1,1,0. sum = 3+2+3 = 8 = 4·2. -/
theorem fomin_k4_std : 1 * 0 + 3 * 1 + 2 * 1 + 3 * 1 + 1 * 0 = 24 / 6 * 2 := by decide

/-- Fomin at k=4, μ=(1,1,1): mults 0,0,0,1,1. sum = 3+1 = 4 = 4·1. -/
theorem fomin_k4_alt : 1 * 0 + 3 * 0 + 2 * 0 + 3 * 1 + 1 * 1 = 24 / 6 * 1 := by decide

/-- Fomin at k=5, μ=(2,1): dims 1,4,5,6,5,4,1. mults 0,1,2,2,2,1,0. -/
theorem fomin_k5_std :
    1*0 + 4*1 + 5*2 + 6*2 + 5*2 + 4*1 + 1*0 = 120 / 6 * 2 := by decide

/-- Classical branching identity: Σ m_μ × dim(μ) = dim(λ).
    Concrete for (3,1): 1×1 + 1×2 + 0×1 = 3. -/
theorem branch_dim_31 : 1 * 1 + 1 * 2 + 0 * 1 = (3 : ℕ) := by decide
theorem branch_dim_22 : 0 * 1 + 1 * 2 + 0 * 1 = (2 : ℕ) := by decide
theorem branch_dim_211 : 0 * 1 + 1 * 2 + 1 * 1 = (3 : ℕ) := by decide

/-! ## §6  RSK bijectivity -/

/-- The row bump of §1 is the row insertion of the Schensted development. -/
theorem rowBump_eq_rowInsert (row : List ℕ) (x : ℕ) :
    rowBump row x = Schensted.rowInsert row x := by
  induction row with
  | nil => rfl
  | cons a rest ih =>
    simp only [rowBump, Schensted.rowInsert, ih]

/-- The cascade of §2 returns the insertion tableau and the row that gains a cell. -/
theorem schenstedInsertRows_eq (T : List (List ℕ)) (x : ℕ) :
    (schenstedInsertRows T x).1 = Schensted.insert T x ∧
      (schenstedInsertRows T x).2.1 = Schensted.newRowIndex T x := by
  induction T generalizing x with
  | nil => exact ⟨rfl, rfl⟩
  | cons row rest ih =>
    simp only [schenstedInsertRows, Schensted.insert, Schensted.newRowIndex,
      rowBump_eq_rowInsert]
    cases h : (Schensted.rowInsert row x).2 with
    | none => exact ⟨rfl, rfl⟩
    | some b => exact ⟨by simp [(ih b).1], by simp [(ih b).2]⟩

/-- The row that gains a cell is an old row or the next one below. -/
theorem newRowIndex_le_length (T : List (List ℕ)) (x : ℕ) :
    Schensted.newRowIndex T x ≤ T.length := by
  induction T generalizing x with
  | nil => exact Nat.le_refl 0
  | cons row rest ih =>
    simp only [Schensted.newRowIndex, List.length_cons]
    cases h : (Schensted.rowInsert row x).2 with
    | none => exact Nat.zero_le _
    | some b => exact Nat.succ_le_succ (ih b)

/-- Writing an entry at the end of the head row. -/
theorem addEntry_zero (row : List ℕ) (Q : List (List ℕ)) (v : ℕ) :
    addEntry (row :: Q) v 0 = (row ++ [v]) :: Q := by
  simp only [addEntry, List.length_cons, Nat.zero_lt_succ, if_true, List.mapIdx_cons]
  congr 1
  refine List.ext_getElem (by simp) (fun i _ _ => by simp)

/-- Writing an entry below the head row leaves the head row alone. -/
theorem addEntry_succ (row : List ℕ) (Q : List (List ℕ)) (v r : ℕ) :
    addEntry (row :: Q) v (r + 1) = row :: addEntry Q v r := by
  by_cases h : r < Q.length
  · simp [addEntry, h, List.mapIdx_cons]
  · simp [addEntry, h]

/-- Writing the label `s + 1` in the 1-based recording tableau is the shift of writing the time
`s` in the 0-based one. -/
theorem addEntry_shiftT (Q : List (List ℕ)) (r s : ℕ) (h : r ≤ Q.length) :
    addEntry (Schensted.shiftT Q) (s + 1) r = Schensted.shiftT (Schensted.qAppend Q r s) := by
  induction Q generalizing r with
  | nil =>
    obtain rfl : r = 0 := Nat.le_zero.mp h
    simp [addEntry]
  | cons row Q ih =>
    cases r with
    | zero => simp [addEntry_zero]
    | succ r =>
      rw [Schensted.shiftT_cons, addEntry_succ, ih r (Nat.le_of_succ_le_succ h)]
      simp

/-- The fold that defines `rskRaw`, from any stage at which the two tableaux have one shape. -/
theorem rskRaw_fold (w : List ℕ) (s : ℕ) (P Q : List (List ℕ))
    (h : Schensted.tableauShape P = Schensted.tableauShape Q) :
    (w.zipIdx s).foldl (fun (pR, qR) (x, i) =>
        let (newP, (r, _)) := schenstedInsertRows pR x
        (newP, addEntry qR (i + 1) r)) (P, Schensted.shiftT Q) =
      ((Schensted.insertWordRecAux w s P Q).1,
        Schensted.shiftT (Schensted.insertWordRecAux w s P Q).2) := by
  induction w generalizing s P Q with
  | nil => rfl
  | cons x rest ih =>
    have hlen : P.length = Q.length := by
      simpa [Schensted.tableauShape] using congrArg List.length h
    have hr : Schensted.newRowIndex P x ≤ Q.length := hlen ▸ newRowIndex_le_length P x
    rw [List.zipIdx_cons, List.foldl_cons, Schensted.insertWordRecAux,
      ← ih (s + 1) _ _ (Schensted.insertRec_shape P Q x s h).symm]
    congr 1
    change ((schenstedInsertRows P x).1,
      addEntry (Schensted.shiftT Q) (s + 1) (schenstedInsertRows P x).2.1) = _
    rw [(schenstedInsertRows_eq P x).1, (schenstedInsertRows_eq P x).2,
      addEntry_shiftT Q _ s hr, Schensted.insertRec_fst_eq_insert,
      Schensted.insertRec_snd_eq_qAppend P Q x s h]

/-- **`rskRaw` is the Schensted map**, with the recording tableau labelled from 1. -/
theorem rskRaw_eq (w : List ℕ) :
    rskRaw w = ((Schensted.insertWordRec w).1, Schensted.shiftT (Schensted.insertWordRec w).2) :=
  rskRaw_fold w 0 [] [] rfl

/-- **A standard pair.** `P` is semistandard (rows weakly increase, columns strictly), `Q` is
standard with entries `1, …, n` (rows and columns strictly increase, each entry occurs once), no
row is empty, and the two have the same shape. -/
structure StandardPair (P Q : List (List ℕ)) : Prop where
  /-- The rows of `P` weakly increase. -/
  rows_P : Schensted.RowsSorted P
  /-- The columns of `P` strictly increase. -/
  cols_P : Schensted.ColStrict P
  /-- `P` has no empty row. -/
  noEmpty_P : Schensted.NoEmptyRows P
  /-- The rows of `Q` strictly increase. -/
  rows_Q : Schensted.RowsStrict Q
  /-- The columns of `Q` strictly increase. -/
  cols_Q : Schensted.ColStrict Q
  /-- The entries of `Q` are `1, …, n`, each once, where `n` is the number of cells. -/
  entries_Q : Q.flatten.Perm ((List.range Q.flatten.length).map (· + 1))
  /-- `P` and `Q` have the same shape. -/
  shape_eq : Schensted.tableauShape P = Schensted.tableauShape Q

/-- **Reverse row insertion.** Remove the cells of `P` in the order opposite to the labels of `Q`,
and read off the letters that leave the first row. -/
def rskInv (pq : List (List ℕ) × List (List ℕ)) : List ℕ :=
  (Schensted.uninsertSteps pq.1
    (Schensted.qPositions (Schensted.unshiftT pq.2) pq.2.flatten.length)).2

/-- The entries of the 0-based recording tableau are the times `0, …, |w| - 1`, each once. -/
theorem recording_flatten_perm (w : List ℕ) :
    (Schensted.insertWordRec w).2.flatten.Perm (List.range w.length) :=
  Multiset.coe_eq_coe.mp
    ((Schensted.content_eq_flatten _).symm.trans (Schensted.insertWordRec_snd_content w))

/-- The recording tableau of a word has as many cells as the word has letters. -/
theorem length_flatten_recording (w : List ℕ) :
    (Schensted.insertWordRec w).2.flatten.length = w.length := by
  rw [(recording_flatten_perm w).length_eq, List.length_range]

/-- Every word gives a standard pair. -/
theorem standardPair_rskRaw (w : List ℕ) : StandardPair (rskRaw w).1 (rskRaw w).2 := by
  rw [rskRaw_eq]
  have hflat : (Schensted.shiftT (Schensted.insertWordRec w).2).flatten
      = (Schensted.insertWordRec w).2.flatten.map (· + 1) := List.map_flatten.symm
  have hshape : Schensted.tableauShape (Schensted.insertWordRec w).2
      = Schensted.tableauShape (Schensted.insertWord w) := Schensted.insertWordRec_shape_eq_P w
  refine ⟨?_, ?_, ?_, ?_, Schensted.shiftT_colStrict (Schensted.insertWordRec_colStrict w), ?_, ?_⟩
  · rw [Schensted.insertWordRec_fst]; exact Schensted.insertWord_rowsSorted w
  · rw [Schensted.insertWordRec_fst]; exact Schensted.insertWord_colStrict w
  · rw [Schensted.insertWordRec_fst]; exact Schensted.insertWord_noEmptyRows w
  · intro row hrow
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hrow
    exact (Schensted.insertWordRec_rowsStrict w r hr).map _ (fun _ _ hab => Nat.succ_lt_succ hab)
  · rw [hflat, List.length_map, length_flatten_recording]
    exact (recording_flatten_perm w).map _
  · rw [Schensted.shiftT_shape, Schensted.insertWordRec_fst, hshape]

/-- **Every standard pair is the image of its reverse insertion word.** -/
theorem rskRaw_rskInv {P Q : List (List ℕ)} (h : StandardPair P Q) :
    rskRaw (rskInv (P, Q)) = (P, Q) := by
  have hmem : ∀ a, a ∈ Q.flatten ↔ ∃ t < Q.flatten.length, t + 1 = a := by
    intro a
    rw [h.entries_Q.mem_iff]
    simp only [List.mem_map, List.mem_range]
  have hpos : ∀ a ∈ Q.flatten, 1 ≤ a := by
    intro a ha
    obtain ⟨t, _, rfl⟩ := (hmem a).mp ha
    exact Nat.succ_le_succ (Nat.zero_le t)
  have hnd : Q.flatten.Nodup :=
    h.entries_Q.nodup_iff.mpr (List.nodup_range.map (fun _ _ hab => Nat.succ.inj hab))
  have hne : Schensted.NoEmptyRows Q := by
    intro row hrow hnil
    have h0 : (0 : ℕ) ∈ Schensted.tableauShape P := by
      rw [h.shape_eq]
      exact List.mem_map.mpr ⟨row, hrow, by rw [hnil]; rfl⟩
    obtain ⟨r, hr, hr0⟩ := List.mem_map.mp h0
    exact h.noEmpty_P r hr (List.eq_nil_of_length_eq_zero hr0)
  have hrange : ∀ t, t < Q.flatten.length → t ∈ (Schensted.unshiftT Q).flatten := by
    intro t ht
    rw [Schensted.unshiftT_flatten]
    exact List.mem_map.mpr ⟨t + 1, (hmem _).mpr ⟨t, ht, rfl⟩, rfl⟩
  have hlt : ∀ a ∈ (Schensted.unshiftT Q).flatten, a < Q.flatten.length := by
    intro a ha
    rw [Schensted.unshiftT_flatten] at ha
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp ha
    obtain ⟨t, ht, rfl⟩ := (hmem b).mp hb
    exact ht
  have hc := Schensted.unshiftT_colStrict h.cols_Q hpos
  have hs := Schensted.unshiftT_rows_strict h.rows_Q hpos
  have hn := Schensted.unshiftT_nodup hnd hpos
  have he := Schensted.unshiftT_noEmptyRows hne
  have key := Schensted.insertWordRec_uninsertSteps_of_standard h.rows_P h.cols_P h.noEmpty_P
    hc hs hn he hrange hlt
    (by rw [Schensted.addCellSteps_qPositions hc hs hn he hrange hlt,
      Schensted.tableauShape_unshiftT, h.shape_eq])
  rw [rskRaw_eq, rskInv, key, Schensted.shiftT_unshiftT hpos]

/-- The pair of a word has as many recording cells as the word has letters. -/
theorem length_flatten_rskRaw (w : List ℕ) : (rskRaw w).2.flatten.length = w.length := by
  rw [rskRaw_eq, ← length_flatten_recording w, Schensted.shiftT, ← List.map_flatten,
    List.length_map]

/-- **The pair determines the word**, for words of any two lengths. -/
theorem rskRaw_injective : Function.Injective rskRaw := by
  intro w w' h
  have hlen : w.length = w'.length := by
    rw [← length_flatten_rskRaw w, h, length_flatten_rskRaw]
  rw [rskRaw_eq, rskRaw_eq] at h
  obtain ⟨h1, h2⟩ := Prod.mk.inj h
  exact Schensted.word_eq_of_insertWordRec_eq w w' hlen
    (Prod.ext h1 (Schensted.shiftT_injective h2))

/-- **Reverse insertion recovers the word.** -/
theorem rskInv_rskRaw (w : List ℕ) : rskInv (rskRaw w) = w :=
  rskRaw_injective (rskRaw_rskInv (standardPair_rskRaw w))

/-- **The Robinson–Schensted–Knuth correspondence on words**: words in `ℕ` correspond one to one
to pairs of one shape, the first semistandard and the second standard. -/
-- Ref: [sagan2001] §4.8 (words are the generalised permutations with top row `1, …, n`)
def rskWordEquiv :
    List ℕ ≃ {pq : List (List ℕ) × List (List ℕ) // StandardPair pq.1 pq.2} where
  toFun w := ⟨rskRaw w, standardPair_rskRaw w⟩
  invFun pq := rskInv pq.1
  left_inv := rskInv_rskRaw
  right_inv pq := Subtype.ext (rskRaw_rskInv pq.2)

/-- **RSK injectivity.** The map `rsk` has the left inverse `rsk_inv`. Proved for `rskRaw` and
`rskInv` below. -/
-- Ref: [sagan2001] §3.2
class RSKInjective (rsk : List ℕ → List (List ℕ) × List (List ℕ))
    (rsk_inv : List (List ℕ) × List (List ℕ) → List ℕ) : Prop where
  /-- `rsk_inv ∘ rsk = id`. -/
  left_inverse : ∀ w, rsk_inv (rsk w) = w

/-- **RSK surjectivity.** The map `rsk` has the right inverse `rsk_inv` on standard pairs. The
restriction is needed: a pair that is not standard is not the pair of any word
(`not_rskRaw_surjective`). Proved for `rskRaw` and `rskInv` below. -/
-- Ref: [sagan2001] §3.2
class RSKSurjective (rsk : List ℕ → List (List ℕ) × List (List ℕ))
    (rsk_inv : List (List ℕ) × List (List ℕ) → List ℕ) : Prop where
  /-- `rsk ∘ rsk_inv = id` on standard pairs. -/
  right_inverse : ∀ P Q, StandardPair P Q → rsk (rsk_inv (P, Q)) = (P, Q)

/-- Reverse insertion is a left inverse of `rskRaw`. -/
instance instRSKInjective : RSKInjective rskRaw rskInv := ⟨rskInv_rskRaw⟩

/-- Reverse insertion is a right inverse of `rskRaw` on standard pairs. -/
instance instRSKSurjective : RSKSurjective rskRaw rskInv := ⟨fun _ _ h => rskRaw_rskInv h⟩

/-- `rskRaw` does not reach every pair of lists of rows: `([[]], [])` is not the pair of a word. -/
theorem not_rskRaw_surjective : ¬ Function.Surjective rskRaw := by
  intro h
  obtain ⟨w, hw⟩ := h ([[]], [])
  have hs := (standardPair_rskRaw w).noEmpty_P
  rw [hw] at hs
  exact hs [] (List.mem_singleton.mpr rfl) rfl

/-- **RSK Burnside identity — typeclass.**
    Per-`k` witness that `Σ_{λ ⊢ k} dim(λ)² = k!`. The identity itself, for every `k`, is
    the theorem `QOU.Mathlib.rskBurnsideHolds`, proved from the correspondence on permutations. -/
-- Ref: [sagan2001] Corollary 3.3.2
class RSKBurnside (k : ℕ) (sumDimSq factorial : ℕ) : Prop where
  /-- Sum of dim² equals k!. -/
  identity : sumDimSq = factorial

/-- Reflexivity instance for `RSKBurnside`: when `sumDimSq` and
    `factorial` are syntactically the same value, the class holds. -/
instance rskBurnside_refl (k m : ℕ) : RSKBurnside k m m := ⟨rfl⟩

end QOU.Archimedean.RSK
