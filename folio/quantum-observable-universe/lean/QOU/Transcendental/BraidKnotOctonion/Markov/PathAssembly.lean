/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathClass

set_option autoImplicit false

/-!
# Words read along an isotopy through closed braids: the assembly

Part of the path half of the hard direction of Markov's theorem. An **angular structure** of a
closed braid `L` (`AngStruct L`) is the data of an angular closed braid whose edges subdivide those
of `L`; its **class** (`AngStruct.cls`) is the class of its data (`PathClass`). This file shows how
the invariance of words along isotopies follows from three properties of classes:

* `Independent` — two angular structures of one closed braid have the same class;
* `DeltaTransport` — across a positive-turn Δ-move, in either direction, every angular structure of
  one link has an angular structure of the other with the same class;
* the one-vertex move theorem `MoveVertex` (which makes classes exist).

A link that reads a word has an angular structure whose class is the closure of the word
(`AngStruct.exists_ofReads`), and an isotopy through closed braids carries angular
structures along with their classes (`transport`). So `isotopyInvariant_of` gives the statement
`GoodEquiv L L' → Reads L l → Reads L' l' → close (wordBraid l) = close (wordBraid l')`.

No `sorry`, no axiom, no empirical input; the three properties enter as hypotheses.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink AngRead QOU.LinkCarrier

/-- The one-vertex move theorem for all strands, half-planes and permutations. -/
def MoveVertexAll : Prop :=
  ∀ (m M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ), MoveVertex M σ d

/-- **An angular structure of `L`**: the data of an angular closed braid whose edges subdivide
those of `L`. -/
structure AngStruct (L : PolygonalLink ℝ (Fin 3 → ℝ)) where
  m : ℕ
  M : ℕ
  σ : Equiv.Perm (Fin (m + 1))
  d : ℕ → ℝ × ℝ
  D : Fin (m + 1) → ℕ → ℝ × ℝ
  ang : AngData M σ d D
  sub : SubdividedBy L ang.link

namespace AngStruct

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- **The class of an angular structure.** -/
noncomputable def cls (hMV : MoveVertexAll) (S : AngStruct L) : BraidClosure :=
  (box_class (hMV S.m S.M S.σ S.d) S.ang).choose

lemma locClass_cls (hMV : MoveVertexAll) (S : AngStruct L) :
    LocClass S.M S.σ S.D (S.cls hMV) :=
  (box_class (hMV S.m S.M S.σ S.d) S.ang).choose_spec

lemma cls_eq_of_locClass (hMV : MoveVertexAll) (S : AngStruct L) {β : BraidClosure}
    (h : LocClass S.M S.σ S.D β) : S.cls hMV = β :=
  locClass_unique S.ang.three (S.locClass_cls hMV) h

/-- A link with the same directed edges has the same angular structures. -/
def congr (S : AngStruct L) (e : L.dedges = L'.dedges) : AngStruct L' :=
  ⟨S.m, S.M, S.σ, S.d, S.D, S.ang, ⟨fun f hf => S.sub.vtx f (e ▸ hf),
    fun f hf => by obtain ⟨a, b, hab, h⟩ := S.sub.edge f hf; exact ⟨a, b, e ▸ hab, h⟩⟩⟩

@[simp] lemma cls_congr (hMV : MoveVertexAll) (S : AngStruct L) (e : L.dedges = L'.dedges) :
    (S.congr e).cls hMV = S.cls hMV := rfl

lemma subdividedBy_of_eq {K : PolygonalLink ℝ (Fin 3 → ℝ)} (e : L.dedges = K.dedges) :
    SubdividedBy L K := by
  refine ⟨fun f hf => ⟨f.2, e ▸ hf⟩, fun f hf => ⟨f.1, f.2, e ▸ hf, 0, 1, le_rfl, zero_lt_one,
    le_rfl, ?_, ?_⟩⟩
  · simp [pt]
  · simp [pt]

/-- **A link that reads a word has an angular structure whose class is the closure of the word.** -/
lemma exists_ofReads (hMV : MoveVertexAll) {m : ℕ} {l : List (Fin m × Bool)} (h : Reads L l) :
    ∃ S : AngStruct L, S.cls hMV = close (wordBraid l) := by
  obtain ⟨M, hM, σ, d, D, hp, hY, hdet, hsec, hG, e, hw⟩ := h
  have ang : AngData M σ d D := ⟨hM, hY, hdet, hsec, slabDistinct_of_passInjective _ _ _ _ hY hp⟩
  refine ⟨⟨m, M, σ, d, D, ang, subdividedBy_of_eq (by rw [e, AngData.link_dedges, passClosure_dedges]; rfl)⟩,
    cls_eq_of_locClass hMV _ ?_⟩
  rw [← hw]
  exact locClass_of_generic ang hG

end AngStruct

/-- **Independence**: two angular structures of one closed braid have the same class. -/
def Independent (hMV : MoveVertexAll) : Prop :=
  ∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S S' : AngStruct L), S.cls hMV = S'.cls hMV

/-- **Transport across a Δ-move**: for a positive-turn Δ-move between closed braids, in either
direction, every angular structure of one link has one of the other with the same class. -/
def DeltaTransport (hMV : MoveVertexAll) : Prop :=
  ∀ (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) (a b x : Fin 3 → ℝ), L.IsBraided → L'.IsBraided →
    IsDelta L L' a b x → 0 < turn a b → 0 < turn a x → 0 < turn x b →
      (∀ S : AngStruct L, ∃ S' : AngStruct L', S'.cls hMV = S.cls hMV) ∧
      (∀ S' : AngStruct L', ∃ S : AngStruct L, S.cls hMV = S'.cls hMV)

/-- **Isotopies through closed braids carry angular structures and their classes.** -/
theorem transport (hMV : MoveVertexAll) (hΔ : DeltaTransport hMV) {B B' : ClosedBraidLink}
    (h : Relation.EqvGen (fun B B' : ClosedBraidLink => GoodStep B.1 B'.1) B B') :
    (∀ S : AngStruct B.1, ∃ S' : AngStruct B'.1, S'.cls hMV = S.cls hMV) ∧
      (∀ S' : AngStruct B'.1, ∃ S : AngStruct B.1, S.cls hMV = S'.cls hMV) := by
  induction h with
  | rel B B' hs =>
    cases hs with
    | same e => exact ⟨fun S => ⟨S.congr e, rfl⟩, fun S' => ⟨S'.congr e.symm, rfl⟩⟩
    | delta a b x hd hab hax hxb => exact hΔ _ _ a b x B.2 B'.2 hd hab hax hxb
  | refl => exact ⟨fun S => ⟨S, rfl⟩, fun S => ⟨S, rfl⟩⟩
  | symm _ _ _ ih => exact ⟨ih.2, ih.1⟩
  | trans _ _ _ _ _ ih ih' =>
    refine ⟨fun S => ?_, fun S'' => ?_⟩
    · obtain ⟨S', e⟩ := ih.1 S
      obtain ⟨S'', e'⟩ := ih'.1 S'
      exact ⟨S'', e'.trans e⟩
    · obtain ⟨S', e⟩ := ih'.2 S''
      obtain ⟨S, e'⟩ := ih.2 S'
      exact ⟨S, e'.trans e⟩

/-- **Words read along an isotopy through closed braids have the same class**, from the one-vertex
move theorem, independence and transport across Δ-moves. -/
theorem isotopyInvariant_of (hMV : MoveVertexAll) (hI : Independent hMV) (hΔ : DeltaTransport hMV)
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {m m' : ℕ} {l : List (Fin m × Bool)}
    {l' : List (Fin m' × Bool)} (h : GoodEquiv L L') (hl : Reads L l) (hl' : Reads L' l') :
    close (wordBraid l) = close (wordBraid l') := by
  obtain ⟨hL, hL', e⟩ := h
  obtain ⟨S, hS⟩ := AngStruct.exists_ofReads hMV hl
  obtain ⟨S'', hS''⟩ := AngStruct.exists_ofReads hMV hl'
  obtain ⟨S', hS'⟩ := (transport hMV hΔ e).1 S
  rw [← hS, ← hS'', ← hS']
  exact hI _ _ _

end QOU.MathlibExt.PL
