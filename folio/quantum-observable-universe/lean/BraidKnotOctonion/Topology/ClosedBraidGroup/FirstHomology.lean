import BraidKnotOctonion.Topology.ClosedBraidGroup.Presentations
import BraidKnotOctonion.Topology.PL.BraidClosureComponents
import QOU.BraidsAndKnots.LinkGroupAbelianization

/-!
# The first homology of the complement of a closed braid

The first homology group of a path-connected space is its abelianised fundamental group. By Artin's
theorem (`nonempty_fundamentalGroup_equiv`) the fundamental group of the complement of the closure
of a braid word is the group of its braid, whose abelianised group is free abelian on the cycles of
the permutation (`exists_abelianizationEquiv`). The cycles are the components of the closure.

For the Borromean rings and for three separate circles this group is the same, `ℤ³`, but the
fundamental groups are not isomorphic.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.ClosedBraidPlane

open QOU.BraidKnot QOU.BraidsAndKnots.ArtinRepresentation QOU.Knot.BraidClosure
open QOU.BraidsAndKnots.LinkGroupAbelianization
open QOU.MathlibExt.PL.GeomBraid
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure (borromeanSignedWord)
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- The permutation of the braid of a word is the closure permutation of the word. -/
theorem braidPerm_wordBraid {N : ℕ} (w : BraidWord (N + 1)) :
    braidPerm N (wordBraid w) = closurePerm w := by
  induction w with
  | nil => simp [wordBraid]
  | cons c w ih =>
    have h : braidPerm N (crossingBraid c) = crossingSwap c := by
      unfold crossingBraid
      split_ifs
      · exact braidPerm_σ _
      · rw [map_inv, braidPerm_σ, Equiv.swap_inv]; rfl
    rw [closurePerm_cons, ← ih, ← h, ← map_mul]
    simp [wordBraid]

/-- The cycles of a permutation correspond to their least elements. -/
theorem nonempty_cycles_equiv {m : ℕ} (π : Equiv.Perm (Fin m)) :
    Nonempty (Quotient (Equiv.Perm.SameCycle.setoid π) ≃ Fin (cycleMins π).card) := by
  let f : cycleMins π → Quotient (Equiv.Perm.SameCycle.setoid π) := fun r => Quotient.mk _ r.1
  have hf : Function.Bijective f := by
    constructor
    · intro r s h
      have h' : π.SameCycle r.1 s.1 := Quotient.exact h
      exact Subtype.ext (le_antisymm (mem_cycleMins.mp r.2 _ h') (mem_cycleMins.mp s.2 _ h'.symm))
    · intro q
      induction q using Quotient.inductionOn with
      | h a =>
        have hS : (Finset.univ.filter fun s => π.SameCycle a s).Nonempty :=
          ⟨a, by simp [Equiv.Perm.SameCycle.refl]⟩
        have hm := Finset.min'_mem _ hS
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hm
        exact ⟨⟨_, mem_cycleMins.mpr fun s hs =>
          Finset.min'_le _ s (by simpa using hm.trans hs)⟩, Quotient.sound hm.symm⟩
  exact ⟨(Equiv.ofBijective f hf).symm.trans (cycleMins π).equivFin⟩

/-- The components of the closure of a word are the cycles of its braid. -/
theorem nonempty_cycles_equiv_components {N : ℕ} (w : BraidWord (N + 1)) :
    Nonempty (Cycles (wordBraid w) ≃ Fin (closureLink w).k) := by
  unfold Cycles
  rw [braidPerm_wordBraid, closureLink_k, reps_eq_cycleMins, endPerm_eq_inv, cycleMins_inv]
  exact nonempty_cycles_equiv _

/-- **First homology of the complement of a closed braid, and the Borromean rings.**

1. The abelianised fundamental group of the complement of the closure of a braid word is free
   abelian, of rank the number of components.
2. The Borromean rings and the closure of the trivial braid on three strands both have three
   components.
3. Their fundamental groups are not isomorphic. -/
-- Ref: [leitner2026] prop:link-complement-first-homology
theorem link_complement_first_homology :
    (∀ (N : ℕ) (w : BraidWord (N + 1)) (v : {v : Fin 3 → ℝ // v ∉ (closureLink w).carrier}),
      Nonempty (Abelianization (FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink w).carrier} v)
        ≃* Multiplicative (Fin (closureLink w).k →₀ ℤ))) ∧
    ((closureLink (borromeanSignedWord.map ofLetter)).k = 3 ∧
      (closureLink ([] : BraidWord 3)).k = 3) ∧
    ∀ (v : {v : Fin 3 → ℝ // v ∉ (closureLink (borromeanSignedWord.map ofLetter)).carrier})
      (v' : {v : Fin 3 → ℝ // v ∉ (closureLink ([] : BraidWord 3)).carrier}),
      IsEmpty (FundamentalGroup _ v ≃* FundamentalGroup _ v') := by
  refine ⟨fun N w v => ?_, ⟨?_, ?_⟩, fun v v' => ⟨fun e => ?_⟩⟩
  · obtain ⟨e1⟩ := nonempty_fundamentalGroup_equiv w v
    obtain ⟨e2, -⟩ := exists_abelianizationEquiv (wordBraid w)
    obtain ⟨e3⟩ := nonempty_cycles_equiv_components w
    exact ⟨(e1.abelianizationCongr.trans e2).trans
      (Finsupp.domCongr e3 : _ ≃+ (Fin (closureLink w).k →₀ ℤ)).toMultiplicative⟩
  · have h : closurePerm (borromeanSignedWord.map ofLetter) = 1 := by decide
    rw [closureLink_k_eq_components, components, h]; simp
  · rw [closureLink_k_eq_components, components_nil]
  · obtain ⟨e1⟩ := nonempty_fundamentalGroup_equiv_borromean v
    obtain ⟨e2⟩ := nonempty_fundamentalGroup_equiv (N := 2) [] v'
    exact isEmpty_mulEquiv_trivial.false ((e2.symm.trans e.symm).trans e1)

end BraidKnotOctonion.ClosedBraidPlane
