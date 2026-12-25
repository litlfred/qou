import QOU.BraidsAndKnots.ConnectedSum.EachGeneratorOnce
import QOU.BraidsAndKnots.GenBraid.BraidRelation
import QOU.BraidsAndKnots.GenBraid.Moves

set_option autoImplicit false

/-!
# One crossing closes to the unlink with one component less

The closure of the trivial braid on `m` strands is the unlink with `m` components. The closure of a single crossing
`σ_i^±` on `m + 1` strands is the unlink with `m` components (`deltaEquiv_unlink_of_one_crossing`).

**Why.** The braid relation makes `σ_i` and `σ_{i+1}` conjugate: `(σ_i σ_{i+1}) σ_i (σ_i σ_{i+1})⁻¹ = σ_{i+1}`. A conjugation
does not change the closure, so the crossing can be moved to the last two strands. There it is a Markov stabilisation of
the trivial braid.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

/-- **Neighbouring generators with the same sign have equivalent closures.** -/
theorem deltaEquiv_closureLink_next {n : ℕ} (c d : BraidCrossing n) (hd : d.gen.val = c.gen.val + 1)
    (hs : d.positive = c.positive) : DeltaEquiv (closureLink [c]) (closureLink [d]) := by
  have ff : ∀ x : BraidCrossing n, flip (flip x) = x := fun x => by cases x; simp [flip]
  -- `c = c d c c⁻¹ d⁻¹ = d c d c⁻¹ d⁻¹`
  have h1 := closureLink_rII [c] [] d
  have h2 := closureLink_rII [c, d] [flip d] c
  have h3 := closureLink_braid [] [flip c, flip d] c d c hd rfl (by simp [hs])
  have e1 : (⟨d.gen, c.positive⟩ : BraidCrossing n) = d := by rw [← hs]
  have e2 : (⟨c.gen, d.positive⟩ : BraidCrossing n) = c := by rw [hs]
  rw [e1, e2] at h3
  -- cancel `d⁻¹ d`, then `c⁻¹ c`
  have h4 := deltaEquiv_closureLink_append_comm [d, c, d, flip c] [flip d]
  have h5 := closureLink_rII [] [c, d, flip c] (flip d)
  have h6 := deltaEquiv_closureLink_append_comm [c, d] [flip c]
  have h7 := closureLink_rII [] [d] (flip c)
  rw [ff] at h5 h7
  simp only [List.cons_append, List.nil_append, List.append_nil] at h1 h2 h3 h4 h5 h6 h7
  exact ((((((h1.symm.trans _ _ _ h2.symm).trans _ _ _ h3).trans _ _ _ h4).trans _ _ _ h5).trans _ _ _ h6).trans _ _ _ h7)

/-- **The closure of one crossing on `k + 2` strands is the closure of the trivial braid on `k + 1` strands**: the unlink
with `k + 1` components. -/
theorem deltaEquiv_unlink_of_one_crossing {k : ℕ} (c : BraidCrossing (k + 2)) :
    DeltaEquiv (closureLink [c]) (closureLink ([] : BraidWord (k + 1))) := by
  suffices h : ∀ m : ℕ, ∀ c : BraidCrossing (k + 2), c.gen.val + m = k →
      DeltaEquiv (closureLink [c]) (closureLink ([] : BraidWord (k + 1))) from
    h (k - c.gen.val) c (by have := c.gen.isLt; omega)
  intro m
  induction m with
  | zero =>
    intro c hc
    have : c = lastC c.positive := by
      obtain ⟨g, b⟩ := c
      have : g = Fin.last k := Fin.ext (by simpa using hc)
      subst this; rfl
    rw [this]
    exact deltaEquiv_closureLink_stabW [] c.positive
  | succ m ih =>
    intro c hc
    exact (deltaEquiv_closureLink_next c ⟨⟨c.gen.val + 1, by omega⟩, c.positive⟩ rfl rfl).trans _ _ _
      (ih _ (by simp only; omega))

end QOU.MathlibExt.PL.GeomBraid
