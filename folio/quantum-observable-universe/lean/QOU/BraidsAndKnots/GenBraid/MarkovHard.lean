/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.InnerStab
import QOU.BraidsAndKnots.GenBraid.MarkovLink
import QOU.BraidsAndKnots.GenBraid.ReadsClosure
import QOU.BraidsAndKnots.LinkCarrierLibraryBridge
import BraidKnotOctonion.Topology.PL.Markov.Geometric
import BraidKnotOctonion.Topology.PL.Markov.Parts
import BraidKnotOctonion.Topology.PL.Markov.Strand
import HeckeTemperleyLieb.LinkDiagramBraidMarkov

set_option autoImplicit false

/-!
# From closed braids in space to Markov equivalence

Markov's theorem says that two braids with equivalent closures are related by conjugation and
stabilisation. In space, two closed braids with equivalent links are joined by isotopies through
closed braids and by stabilisations (`closedBraidEquiv_iff_deltaEquiv`). Every closed braid is
isotopic to one that reads a word (`PolygonalLink.IsBraided.exists_reads`), and a stabilisation adds
one innermost letter to a word (`StabStep.words`), which does not change the class of the closed
braid (`close_wordBraid_inner`).

What is left is one statement on isotopies: words read along one isotopy through closed braids
have the same class (`IsotopyInvariant`). This file proves that Markov's theorem follows from it.

* `ClosedBraidEquiv.close_eq` : under `IsotopyInvariant`, words read from equivalent closed braids
  have the same class.
* `GeomBraid.markov_of_isotopyInvariant` : under `IsotopyInvariant`, two braids have equivalent
  closures if and only if they are Markov equivalent.
* `GeomBraid.library_markov_of_isotopyInvariant` : the same for the Artin tower of the library.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.LinkCarrier PolygonalLink
open QOU.MathlibExt.Braid (BraidGroup)

/-- **Words read along an isotopy through closed braids have the same class.** -/
def IsotopyInvariant : Prop :=
  ∀ (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) (m m' : ℕ) (l : List (Fin m × Bool))
    (l' : List (Fin m' × Bool)), GoodEquiv L L' → Reads L l → Reads L' l' →
      close (wordBraid l) = close (wordBraid l')

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma k_pos_of_nonempty (h : L.dedges.Nonempty) : 0 < L.k := by
  obtain ⟨-, i, -⟩ := h
  exact i.pos

lemma Reads.nonempty {m : ℕ} {l : List (Fin m × Bool)} (h : Reads L l) : L.dedges.Nonempty := by
  obtain ⟨M, hM, σ, d, D, hp, -, -, -, -, e, -⟩ := h
  rw [e, passClosure_dedges]
  exact ⟨_, 0, 0, by omega, rfl⟩

lemma GoodStep.nonempty_iff (h : GoodStep L L') : L.dedges.Nonempty ↔ L'.dedges.Nonempty := by
  cases h with
  | same h => rw [h]
  | delta _ _ _ h => exact ⟨fun _ => ⟨_, h.ac⟩, fun _ => ⟨_, h.mem⟩⟩

lemma StabStep.nonempty_iff (h : StabStep L L') : L.dedges.Nonempty ↔ L'.dedges.Nonempty := by
  cases h with
  | right _ _ _ _ _ h h' => exact ⟨fun _ => ⟨_, h'.ac⟩, fun _ => ⟨_, h.mem⟩⟩
  | left _ _ _ _ _ h h' => exact ⟨fun _ => ⟨_, h'.ac⟩, fun _ => ⟨_, h.mem⟩⟩

lemma ClosedBraidEquiv.nonempty_iff {B B' : ClosedBraidLink ℝ} (h : ClosedBraidEquiv B B') :
    B.1.dedges.Nonempty ↔ B'.1.dedges.Nonempty := by
  induction h with
  | rel _ _ h => exact h.elim GoodStep.nonempty_iff StabStep.nonempty_iff
  | refl _ => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

/-- **Words read from equivalent closed braids have the same class.** -/
theorem ClosedBraidEquiv.close_eq (H : IsotopyInvariant) {B B' : ClosedBraidLink ℝ}
    (h : ClosedBraidEquiv B B') : ∀ (K K' : PolygonalLink ℝ (Fin 3 → ℝ)) (m m' : ℕ)
      (l : List (Fin m × Bool)) (l' : List (Fin m' × Bool)), GoodEquiv B.1 K → GoodEquiv B'.1 K' →
      B.1.dedges.Nonempty → Reads K l → Reads K' l' →
      close (wordBraid l) = close (wordBraid l') := by
  induction h with
  | rel B B' h =>
    intro K K' m m' l l' g g' _ r r'
    rcases h with h | h
    · exact H K K' m m' l l' ((g.symm.trans ⟨B.2, B'.2, .rel _ _ h⟩).trans g') r r'
    · obtain ⟨A, A', n, U, V, e, a1, a2, a3, a4⟩ := h.words B.2 B'.2
      rw [H _ _ _ _ _ _ (g.symm.trans a1) r a3, ← close_wordBraid_inner U V e]
      exact H _ _ _ _ _ _ (a2.symm.trans g') a4 r'
  | refl _ => exact fun K K' m m' l l' g g' _ r r' => H K K' m m' l l' (g.symm.trans g') r r'
  | symm B B' h ih =>
    exact fun K K' m m' l l' g g' hn r r' =>
      (ih K' K m' m l' l g' g ((ClosedBraidEquiv.nonempty_iff h).2 hn) r' r).symm
  | trans B A B' h h' ih ih' =>
    intro K K' m m' l l' g g' hn r r'
    have hn' := (ClosedBraidEquiv.nonempty_iff h).1 hn
    obtain ⟨Q, n, w, q, s⟩ := A.2.exists_reads (k_pos_of_nonempty hn')
    exact (ih K Q m n l w g q hn r s).trans (ih' Q K' n m' w l' q g' hn' s r')

namespace GeomBraid

lemma toLetter_toBraidWord {m : ℕ} (l : List (Fin m × Bool)) :
    (toBraidWord l).map Bridge.BentWord.toLetter = l := by
  simp only [toBraidWord, List.map_map]
  exact List.map_id'' (fun _ => rfl) l

/-- **Markov's theorem, from the invariance of words along isotopies**: two braids have equivalent
closures if and only if they are Markov equivalent. -/
theorem markov_of_isotopyInvariant (H : IsotopyInvariant) (a b : AnyBraid) :
    braidLink a.1 a.2 = braidLink b.1 b.2 ↔ QOU.LinkCarrier.MarkovEquiv a b := by
  rw [← close_eq_iff]
  refine ⟨fun h => ?_, fun h => by rw [← closureClass_close, h, closureClass_close]⟩
  obtain ⟨m, a⟩ := a
  obtain ⟨n, b⟩ := b
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective a
  obtain ⟨g', rfl⟩ := QuotientGroup.mk_surjective b
  rw [← FreeGroup.mk_toWord (x := g), ← FreeGroup.mk_toWord (x := g')] at h ⊢
  dsimp only at h
  rw [braidLink_mk, braidLink_mk] at h
  have h : DeltaEquiv _ _ := Quotient.exact h
  obtain ⟨A, d, hA, r⟩ := exists_reads_closureLink (toBraidWord g.toWord)
  obtain ⟨A', d', hA', r'⟩ := exists_reads_closureLink (toBraidWord g'.toWord)
  rw [toLetter_toBraidWord] at r r'
  have e : ClosedBraidEquiv ⟨A, hA⟩ ⟨A', hA'⟩ := closedBraidEquiv_iff_deltaEquiv.2
    (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ d) (Relation.EqvGen.trans _ _ _ h d'))
  exact e.close_eq H A A' _ _ _ _ (.same hA rfl) (.same hA' rfl) r.nonempty r r'

lemma libraryEquiv_stab (m : ℕ) (b : QOU.LinkCarrier.Braid m) :
    libraryEquiv (m + 1) (stab m b) = _root_.PLDiagram.braidIncl m (libraryEquiv m b) := by
  have : (libraryEquiv (m + 1)).toMonoidHom.comp (stab m) =
      (_root_.PLDiagram.braidIncl m).comp (libraryEquiv m).toMonoidHom := by
    refine hom_ext fun i => ?_
    show libraryEquiv (m + 1) (stab m (σ i)) = _root_.PLDiagram.braidIncl m (libraryEquiv m (σ i))
    rw [stab_σ, libraryEquiv_σ, libraryEquiv_σ]
    symm
    unfold _root_.PLDiagram.braidIncl
    exact PresentedGroup.toGroup.of _
  exact DFunLike.congr_fun this b

/-- **The Markov moves of the two carriers of the braid groups are the same.** -/
theorem markovEquiv_library_iff (a b : AnyBraid) :
    QOU.LinkCarrier.MarkovEquiv a b ↔ MarkovMoves.MarkovEquiv _root_.PLDiagram.artinBraidTower
      ⟨a.1, libraryEquiv a.1 a.2⟩ ⟨b.1, libraryEquiv b.1 b.2⟩ := by
  constructor
  · intro h
    induction h with
    | rel _ _ h =>
      cases h with
      | conj m g b =>
        refine .rel _ _ ?_
        have := MarkovMoves.Move.conj (T := _root_.PLDiagram.artinBraidTower) m
          (libraryEquiv m g) (libraryEquiv m b * (libraryEquiv m g)⁻¹)
        simpa [mul_assoc] using this
      | stabPos m b =>
        refine .symm (.rel _ _ ?_)
        have := MarkovMoves.Move.stab (T := _root_.PLDiagram.artinBraidTower) m (libraryEquiv m b)
        simpa [libraryEquiv_stab, σlast, _root_.PLDiagram.artinBraidTower] using this
      | stabNeg m b =>
        refine .symm (.rel _ _ ?_)
        have := MarkovMoves.Move.stabInv (T := _root_.PLDiagram.artinBraidTower) m (libraryEquiv m b)
        simpa [libraryEquiv_stab, σlast, _root_.PLDiagram.artinBraidTower] using this
    | refl _ => exact .refl _
    | symm _ _ _ ih => exact .symm ih
    | trans _ _ _ _ _ ih ih' => exact .trans ih ih'
  · intro h
    have key : ∀ x y : MarkovMoves.Tot BraidGroup, MarkovMoves.MarkovEquiv _root_.PLDiagram.artinBraidTower x y →
        QOU.LinkCarrier.MarkovEquiv ⟨x.1, (libraryEquiv x.1).symm x.2⟩
          ⟨y.1, (libraryEquiv y.1).symm y.2⟩ := by
      intro x y h
      induction h with
      | rel _ _ h =>
        cases h with
        | conj m g b =>
          refine .rel _ _ ?_
          have := MarkovStep.conj m ((libraryEquiv m).symm g)
            ((libraryEquiv m).symm b * (libraryEquiv m).symm g)
          simpa [mul_assoc] using this
        | stab m b =>
          refine .symm _ _ (.rel _ _ ?_)
          have := MarkovStep.stabPos m ((libraryEquiv m).symm b)
          have e : (libraryEquiv (m + 1)).symm (_root_.PLDiagram.artinBraidTower.incl m b *
              _root_.PLDiagram.artinBraidTower.gen m) = stab m ((libraryEquiv m).symm b) * σlast m := by
            rw [MulEquiv.symm_apply_eq]
            simp [libraryEquiv_stab, σlast, _root_.PLDiagram.artinBraidTower]
          rw [e]; exact this
        | stabInv m b =>
          refine .symm _ _ (.rel _ _ ?_)
          have := MarkovStep.stabNeg m ((libraryEquiv m).symm b)
          have e : (libraryEquiv (m + 1)).symm (_root_.PLDiagram.artinBraidTower.incl m b *
              (_root_.PLDiagram.artinBraidTower.gen m)⁻¹) =
                stab m ((libraryEquiv m).symm b) * (σlast m)⁻¹ := by
            rw [MulEquiv.symm_apply_eq]
            simp [libraryEquiv_stab, σlast, _root_.PLDiagram.artinBraidTower]
          rw [e]; exact this
      | refl _ => exact .refl _
      | symm _ _ _ ih => exact .symm _ _ ih
      | trans _ _ _ _ _ ih ih' => exact .trans _ _ _ ih ih'
    simpa using key _ _ h

/-- **Markov's theorem for the Artin braid groups of the library, from the invariance of words along
isotopies.** -/
theorem library_markov_of_isotopyInvariant (H : IsotopyInvariant) {m n : ℕ} (a : BraidGroup m)
    (b : BraidGroup n) :
    braidLink m ((libraryEquiv m).symm a) = braidLink n ((libraryEquiv n).symm b) ↔
      MarkovMoves.MarkovEquiv _root_.PLDiagram.artinBraidTower ⟨m, a⟩ ⟨n, b⟩ := by
  have := (markov_of_isotopyInvariant H ⟨m, (libraryEquiv m).symm a⟩
    ⟨n, (libraryEquiv n).symm b⟩).trans (markovEquiv_library_iff _ _)
  simpa using this

end GeomBraid

end QOU.MathlibExt.PL
