-- mathlib-contrib candidate
import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.ClosureLinkCompDeltaEquivUnknot

set_option autoImplicit false

/-!
# Closures of braid words with at most one crossing (`DegreeOneClosureComponents`)

Bean `qou-xes2` (partial). `lem:degree-one-braid-trivial-volume` uses that the closure of a
braid word with at most one crossing is an unlink: `n` components for the empty word, `n − 1`
for `σ_i^{±1}`. For the geometric closure `closureLink w ⊂ ℝ³` of
`BraidKnotOctonion/Topology/PL/BraidClosure.lean` this file proves, in one bundled theorem
`closureLink_of_length_le_one`:

1. the component count: `(closureLink w).k = n − w.length` when `w.length ≤ 1`;
2. every component that is not the one through the crossing's lower strand is PL
   (Δ-)equivalent to the unknot — so for the empty word every component is an unknot.

Not proved here: that the component through the crossing of `σ_i^{±1}` is an unknot (the
Reidemeister I move), and that the components are split (lie in disjoint balls), which together
would make the closure an unlink; nor that an unlink is not hyperbolic (no hyperbolic
3-manifold theory in Mathlib). Those stay cited to [martelli2016].

**Ground ring**: `ℝ` (the closure lives in `ℝ³`; the combinatorial part is the cycle count
of a transposition).

Archimedean step: T3 `closureLink_of_length_le_one` (the polygonal closure in `ℝ³`).

LaTeX label: `lem:degree-one-braid-trivial-volume`

-- Ref: [martelli2016] https://arxiv.org/abs/1610.02592 (Cor. 9.2.17, §11.2, Thm. 14.1.10)
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **Closures of braid words with at most one crossing.** For `w` of length `≤ 1` the
geometric closure has `n − w.length` components, and every component whose representative
strand is not the lower strand of a crossing of `w` is Δ-equivalent to the unknot. -/
theorem closureLink_of_length_le_one {n : ℕ} (w : BraidWord n) (hw : w.length ≤ 1) :
    (closureLink w).k = n - w.length ∧
    ∀ c : Fin (reps w).card, (∀ g ∈ w, repOf w c ≠ loIdx g.gen) →
      DeltaEquiv (PolygonalLink.single ((closureLink w).comp c) ((closureLink w).simple c))
        unknot := by
  -- the strand permutation of the empty word and of a single crossing
  have hnil : endPerm ([] : BraidWord n) = 1 := rfl
  have hsingle : ∀ g : BraidCrossing n, endPerm [g] = crossingSwap g := fun g => by
    simp [endPerm, prefixPerm]
  -- the orbit representatives
  have rnil : reps ([] : BraidWord n) = Finset.univ := by
    ext r
    simp only [reps, hnil, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    intro s hs
    obtain ⟨k, hk⟩ := hs
    simp at hk
    rw [hk]
  have rsingle : ∀ g : BraidCrossing n, reps [g] = Finset.univ.erase (hiIdx g.gen) := by
    intro g
    have hlt : loIdx g.gen < hiIdx g.gen := by simp [loIdx, hiIdx, Fin.lt_def]
    ext r
    simp only [reps, hsingle, crossingSwap, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_erase, ne_eq, and_true]
    constructor
    · intro h hr
      subst hr
      have := h (loIdx g.gen) ⟨1, by simp [Equiv.swap_apply_right]⟩
      exact absurd this (not_le.mpr hlt)
    · intro hr s hs
      obtain ⟨k, hk⟩ := hs.exists_nat_pow_eq
      have key : ∀ k : ℕ, (Equiv.swap (loIdx g.gen) (hiIdx g.gen) ^ k) r = r ∨
          (Equiv.swap (loIdx g.gen) (hiIdx g.gen) ^ k) r
            = Equiv.swap (loIdx g.gen) (hiIdx g.gen) r := by
        intro k
        induction k with
        | zero => simp
        | succ k ih =>
          rw [pow_succ', Equiv.Perm.mul_apply]
          rcases ih with h | h <;> rw [h]
          · exact Or.inr rfl
          · exact Or.inl (Equiv.swap_apply_self _ _ _)
      rcases key k with h | h
      · rw [← hk, h]
      · rw [← hk, h]
        by_cases hra : r = loIdx g.gen
        · subst hra; rw [Equiv.swap_apply_left]; exact hlt.le
        · rw [Equiv.swap_apply_of_ne_of_ne hra hr]
  match w, hw with
  | [], _ =>
    refine ⟨by simp [rnil], fun c _ => closureLink_comp_deltaEquiv_unknot _ c ?_⟩
    rw [hnil]; rfl
  | [g], _ =>
    refine ⟨by simp [rsingle], fun c hc => closureLink_comp_deltaEquiv_unknot _ c ?_⟩
    have hmem := repOf_mem [g] c
    rw [rsingle, Finset.mem_erase] at hmem
    rw [hsingle, crossingSwap]
    exact Equiv.swap_apply_of_ne_of_ne (hc g (by simp)) hmem.1
