import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnSqueezePark

/-!
# BoxIsotopy, step 16 of 16: `connected_of_area_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 connected_of_area_eq
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **Disjoint boxes can be moved to disjoint boxes of the same areas** by finitely many flows of smooth
Hamiltonians with compact support, and the map is affine on each box. -/
theorem connected_of_area_eq [Finite ι] {b b' : ι → Box}
    (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (hb' : ∀ i, 0 < (b' i).w ∧ 0 < (b' i).h)
    (hd : Pairwise fun i j => Disjoint (b i).set (b j).set)
    (hd' : Pairwise fun i j => Disjoint (b' i).set (b' j).set)
    (ha : ∀ i, (b i).w * (b i).h = (b' i).w * (b' i).h) : Conn b b' := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  haveI : DecidableEq ι := e.decidableEq
  have he : Function.Injective fun i => (e i : ℕ) := Fin.val_injective.comp e.injective
  have bound : ∀ f : ι → ℝ, ∃ C : ℝ, ∀ i, f i < C := fun f => by
    obtain ⟨C, hC⟩ := (Set.finite_range f).bddAbove
    exact ⟨C + 1, fun i => by linarith [hC ⟨i, rfl⟩]⟩
  obtain ⟨X₁, hX₁⟩ := bound fun i => (b i).x + (b i).w
  obtain ⟨X₂, hX₂⟩ := bound fun i => (b' i).x + (b' i).w
  obtain ⟨W₁, hW₁⟩ := bound fun i => (b i).w
  obtain ⟨W₂, hW₂⟩ := bound fun i => (b' i).w
  obtain ⟨H₁, hH₁⟩ := bound fun i => (b i).h
  obtain ⟨H₂, hH₂⟩ := bound fun i => (b' i).h
  obtain ⟨Y₁, hY₁⟩ := bound fun i => -(b i).y
  obtain ⟨Y₂, hY₂⟩ := bound fun i => -(b' i).y
  set X := max X₁ X₂
  set W := max 0 (max W₁ W₂)
  set Y := min (-Y₁ - H₁) (-Y₂ - H₂)
  have w1 : ∀ i, (b i).w < W := fun i => (hW₁ i).trans_le ((le_max_left _ _).trans (le_max_right _ _))
  have w2 : ∀ i, (b' i).w < W := fun i => (hW₂ i).trans_le ((le_max_right _ _).trans (le_max_right _ _))
  have w0 : 0 ≤ W := le_max_left _ _
  have y1 : Y ≤ -Y₁ - H₁ := min_le_left _ _
  have y2 : Y ≤ -Y₂ - H₂ := min_le_right _ _
  have p1 := conn_park (fun i => ⟨(hb i).1.le, (hb i).2.le⟩) hd he (X := X) (Y := Y)
    (fun i => (hX₁ i).trans_le (le_max_left _ _)) (fun i j => by linarith [hH₁ i, hY₁ j]) w1 w0
  have p2 := conn_park (fun i => ⟨(hb' i).1.le, (hb' i).2.le⟩) hd' he (X := X) (Y := Y)
    (fun i => (hX₂ i).trans_le (le_max_right _ _)) (fun i j => by linarith [hH₂ i, hY₂ j]) w2 w0
  exact (p1.trans (conn_squeeze_park hb hb' ha he w1 w2 w0)).trans p2.symm

end MathlibExt.BoxIsotopy

end
