import MathlibExt.SchenstedGrowth
import MathlibExt.SchenstedReadbackFold
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.List.Range

/-!
# QOU.Mathlib.SchenstedSymmetry — `P(w⁻¹) = Q(w)` by Fomin's growth diagram

Stage 2, step 3 of bean `qou-anpu`. For a permutation `w` of `{0, …, n−1}` (a list that is a
rearrangement of `List.range n`) let `growth w i j` be the shape of `P(w₁ ⋯ wᵢ)` cut to its entries
`< j`. Fomin's local rule (`cutShape_insert_succ`) says each square of this `n × n` array is fixed
by the other three corners and by whether `w` sends `i` to `j`. The rule is symmetric in the two
middle corners (`localRule_comm`), and `w` sends `i` to `j` exactly when `w⁻¹` sends `j` to `i`.
So the array of `w⁻¹` is the transpose of the array of `w` (**`growth_symm`**): both are built from
the zero border by the same rule.

Reading the last column and the last row gives the classical symmetry theorem of
Robinson–Schensted (Schützenberger 1963; Stanley, *EC2* Thm. 7.13.1).

* Along the last column (threshold `n`, which cuts nothing) the shapes grow one cell per letter,
  and the cell added at step `i` is in row `rowIndices [] w` at `i`, where `Q(w)` records `i`
  (`growth_succ_right`).
* Along the last row (all of `w`) the shapes grow one cell per threshold, and the cell added
  between thresholds `v` and `v + 1` is the cell of `P(w)` that holds `v`
  (`mem_rowAt_iff_growth`).

Transposing one into the other: **`v` lies in row `k` of `P(w)` exactly when step `v` of `w⁻¹`
added its cell to row `k`** (`mem_rowAt_insertWord_iff`), that is, `P(w) = Q(w⁻¹)` row by row.
For an involution `w = w⁻¹` this is `P(w) = Q(w)` (`mem_rowAt_insertWord_iff_of_involution`).

## Base ring (§7c)

Pure combinatorics on `ℕ`; nothing archimedean, nothing fitted.

## References

- [fomin1995] S. Fomin, Schensted algorithms for dual graded graphs, J. Algebraic Combin. 4 (1995).
- [stanley1999] Enumerative Combinatorics 2, Thm. 7.13.1 and §7.13.
-/

namespace Schensted

open List

/-! ## The growth array -/

/-- `growth w i j k`: the length of row `k` of `P(w₁ ⋯ wᵢ)` cut to its entries `< j`. -/
def growth (w : List ℕ) (i j k : ℕ) : ℕ := cutShape (insertWord (w.take i)) j k

theorem growth_zero_left (w : List ℕ) (j k : ℕ) : growth w 0 j k = 0 := by
  simp [growth, cutShape, insertWord]

theorem growth_zero_right (w : List ℕ) (i k : ℕ) : growth w i 0 k = 0 := by
  simp [growth, cutShape]

theorem insertWord_append_singleton (u : List ℕ) (x : ℕ) :
    insertWord (u ++ [x]) = insert (insertWord u) x := by
  simp [insertWord, List.foldl_append]

theorem insertWord_take_succ (w : List ℕ) {i : ℕ} (hi : i < w.length) :
    insertWord (w.take (i + 1)) = insert (insertWord (w.take i)) w[i] := by
  rw [List.take_succ_eq_append_getElem hi, insertWord_append_singleton]

theorem not_mem_take_of_nodup {w : List ℕ} (hw : w.Nodup) {i : ℕ} (hi : i < w.length) :
    w[i] ∉ w.take i := by
  have h := (List.take_succ_eq_append_getElem hi) ▸ hw.sublist (List.take_sublist (i + 1) w)
  intro hmem
  exact (List.nodup_append.mp h).2.2 _ hmem _ (List.mem_singleton_self _) rfl

/-- **The local rule along a word.** -/
theorem growth_succ_succ {w : List ℕ} (hw : w.Nodup) {i : ℕ} (hi : i < w.length) (j k : ℕ) :
    growth w (i + 1) (j + 1) k =
      localRule (growth w i j) (growth w (i + 1) j) (growth w i (j + 1)) (decide (w[i] = j)) k := by
  have hT := insertWord_rowsSorted (w.take i)
  have hnd : (content (insertWord (w.take i))).Nodup := by
    rw [insertWord_content, Multiset.coe_nodup]
    exact hw.sublist (List.take_sublist i w)
  have hx : w[i] ∉ content (insertWord (w.take i)) := by
    rw [insertWord_content, Multiset.mem_coe]
    exact not_mem_take_of_nodup hw hi
  have e1 : growth w (i + 1) j = cutShape (insert (insertWord (w.take i)) w[i]) j :=
    funext fun k => by simp only [growth]; rw [insertWord_take_succ w hi]
  calc growth w (i + 1) (j + 1) k
      = cutShape (insert (insertWord (w.take i)) w[i]) (j + 1) k := by
        simp only [growth]; rw [insertWord_take_succ w hi]
    _ = _ := cutShape_insert_succ _ hT hnd hx j k
    _ = _ := by rw [e1]; rfl

/-! ## Symmetry -/

/-- The inverse of a permutation `w` of `{0, …, n−1}`, as a word: position `v` holds the position
of `v` in `w`. -/
def invWord (n : ℕ) (w : List ℕ) : List ℕ := (List.range n).map (fun v => w.idxOf v)

theorem length_invWord (n : ℕ) (w : List ℕ) : (invWord n w).length = n := by
  simp [invWord]

theorem getElem_invWord {n : ℕ} (w : List ℕ) {v : ℕ} (hv : v < (invWord n w).length) :
    (invWord n w)[v] = w.idxOf v := by
  simp [invWord]

/-- Positions and values swap: `w` sends `i` to `v` exactly when `w⁻¹` sends `v` to `i`. -/
theorem getElem_eq_iff_invWord {n : ℕ} {w : List ℕ} (hw : w.Perm (List.range n)) {i v : ℕ}
    (hi : i < w.length) (hv : v < (invWord n w).length) :
    w[i] = v ↔ (invWord n w)[v] = i := by
  have hnd : w.Nodup := hw.nodup_iff.mpr List.nodup_range
  have hvn : v < n := by simpa [length_invWord] using hv
  have hvw : v ∈ w := hw.mem_iff.mpr (List.mem_range.mpr hvn)
  have hidx : w.idxOf v < w.length := List.idxOf_lt_length_iff.mpr hvw
  rw [getElem_invWord]
  constructor
  · intro h
    have h2 : w[w.idxOf v] = w[i] := by rw [List.getElem_idxOf hidx, h]
    exact (hnd.getElem_inj_iff.mp h2)
  · intro h
    have := List.getElem_idxOf hidx
    simp only [h] at this
    exact this

theorem invWord_perm {n : ℕ} {w : List ℕ} (hw : w.Perm (List.range n)) :
    (invWord n w).Perm (List.range n) := by
  have hnd : w.Nodup := hw.nodup_iff.mpr List.nodup_range
  have hlen : w.length = n := by simpa using hw.length_eq
  apply (List.perm_ext_iff_of_nodup _ List.nodup_range).mpr
  · intro a
    simp only [invWord, List.mem_map, List.mem_range]
    constructor
    · rintro ⟨v, hv, rfl⟩
      have hvw : v ∈ w := hw.mem_iff.mpr (List.mem_range.mpr hv)
      have := List.idxOf_lt_length_iff.mpr hvw
      omega
    · intro ha
      refine ⟨w[a]'(by omega), ?_, ?_⟩
      · have : w[a]'(by omega) ∈ w := List.getElem_mem _
        simpa using hw.mem_iff.mp this
      · have hmem : w[a]'(by omega) ∈ w := List.getElem_mem _
        have hidx := List.idxOf_lt_length_iff.mpr hmem
        have h2 := List.getElem_idxOf hidx
        exact hnd.getElem_inj_iff.mp h2
  · rw [invWord]
    refine List.Nodup.map_on ?_ List.nodup_range
    intro x hx y hy hxy
    exact (List.idxOf_inj (hw.mem_iff.mpr hx) (hw.mem_iff.mpr hy)).mp hxy

/-- **The growth array of `w⁻¹` is the transpose of the growth array of `w`.** -/
theorem growth_symm {n : ℕ} {w : List ℕ} (hw : w.Perm (List.range n)) :
    ∀ i j, i ≤ n → j ≤ n → ∀ k, growth w i j k = growth (invWord n w) j i k := by
  have hnd : w.Nodup := hw.nodup_iff.mpr List.nodup_range
  have hnd' : (invWord n w).Nodup := (invWord_perm hw).nodup_iff.mpr List.nodup_range
  have hlen : w.length = n := by simpa using hw.length_eq
  have hlen' : (invWord n w).length = n := length_invWord n w
  intro i
  induction i with
  | zero => intro j _ _ k; rw [growth_zero_left, growth_zero_right]
  | succ i ih =>
      intro j
      induction j with
      | zero => intro _ _ k; rw [growth_zero_right, growth_zero_left]
      | succ j ihj =>
          intro hi hj k
          have hi' : i < w.length := by omega
          have hj' : j < (invWord n w).length := by omega
          rw [growth_succ_succ hnd hi' j k, growth_succ_succ hnd' hj' i k]
          have e1 : growth w i j = growth (invWord n w) j i :=
            funext (ih j (by omega) (by omega))
          have e2 : growth w (i + 1) j = growth (invWord n w) j (i + 1) :=
            funext (ihj hi (by omega))
          have e3 : growth w i (j + 1) = growth (invWord n w) (j + 1) i :=
            funext (ih (j + 1) (by omega) hj)
          have eb : decide (w[i] = j) = decide ((invWord n w)[j] = i) := by
            rw [decide_eq_decide]; exact getElem_eq_iff_invWord hw hi' hj'
          rw [e1, e2, e3, eb, localRule_comm]

/-! ## Reading the border -/

/-- A threshold above every letter cuts nothing. -/
theorem growth_eq_length {w : List ℕ} {N : ℕ} (hN : ∀ a ∈ w, a < N) (i k : ℕ) :
    growth w i N k = (rowAt (insertWord (w.take i)) k).length := by
  simp only [growth, cutShape]
  congr 1
  rw [List.filter_eq_self]
  intro a ha
  have : a ∈ content (insertWord (w.take i)) := mem_content_of_mem_rowAt _ k ha
  rw [insertWord_content, Multiset.mem_coe] at this
  simpa using hN a (List.mem_of_mem_take this)

theorem getD_rowIndices : ∀ (T : List (List ℕ)) (w : List ℕ) (i : ℕ) (hi : i < w.length),
    (rowIndices T w).getD i 0 = newRowIndex ((w.take i).foldl insert T) w[i]
  | _, [], _, hi => absurd hi (by simp)
  | T, x :: w, 0, _ => by simp [rowIndices_cons]
  | T, x :: w, i + 1, hi => by
      rw [rowIndices_cons, List.getD_cons_succ,
        getD_rowIndices (insert T x) w i (by simpa using hi)]
      simp

/-- **Along the last column**, step `i` adds one cell, in the row where `Q(w)` records `i`. -/
theorem growth_succ_right {w : List ℕ} {N : ℕ} (hN : ∀ a ∈ w, a < N) {i : ℕ} (hi : i < w.length)
    (k : ℕ) : growth w (i + 1) N k =
      growth w i N k + (if k = (rowIndices [] w).getD i 0 then 1 else 0) := by
  rw [growth_eq_length hN, growth_eq_length hN, insertWord_take_succ w hi, length_rowAt_insert,
    getD_rowIndices [] w i hi]
  rfl

/-- **Along the last row**, the cell added between thresholds `v` and `v + 1` holds `v`. -/
theorem mem_rowAt_iff_growth {w : List ℕ} (hw : w.Nodup) (v k : ℕ) :
    v ∈ rowAt (insertWord w) k ↔
      growth w w.length (v + 1) k = growth w w.length v k + 1 := by
  have hs := rowsSorted_rowAt _ (insertWord_rowsSorted w) k
  have hnd : (rowAt (insertWord w) k).Nodup := by
    apply nodup_rowAt
    rw [insertWord_content, Multiset.coe_nodup]; exact hw
  simp only [growth, List.take_length, cutShape]
  rw [filter_lt_succ_eq v _ hs, List.length_append]
  by_cases hv : v ∈ rowAt (insertWord w) k
  · rw [filter_eq_singleton_of_nodup _ hnd hv]; simp [hv]
  · have : (rowAt (insertWord w) k).filter (· = v) = [] := by
      rw [List.filter_eq_nil_iff]; intro b hb hbv
      have : b = v := by simpa using hbv
      exact hv (this ▸ hb)
    rw [this]; simp [hv]

/-- **`P(w) = Q(w⁻¹)`, row by row.** For a permutation `w` of `{0, …, n−1}` and `v < n`, the entry
`v` lies in row `k` of `P(w)` exactly when step `v` of `w⁻¹` added its cell to row `k` — the row in
which `Q(w⁻¹)` records `v`. -/
theorem mem_rowAt_insertWord_iff {n : ℕ} {w : List ℕ} (hw : w.Perm (List.range n)) {v : ℕ}
    (hv : v < n) (k : ℕ) :
    v ∈ rowAt (insertWord w) k ↔ (rowIndices [] (invWord n w)).getD v 0 = k := by
  have hnd : w.Nodup := hw.nodup_iff.mpr List.nodup_range
  have hlen : w.length = n := by simpa using hw.length_eq
  have hN : ∀ a ∈ invWord n w, a < n := fun a ha => by
    simpa using (invWord_perm hw).mem_iff.mp ha
  rw [mem_rowAt_iff_growth hnd, hlen, growth_symm hw n (v + 1) le_rfl hv k,
    growth_symm hw n v le_rfl (le_of_lt hv) k,
    growth_succ_right hN (by rw [length_invWord]; exact hv) k]
  constructor
  · intro h
    by_contra hne
    rw [if_neg (fun h' => hne h'.symm)] at h
    omega
  · intro h
    rw [if_pos h.symm]

/-- **`P(w) = Q(w)` for an involution**, row by row: `v` lies in row `k` of `P(w)` exactly when the
recording tableau `Q(w)` holds `v` in row `k`. -/
theorem mem_rowAt_insertWord_iff_of_involution {n : ℕ} {w : List ℕ} (hw : w.Perm (List.range n))
    (hinv : invWord n w = w) {v : ℕ} (hv : v < n) (k : ℕ) :
    v ∈ rowAt (insertWord w) k ↔ qRowOf (insertWordRec w).2 v = some k := by
  have hlen : w.length = n := by simpa using hw.length_eq
  rw [mem_rowAt_insertWord_iff hw hv, hinv, insertWordRec_snd_eq_qAppendSteps,
    qRowOf_qAppendSteps_zero _ v (by rw [rowIndices_length]; omega), Option.some.injEq]

end Schensted
