import BraidKnotOctonion.QPlancherelProcess

/-!
# A row of a Young diagram has at most one cell of each hook length

Hook lengths strictly decrease along a row, so for a nonnegative function `g` on the positive
integers the sum of `g (h(□))` over a diagram with `n` boxes is at most the number of rows times
`g 1 + ⋯ + g n` (`sum_hook_le`).

This bounds the average distance between the rows of a q-Plancherel random diagram and the letter
counts of a random word; see `QOU.Transcendental.Probability.QPlancherelMeanWeight`.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.SchurWeyl

namespace QOU.QPlancherelProcess

/-- Hook lengths strictly decrease along a row. -/
theorem hookLength_lt_of_lt {μ : YoungDiagram} {i j k : ℕ} (hjk : j < k) (hk : (i, k) ∈ μ) :
    hookLength μ (i, k) < hookLength μ (i, j) := by
  have h1 : (μ.cells.filter fun d => d.1 = i ∧ k ≤ d.2).card <
      (μ.cells.filter fun d => d.1 = i ∧ j ≤ d.2).card := by
    refine card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨?_, fun h => ?_⟩)
    · exact monotone_filter_right _ fun _ _ hd => ⟨hd.1, hjk.le.trans hd.2⟩
    · have hj : (i, j) ∈ μ.cells.filter fun d => d.1 = i ∧ j ≤ d.2 :=
        mem_filter.mpr
          ⟨(YoungDiagram.mem_cells _).mpr (μ.up_left_mem le_rfl hjk.le hk), rfl, le_rfl⟩
      rw [← h] at hj
      exact absurd (mem_filter.mp hj).2.2 (not_le.mpr hjk)
  have h2 : (μ.cells.filter fun d => d.2 = k ∧ i < d.1).card ≤
      (μ.cells.filter fun d => d.2 = j ∧ i < d.1).card := by
    refine card_le_card_of_injOn (fun d => (d.1, j)) (fun d hd => ?_) fun d hd e he h => ?_
    · obtain ⟨hm, h2, h3⟩ := mem_filter.mp (mem_coe.mp hd)
      exact mem_coe.mpr (mem_filter.mpr ⟨(YoungDiagram.mem_cells _).mpr (μ.up_left_mem le_rfl
        (by rw [h2]; exact hjk.le) ((YoungDiagram.mem_cells d).mp hm)), rfl, h3⟩)
    · have h2 := (mem_filter.mp (mem_coe.mp hd)).2.1
      have h3 := (mem_filter.mp (mem_coe.mp he)).2.1
      exact Prod.ext (Prod.mk.inj h).1 (h2.trans h3.symm)
  exact add_lt_add_of_lt_of_le h1 h2

/-- A hook length is at most the number of boxes. -/
theorem hookLength_le_card (μ : YoungDiagram) (c : ℕ × ℕ) : hookLength μ c ≤ μ.cells.card := by
  rw [hookLength, ← card_union_of_disjoint]
  · exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))
  · refine disjoint_filter.mpr fun d _ h h' => ?_
    exact absurd h.1 h'.2.ne'

/-- A box is determined by its row and its hook length. -/
theorem row_hookLength_injOn (μ : YoungDiagram) :
    Set.InjOn (fun c : ℕ × ℕ => (c.1, hookLength μ c)) μ.cells := by
  rintro ⟨i, j⟩ hc ⟨i', k⟩ hd h
  obtain ⟨rfl, h⟩ := Prod.mk.inj h
  have hc' := (YoungDiagram.mem_cells _).mp (mem_coe.mp hc)
  have hd' := (YoungDiagram.mem_cells _).mp (mem_coe.mp hd)
  rcases lt_trichotomy j k with hlt | rfl | hlt
  · exact absurd h (hookLength_lt_of_lt hlt hd').ne'
  · rfl
  · exact absurd h (hookLength_lt_of_lt hlt hc').ne

/-- **At most one cell of each hook length in a row**: for `g ≥ 0`, the sum of `g (h(□))` over the
diagram is at most the number of rows times `g 1 + ⋯ + g n`. -/
theorem sum_hook_le {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {g : ℕ → A}
    (hg : ∀ h, 0 ≤ g h) (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, g (hookLength μ c) ≤ μ.colLen 0 * ∑ h ∈ Icc 1 μ.cells.card, g h := by
  have h1 : ∑ c ∈ μ.cells, g (hookLength μ c) =
      ∑ x ∈ μ.cells.image fun c => (c.1, hookLength μ c), g x.2 :=
    (sum_image (f := fun x : ℕ × ℕ => g x.2) (row_hookLength_injOn μ)).symm
  have h2 : (μ.cells.image fun c => (c.1, hookLength μ c)) ⊆
      range (μ.colLen 0) ×ˢ Icc 1 μ.cells.card := by
    intro x hx
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hx
    refine mem_product.mpr
      ⟨mem_range.mpr ?_, mem_Icc.mpr ⟨hookLength_pos hc, hookLength_le_card μ c⟩⟩
    exact YoungDiagram.mem_iff_lt_colLen.mp
      (μ.up_left_mem le_rfl (Nat.zero_le c.2) ((YoungDiagram.mem_cells c).mp hc))
  rw [h1]
  refine (sum_le_sum_of_subset_of_nonneg h2 fun x _ _ => hg x.2).trans ?_
  rw [sum_product]
  simp

end QOU.QPlancherelProcess
