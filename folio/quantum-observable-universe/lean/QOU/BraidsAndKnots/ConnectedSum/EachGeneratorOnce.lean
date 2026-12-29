import QOU.BraidsAndKnots.ConnectedSum.OneCrossing
import QOU.BraidsAndKnots.GenBraid.ConjMoves

set_option autoImplicit false

/-!
# A word that uses each generator once closes to the unknot

If a braid word on `k + 1` strands contains each of the generators `σ_0, …, σ_{k-1}` exactly once, with any signs and in
any order, its closure is the unknot (`deltaEquiv_unknot_of_each_once`).

**Why.** Rotate the word until the last generator stands at its end. The rest of the word does not use the last strand, so
the last crossing is a Markov stabilisation. Remove it, and repeat with one strand less.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

/-- **Rotating a word does not change the class of its closure.** -/
theorem deltaEquiv_closureLink_append_comm {n : ℕ} (u v : BraidWord n) :
    DeltaEquiv (closureLink (u ++ v)) (closureLink (v ++ u)) := by
  induction u generalizing v with
  | nil => simp only [List.nil_append, List.append_nil]; exact Relation.EqvGen.refl _
  | cons c u ih =>
    have h1 := deltaEquiv_closureLink_conj c (u ++ v)
    have h2 := ih (v ++ [c])
    simp only [List.cons_append, List.append_assoc] at h1 h2 ⊢
    exact h1.trans _ _ _ h2

/-- A word without the last generator is a word on one strand less. -/
theorem exists_inclW {k : ℕ} (w : BraidWord (k + 2)) (h : ∀ c ∈ w, c.gen ≠ Fin.last k) :
    ∃ w' : BraidWord (k + 1), inclW w' = w := by
  induction w with
  | nil => exact ⟨[], rfl⟩
  | cons c w ih =>
    obtain ⟨w', hw⟩ := ih fun d hd => h d (List.mem_cons_of_mem _ hd)
    obtain ⟨i, hi⟩ := Fin.exists_castSucc_eq.2 (h c List.mem_cons_self)
    refine ⟨⟨i, c.positive⟩ :: w', ?_⟩
    rw [← hw]
    simp only [inclW, List.map_cons, inclC]
    congr 1
    cases c
    simp only at hi
    subst hi
    rfl

theorem count_inclW {k : ℕ} (w : BraidWord (k + 1)) (i : Fin k) :
    ((inclW w).map BraidCrossing.gen).count (Fin.castSucc i) = (w.map BraidCrossing.gen).count i := by
  have : (inclW w).map BraidCrossing.gen = (w.map BraidCrossing.gen).map (Fin.castSucc (n := k)) := by
    simp only [inclW, List.map_map]; rfl
  rw [this]
  exact List.count_map_of_injective _ _ (Fin.castSucc_injective k) i

/-- **A braid word that uses each generator exactly once closes to the unknot**, for all signs and orders. -/
theorem deltaEquiv_unknot_of_each_once {k : ℕ} (w : BraidWord (k + 1))
    (h : ∀ i, (w.map BraidCrossing.gen).count i = 1) : DeltaEquiv (closureLink w) unknot := by
  induction k with
  | zero =>
    have : w = [] := by
      cases w with
      | nil => rfl
      | cons c _ => exact c.gen.elim0
    subst this
    exact closureLink_one_deltaEquiv_unknot
  | succ k ih =>
    have hm : Fin.last k ∈ w.map BraidCrossing.gen := List.count_pos_iff.1 (by rw [h]; exact one_pos)
    obtain ⟨c, hc, hcl⟩ := List.mem_map.1 hm
    obtain ⟨u, v, rfl⟩ := List.append_of_mem hc
    have hl := h (Fin.last k)
    simp only [List.map_append, List.map_cons, List.count_append, hcl, List.count_cons_self] at hl
    have hu : (u.map BraidCrossing.gen).count (Fin.last k) = 0 := by omega
    have hv : (v.map BraidCrossing.gen).count (Fin.last k) = 0 := by omega
    obtain ⟨w', hw⟩ := exists_inclW (v ++ u) fun d hd hdl => by
      rcases List.mem_append.1 hd with hd | hd
      · exact List.count_eq_zero.1 hv (hdl ▸ List.mem_map_of_mem hd)
      · exact List.count_eq_zero.1 hu (hdl ▸ List.mem_map_of_mem hd)
    have hc' : c = lastC c.positive := by
      cases c; simp only at hcl; subst hcl; rfl
    have e1 : DeltaEquiv (closureLink (u ++ c :: v)) (closureLink (stabW w' c.positive)) := by
      have h2 := deltaEquiv_closureLink_append_comm u (c :: v)
      have h3 := deltaEquiv_closureLink_append_comm [c] (v ++ u)
      rw [List.cons_append] at h2
      rw [List.singleton_append] at h3
      rw [stabW, hw, ← hc']
      exact h2.trans _ _ _ h3
    refine e1.trans _ _ _ ((deltaEquiv_closureLink_stabW w' c.positive).trans _ _ _ (ih w' fun i => ?_))
    refine (count_inclW w' i).symm.trans ?_
    rw [hw]
    have hi := h (Fin.castSucc i)
    have hne : c.gen ≠ Fin.castSucc i := by rw [hcl]; exact (Fin.castSucc_lt_last i).ne'
    simp only [List.map_append, List.map_cons, List.count_append, List.count_cons_of_ne hne] at hi ⊢
    omega

end QOU.MathlibExt.PL.GeomBraid
