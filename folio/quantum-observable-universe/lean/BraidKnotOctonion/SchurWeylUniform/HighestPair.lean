import BraidKnotOctonion.WeylModuleSeparatedRing
import BraidKnotOctonion.SchurWeylUniform.WeightMoves
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Prod.Lex

/-!
# Sorted pairs of the highest weight

The multiplicity space `M_λ` of `(R^d)^{⊗n}` is free on the pairs `(w, T)` of a weakly decreasing
word and a standard tableau of shape `λ`, in which `w` repeats a letter only where the next entry
of `T` is in a later column (`SortedPair`). They are the semistandard tableaux. The weight of `λ` is
`y ↦ λ_{d-1-y}` (`topWeight`), because in this library's order the raising operators send `e_i` to
`e_{i+1}`.

* `sorted_depth_le`: the content `μ` of a sorted pair of shape `λ` has `∑_r r λ_r ≤ ∑_y (d - 1 - y)
  μ_y`, and equality forces entry `k` of `T` to be in row `d - 1 - w_k`;
* `exists_depth_eq`, `eq_of_depth_eq`: if `λ` has at most `d` rows, exactly one sorted pair has
  equality, the tableau filled row by row; its content is `topWeight`.

So no weight of `M_λ` is above `λ`, and `λ` occurs once.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformDuality

open Finset QOU.Mathlib QOU.BraidKnot
open QOU.SchurWeyl.SeparatedRing (Sorted SortedPair row_lt)
open QOU.SchurWeyl.QuantumGL (content)

noncomputable section

variable {d m : ℕ}

/-- The weight of `λ`: `y ↦` the length of row `d - 1 - y`. -/
def topWeight (d : ℕ) (D : YoungDiagram) (y : Fin d) : ℕ := D.rowLen (d - 1 - y)

/-- `∑_y (d - 1 - y) μ_y`, the number of boxes weighted by the distance to the last letter. -/
def depth (μ : Fin d → ℕ) : ℕ := ∑ y : Fin d, (d - 1 - y) * μ y

/-- `∑_r r λ_r`. -/
def rowSum (D : YoungDiagram) : ℕ := ∑ c ∈ D.cells, c.1

theorem depth_content (w : Fin (m + 1) → Fin d) : depth (content w) = ∑ k, (d - 1 - (w k : ℕ)) := by
  rw [depth]
  simp only [QuantumGL.content_eq_sum, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  simp

theorem rowSum_eq {D : YoungDiagram} (T : SeminormalGeneral.SYT D (m + 1)) :
    rowSum D = ∑ k, (T.1 k).1.1 := by
  rw [rowSum, ← sum_coe_sort D.cells]
  exact ((Equiv.ofBijective T.1 T.2.bijective).sum_comp fun c : D.cells => c.1.1).symm

theorem sorted_row_le {D : YoungDiagram} {w : Fin (m + 1) → Fin d}
    {T : SeminormalGeneral.SYT D (m + 1)} (hs : Sorted w T) (k : Fin (m + 1)) :
    (T.1 k).1.1 ≤ d - 1 - w k := by
  have := row_lt T w hs.1 hs.2 k k rfl
  omega

theorem sorted_depth_le {D : YoungDiagram} {w : Fin (m + 1) → Fin d}
    {T : SeminormalGeneral.SYT D (m + 1)} (hs : Sorted w T) : rowSum D ≤ depth (content w) := by
  rw [rowSum_eq T, depth_content]
  exact sum_le_sum fun k _ => sorted_row_le hs k

theorem sorted_row_eq {D : YoungDiagram} {w : Fin (m + 1) → Fin d}
    {T : SeminormalGeneral.SYT D (m + 1)} (hs : Sorted w T) (h : depth (content w) = rowSum D)
    (k : Fin (m + 1)) : (T.1 k).1.1 = d - 1 - w k := by
  rw [rowSum_eq T, depth_content] at h
  exact (sum_eq_sum_iff_of_le fun k _ => sorted_row_le hs k).1 h.symm k (mem_univ k)

/-- The entries of a sorted pair with equality follow the cells row by row. -/
theorem sorted_strictMono {D : YoungDiagram} {w : Fin (m + 1) → Fin d}
    {T : SeminormalGeneral.SYT D (m + 1)} (hs : Sorted w T) (h : depth (content w) = rowSum D) :
    StrictMono fun k => toLex (T.1 k).1 := by
  refine Fin.strictMono_iff_lt_succ.2 fun a => ?_
  rw [Prod.Lex.toLex_lt_toLex]
  have h1 := sorted_row_eq hs h a.castSucc
  have h2 := sorted_row_eq hs h a.succ
  have h3 : w a.succ ≤ w a.castSucc := hs.1 (Fin.castSucc_lt_succ (i := a)).le
  have h4 := (w a.castSucc).isLt
  rcases h3.lt_or_eq with h5 | h5
  · have := Fin.lt_iff_val_lt_val.1 h5
    left; omega
  · right
    exact ⟨by rw [h1, h2, h5], hs.2 a h5.symm⟩

variable {lam : Nat.Partition (m + 1)}

/-- Two sorted pairs with equality are equal. -/
theorem eq_of_depth_eq {p p' : SortedPair d lam}
    (h : depth (content p.1.1) = rowSum (partitionShape lam))
    (h' : depth (content p'.1.1) = rowSum (partitionShape lam)) : p = p' := by
  have hc : ((partitionShape lam).cells.map toLex.toEmbedding).card = m + 1 := by
    rw [card_map]; exact partitionShape_card_succ lam
  have key : ∀ p : SortedPair d lam, depth (content p.1.1) = rowSum (partitionShape lam) →
      (fun k => toLex (p.1.2.1 k).1)
        = ((partitionShape lam).cells.map toLex.toEmbedding).orderEmbOfFin hc := fun p h =>
    orderEmbOfFin_unique hc (fun k => mem_map_of_mem _ (p.1.2.1 k).2) (sorted_strictMono p.2 h)
  have hT : p.1.2 = p'.1.2 := Subtype.ext (funext fun k => Subtype.ext (toLex.injective
    (congrFun ((key p h).trans (key p' h').symm) k)))
  have hw : p.1.1 = p'.1.1 := funext fun k => Fin.ext (by
    have h1 := sorted_row_eq p.2 h k
    have h2 := sorted_row_eq p'.2 h' k
    rw [hT] at h1
    have h3 := (p.1.1 k).isLt
    have h4 := (p'.1.1 k).isLt
    omega)
  exact Subtype.ext (Prod.ext hw hT)

/-- The content of a sorted pair with equality is the weight of `λ`. -/
theorem content_of_depth_eq {p : SortedPair d lam}
    (h : depth (content p.1.1) = rowSum (partitionShape lam)) :
    content p.1.1 = topWeight d (partitionShape lam) := by
  funext y
  have hT := p.1.2.2.bijective
  rw [content, topWeight, YoungDiagram.rowLen_eq_card, YoungDiagram.row]
  refine card_bij (fun k _ => (p.1.2.1 k).1) (fun k hk => ?_) (fun k _ l _ e => ?_) fun c hc => ?_
  · rw [mem_filter]
    exact ⟨(p.1.2.1 k).2, by
      have h1 := sorted_row_eq p.2 h k
      rwa [(mem_filter.1 hk).2] at h1⟩
  · exact hT.1 (Subtype.ext e)
  · obtain ⟨h1, h2⟩ := mem_filter.1 hc
    obtain ⟨k, hk⟩ := hT.2 ⟨c, h1⟩
    refine ⟨k, mem_filter.2 ⟨mem_univ _, Fin.ext ?_⟩, congrArg Subtype.val hk⟩
    have h3 := sorted_row_eq p.2 h k
    rw [hk] at h3
    have h4 := (p.1.1 k).isLt
    have h5 := y.isLt
    simp only at h3
    omega

/-- A diagram with at most `d` rows has a sorted pair with equality. -/
theorem exists_depth_eq (hd : (partitionShape lam).colLen 0 ≤ d) :
    ∃ p : SortedPair d lam, depth (content p.1.1) = rowSum (partitionShape lam) := by
  have hc : ((partitionShape lam).cells.map toLex.toEmbedding).card = m + 1 := by
    rw [card_map]; exact partitionShape_card_succ lam
  set e := ((partitionShape lam).cells.map toLex.toEmbedding).orderEmbOfFin hc with he
  have hmem : ∀ k, ofLex (e k) ∈ (partitionShape lam).cells := fun k => by
    obtain ⟨c, hc', h1⟩ := mem_map.1 (orderEmbOfFin_mem _ hc k)
    rw [he, ← h1]; exact hc'
  have hrow : ∀ k, (ofLex (e k)).1 < d := fun k =>
    lt_of_lt_of_le (YoungDiagram.mem_iff_lt_colLen.1
      ((partitionShape lam).up_left_mem le_rfl (Nat.zero_le _) (hmem k))) hd
  let T : Fin (m + 1) → (partitionShape lam).cells := fun k => ⟨ofLex (e k), hmem k⟩
  have hinj : Function.Injective T := fun k l h => by
    have h1 : (T k).1 = (T l).1 := congrArg Subtype.val h
    exact e.injective (ofLex.injective h1)
  have hT : SeminormalGeneral.IsStd (partitionShape lam) (m + 1) T := by
    refine ⟨((Fintype.bijective_iff_injective_and_card T).2 ⟨hinj, ?_⟩).2, fun j k h1 h2 => ?_⟩
    · rw [Fintype.card_fin, Fintype.card_coe, partitionShape_card_succ]
    · refine e.le_iff_le.1 ?_
      rw [show e j = toLex (ofLex (e j)) from rfl, show e k = toLex (ofLex (e k)) from rfl,
        Prod.Lex.toLex_le_toLex]
      exact h1.lt_or_eq.imp id fun h => ⟨h, h2⟩
  let w : Fin (m + 1) → Fin d := fun k => ⟨d - 1 - (ofLex (e k)).1, by have := hrow k; omega⟩
  have hlt : ∀ {j k : Fin (m + 1)}, j < k → (ofLex (e j)).1 < (ofLex (e k)).1 ∨
      (ofLex (e j)).1 = (ofLex (e k)).1 ∧ (ofLex (e j)).2 < (ofLex (e k)).2 := fun {j k} h => by
    have := e.lt_iff_lt.2 h
    rwa [show e j = toLex (ofLex (e j)) from rfl, show e k = toLex (ofLex (e k)) from rfl,
      Prod.Lex.toLex_lt_toLex] at this
  have hs : Sorted w (⟨T, hT⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) := by
    refine ⟨fun j k h => ?_, fun a ha => ?_⟩
    · rcases h.lt_or_eq with h | rfl
      · rw [Fin.le_iff_val_le_val]
        simp only [w]
        rcases hlt h with h | h <;> omega
      · exact le_rfl
    · have h1 := congrArg Fin.val ha
      simp only [w] at h1
      have h2 := hrow a.castSucc
      have h3 := hrow a.succ
      rcases hlt (Fin.castSucc_lt_succ (i := a)) with h | h
      · omega
      · exact h.2
  refine ⟨⟨(w, ⟨T, hT⟩), hs⟩, ?_⟩
  rw [rowSum_eq ⟨T, hT⟩, depth_content]
  refine sum_congr rfl fun k _ => ?_
  have := hrow k
  simp only [w, T]
  omega

end

end QOU.SchurWeyl.UniformDuality
