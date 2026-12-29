import BraidKnotOctonion.SchenstedRSKPairInjective
import MathlibExt.LRSymmetry.Defs

/-!
# Words whose insertion tableau has a given shape

Let `x 0, …, x (m-1)` be nonnegative elements of an ordered commutative ring. The sum of the
weights `x (w 1) ⋯ x (w n)` over the words `w` of length `n` whose insertion tableau has shape `μ`
is at most the number of standard tableaux of shape `μ` times the sum of the weights of the
semistandard tableaux of shape `μ` with entries in `{0, …, m-1}` (`sum_words_le`). The
Robinson–Schensted–Knuth map from words to pairs of tableaux is injective and keeps the weight.
-/

set_option autoImplicit false

open Finset QOU.Mathlib LittlewoodRichardson

namespace Schensted

/-- The list of letters of a word. -/
def letters {n m : ℕ} (w : Fin n → Fin m) : List ℕ := List.ofFn fun i => (w i : ℕ)

theorem letters_injective {n m : ℕ} : Function.Injective (letters (n := n) (m := m)) := by
  intro v w h
  exact funext fun i => Fin.ext (congrFun (List.ofFn_injective h) i)

@[simp] theorem length_letters {n m : ℕ} (w : Fin n → Fin m) : (letters w).length = n := by
  simp [letters]

/-- The entry of the insertion tableau in row `i` and column `j`. -/
def pEntry (w : List ℕ) (i j : ℕ) : ℕ := ((insertWord w).getD i []).getD j 0

/-- The entries of the insertion tableau are the letters of the word. -/
theorem cells_map_pEntry (w : List ℕ) :
    (pShape w).cells.val.map (fun c => pEntry w c.1 c.2) = (w : Multiset ℕ) := by
  rw [← insertWord_content w]
  exact content_eq_cells_map (insertWord w) (tableauShape_sorted (insertWord_colStrict w)).pairwise

theorem pEntry_mem {w : List ℕ} {c : ℕ × ℕ} (hc : c ∈ pShape w) : pEntry w c.1 c.2 ∈ w := by
  rw [← Multiset.mem_coe, ← cells_map_pEntry w]
  exact Multiset.mem_map_of_mem _ ((YoungDiagram.mem_cells c).mpr hc)

theorem pEntry_letters_lt {n m : ℕ} {w : Fin n → Fin m} {c : ℕ × ℕ} (hc : c ∈ pShape (letters w)) :
    pEntry (letters w) c.1 c.2 < m := by
  obtain ⟨i, hi⟩ := List.mem_ofFn.mp (pEntry_mem hc)
  exact hi ▸ (w i).2

/-- The word is determined by the insertion shape and the entries of the two tableaux. -/
theorem eq_of_entries {v w : List ℕ} (hlen : v.length = w.length) (hs : pShape v = pShape w)
    (hP : ∀ i j, pEntry v i j = pEntry w i j)
    (hQ : ∀ i j, (insertWordSYT v).entry i j = (insertWordSYT w).entry i j) : v = w := by
  have hshape : tableauShape (insertWord v) = tableauShape (insertWord w) := by
    have h1 := congrArg YoungDiagram.rowLens hs
    rwa [pShape, pShape,
      YoungDiagram.rowLens_ofRowLens_eq_self (tableauShape_pos (insertWord_noEmptyRows v)),
      YoungDiagram.rowLens_ofRowLens_eq_self (tableauShape_pos (insertWord_noEmptyRows w))] at h1
  have h1 : insertWord v = insertWord w := eq_of_shape_and_entries hshape hP
  have h2 : shiftT (insertWordRec v).2 = shiftT (insertWordRec w).2 := by
    refine eq_of_shape_and_entries ?_ hQ
    rw [shiftT_shape, shiftT_shape, insertWordRec_shape_eq_P, insertWordRec_shape_eq_P, hshape]
  exact word_eq_of_insertWordRec_eq v w hlen (Prod.ext_iff.mpr
    ⟨by rw [insertWordRec_fst, insertWordRec_fst, h1], shiftT_injective h2⟩)

theorem mem_of_mem_skewCells {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ skewCells μ ⊥) : c ∈ μ :=
  (YoungDiagram.mem_cells c).mp (mem_sdiff.mp hc).1

theorem skewCells_bot (μ : YoungDiagram) : skewCells μ ⊥ = μ.cells := by simp [skewCells]

section

variable {n m : ℕ} {μ : YoungDiagram}

/-- The insertion tableau of a word of shape `μ`, as a filling. -/
def pFilling (w : {w : Fin n → Fin m // pShape (letters w) = μ}) : Filling m μ ⊥ := fun c =>
  ⟨pEntry (letters w.1) c.1.1 c.1.2, pEntry_letters_lt (w.2.symm ▸ mem_of_mem_skewCells c.2)⟩

theorem pFilling_isSSYT (w : {w : Fin n → Fin m // pShape (letters w) = μ}) :
    IsSSYT (pFilling w) := by
  have hm : ∀ c : SkewCell μ ⊥, c.1 ∈ pShape (letters w.1) := fun c =>
    w.2.symm ▸ mem_of_mem_skewCells c.2
  constructor
  · rintro ⟨⟨i, j⟩, hc⟩ ⟨⟨i', k⟩, hd⟩ h hjk
    obtain rfl : i = i' := h
    rcases (show j ≤ k from hjk).eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (insertWordSSYT (letters w.1)).row_weak hlt (hm ⟨_, hd⟩)
  · rintro ⟨⟨i, j⟩, hc⟩ ⟨⟨i', k⟩, hd⟩ h hlt
    obtain rfl : j = k := h
    exact (insertWordSSYT (letters w.1)).col_strict hlt (hm ⟨_, hd⟩)

/-- The recording tableau of a word of shape `μ`. -/
noncomputable def qTableau (w : {w : Fin n → Fin m // pShape (letters w) = μ}) :
    StandardYoungTableau μ :=
  ((recordingShape_eq_pShape (letters w.1)).trans w.2) ▸ insertWordSYT (letters w.1)

theorem pq_injective : Function.Injective
    fun w : {w : Fin n → Fin m // pShape (letters w) = μ} => (qTableau w, pFilling w) := by
  intro v w h
  obtain ⟨h1, h2⟩ := Prod.mk.inj h
  refine Subtype.ext (letters_injective (eq_of_entries (by simp) (v.2.trans w.2.symm) ?_ ?_))
  · intro i j
    by_cases hc : (i, j) ∈ μ
    · have hc' : (i, j) ∈ skewCells μ ⊥ := by
        rw [skewCells_bot]; exact (YoungDiagram.mem_cells _).mpr hc
      exact congrArg Fin.val (congrFun h2 ⟨(i, j), hc'⟩)
    · exact ((insertWordSSYT (letters v.1)).zeros (fun h => hc (v.2 ▸ h))).trans
        ((insertWordSSYT (letters w.1)).zeros (fun h => hc (w.2 ▸ h))).symm
  · intro i j
    have := congrArg (fun S : StandardYoungTableau μ => S.entry i j) h1
    simpa only [qTableau, entry_cast] using this

/-- The insertion tableau has the weight of the word. -/
theorem prod_pFilling {A : Type*} [CommRing A] (x : Fin m → A)
    (w : {w : Fin n → Fin m // pShape (letters w) = μ}) :
    ∏ c, x (pFilling w c) = ∏ i, x (w.1 i) := by
  let y : ℕ → A := fun k => if h : k < m then x ⟨k, h⟩ else 1
  have hy : ∀ k : Fin m, y k = x k := fun k => by simp [y]
  have h := congrArg (fun s : Multiset ℕ => (s.map y).prod) (cells_map_pEntry (letters w.1))
  simp only [Multiset.map_map, Multiset.map_coe, Multiset.prod_coe] at h
  rw [w.2] at h
  calc ∏ c, x (pFilling w c) = ∏ c : SkewCell μ ⊥, y (pEntry (letters w.1) c.1.1 c.1.2) :=
        prod_congr rfl fun c _ => (hy (pFilling w c)).symm
    _ = ∏ c ∈ skewCells μ ⊥, y (pEntry (letters w.1) c.1 c.2) :=
        prod_coe_sort (skewCells μ ⊥) fun c => y (pEntry (letters w.1) c.1 c.2)
    _ = ∏ c ∈ μ.cells, y (pEntry (letters w.1) c.1 c.2) := by rw [skewCells_bot]
    _ = ((letters w.1).map y).prod := h
    _ = ∏ i, x (w.1 i) := by simp [letters, List.map_ofFn, List.prod_ofFn, hy]

/-- **Words of a given insertion shape**: their weights sum to at most the number of standard
tableaux times the weights of the semistandard tableaux. -/
theorem sum_words_le {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]
    {x : Fin m → A} (hx : ∀ i, 0 ≤ x i) :
    ∑ w : {w : Fin n → Fin m // pShape (letters w) = μ}, ∏ i, x (w.1 i) ≤
      numStandardYoungTableaux μ * ∑ T : Filling m μ ⊥ with IsSSYT T, ∏ c, x (T c) := by
  letI : Fintype (StandardYoungTableau μ) := Fintype.ofFinite _
  have h1 : (numStandardYoungTableaux μ : A) * ∑ T : Filling m μ ⊥ with IsSSYT T, ∏ c, x (T c) =
      ∑ p ∈ (univ : Finset (StandardYoungTableau μ)) ×ˢ
        univ.filter (fun T : Filling m μ ⊥ => IsSSYT T), ∏ c, x (p.2 c) := by
    rw [sum_product]
    simp only [sum_const, nsmul_eq_mul, card_univ]
    rfl
  have h2 := sum_map univ ⟨_, pq_injective (n := n) (m := m) (μ := μ)⟩
    fun p : StandardYoungTableau μ × Filling m μ ⊥ => ∏ c, x (p.2 c)
  rw [h1, ← sum_congr rfl fun w _ => prod_pFilling x w]
  refine h2.symm.le.trans ?_
  refine sum_le_sum_of_subset_of_nonneg (fun p hp => ?_) fun p _ _ => prod_nonneg fun c _ => hx _
  obtain ⟨w, -, rfl⟩ := mem_map.mp hp
  exact mem_product.mpr ⟨mem_univ _, mem_filter.mpr ⟨mem_univ _, pFilling_isSSYT w⟩⟩

end

end Schensted
