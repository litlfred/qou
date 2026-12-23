/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Moves
import QOU.BraidsAndKnots.GenBraid.BraidRelation
import QOU.BraidsAndKnots.LinkCarrier
import Mathlib.GroupTheory.FreeGroup.Reduce

set_option autoImplicit false

/-!
# The closure of an abstract braid

`QOU.LinkCarrier.Braid m` is the Artin braid group on `m + 1` strands, the presented group on
generators `Fin m` with the braid relators `rels m`. This file sends a braid to the Δ-class of
the geometric closure of a word representing it:

  `braidLink m : Braid m → Quotient deltaSetoid`.

## The construction

A free-group word, a list of letters `(i, b)` with `i : Fin m`, is read as the braid word on
`m + 1` strands with crossings `σᵢ^±` (`toBraidWord`). Its link is the closure of that braid word
followed by the padding `pad m = [σ₀, σ₀⁻¹]` (empty when `m = 0`). With the padding every word
move happens next to a nonempty word, which the second Reidemeister move needs
(`closureLink_rII`).

1. A free reduction step `L₁ ++ (x, b) :: (x, !b) :: L₂ → L₁ ++ L₂` is the second Reidemeister move
   on the braid word, so the class is constant on free-group elements (`linkOfFree`).
2. The elements `r` with `linkOfFree (g * r * h) = linkOfFree (g * h)` for all `g, h` form a normal
   subgroup (`fixers`). Each relator lies in it: `σᵢ σⱼ σᵢ = σⱼ σᵢ σⱼ` by the braid relation
   (`closureLink_braid_uniform`), `σᵢ σⱼ = σⱼ σᵢ` by far commutation (`closureLink_far`). So the
   normal closure of the relators lies in it, and the class descends to `Braid m`.
3. For a nonempty word the padding can be removed, again by the second Reidemeister move
   (`braidLink_mk`). Every braid on at least two strands has a nonempty word (`exists_ne_nil_mk`),
   so `braidLink` is the closure of the braid.
   For the empty word the padding is removed when the closures of `[c, c⁻¹]` and `[]` are
   Δ-equivalent (`braidLink_mk_of_rIIempty`).

## Main results

* `GeomBraid.braidLink` — **the closure of an abstract braid, a Δ-class of polygonal links.**
* `GeomBraid.braidLink_mk` — **for every nonempty word `L`, `braidLink (mk L)` is the class of
  `closureLink (toBraidWord L)`.**
* `GeomBraid.braidLink_mk_of_rIIempty` — the same for every word, given that the closures of
  `[c, c⁻¹]` and of the empty word are Δ-equivalent.
* `GeomBraid.exists_ne_nil_mk` — every braid on `m + 1 ≥ 2` strands is the class of a nonempty word.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure FreeGroup

/-- The Δ-classes of polygonal links in `ℝ³`. -/
abbrev LinkClass : Type := Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))

variable {m : ℕ}

/-- The crossing `σᵢ^±` on `m + 1` strands of a free-group letter `(i, b)`. -/
def letter (x : Fin m × Bool) : BraidCrossing (m + 1) := ⟨⟨x.1.val, by omega⟩, x.2⟩

/-- A free-group word read as a braid word on `m + 1` strands. -/
def toBraidWord (L : List (Fin m × Bool)) : BraidWord (m + 1) := L.map letter

lemma letter_not (x : Fin m) (b : Bool) : letter (x, !b) = flip (letter (x, b)) := rfl

/-- The padding `[σ₀, σ₀⁻¹]`, empty on one strand. -/
def pad : (m : ℕ) → BraidWord (m + 1)
  | 0 => []
  | _ + 1 => [⟨⟨0, by omega⟩, true⟩, flip ⟨⟨0, by omega⟩, true⟩]

/-- The link class of a free-group word: the closure of its braid word followed by the padding. -/
noncomputable def linkOfList (L : List (Fin m × Bool)) : LinkClass :=
  ⟦closureLink (toBraidWord L ++ pad m)⟧

lemma pad_ne_nil_of_letter (x : Fin m) : pad m ≠ [] := by
  cases m with
  | zero => exact x.elim0
  | succ k => simp [pad]

lemma linkOfList_step {L₁ L₂ : List (Fin m × Bool)} (h : Red.Step L₁ L₂) :
    linkOfList L₁ = linkOfList L₂ := by
  obtain @⟨L₁, L₂, x, b⟩ := h
  apply Quotient.sound
  show DeltaEquiv _ _
  have hp := pad_ne_nil_of_letter x
  have e1 : toBraidWord (L₁ ++ (x, b) :: (x, !b) :: L₂) ++ pad m =
      toBraidWord L₁ ++ [letter (x, b), flip (letter (x, b))] ++ (toBraidWord L₂ ++ pad m) := by
    simp [toBraidWord, letter_not]
  have e2 : toBraidWord (L₁ ++ L₂) ++ pad m = toBraidWord L₁ ++ (toBraidWord L₂ ++ pad m) := by
    simp [toBraidWord]
  rw [e1, e2]
  exact closureLink_rII _ _ _ (by simp [hp])

/-- The link class of a free-group element. -/
noncomputable def linkOfFree (g : FreeGroup (Fin m)) : LinkClass :=
  Quot.lift linkOfList (fun _ _ h => linkOfList_step h) g

@[simp] lemma linkOfFree_mk (L : List (Fin m × Bool)) : linkOfFree (mk L) = linkOfList L := rfl

/-- Two words with the same link in every context give elements that do not change the link of
any `g * _ * h`. -/
lemma linkOfFree_of_context {A B : List (Fin m × Bool)}
    (hAB : ∀ L₁ L₂, linkOfList (L₁ ++ A ++ L₂) = linkOfList (L₁ ++ B ++ L₂))
    (g h : FreeGroup (Fin m)) :
    linkOfFree (g * (mk A * (mk B)⁻¹) * h) = linkOfFree (g * h) := by
  set h' := (mk B)⁻¹ * h
  have e1 : g * (mk A * (mk B)⁻¹) * h = mk (g.toWord ++ A ++ h'.toWord) := by
    rw [← mul_mk, ← mul_mk, mk_toWord, mk_toWord]; simp only [h']; group
  have e2 : g * h = mk (g.toWord ++ B ++ h'.toWord) := by
    rw [← mul_mk, ← mul_mk, mk_toWord, mk_toWord]; simp only [h']; group
  rw [e1, e2, linkOfFree_mk, linkOfFree_mk, hAB]

/-- The elements `r` with `linkOfFree (g * r * h) = linkOfFree (g * h)` for all `g, h`. -/
def fixers (m : ℕ) : Subgroup (FreeGroup (Fin m)) where
  carrier := {r | ∀ g h, linkOfFree (g * r * h) = linkOfFree (g * h)}
  one_mem' := fun g h => by rw [mul_one]
  mul_mem' := by
    intro r s hr hs g h
    rw [show g * (r * s) * h = g * r * (s * h) by group, hr, ← mul_assoc, hs]
  inv_mem' := by
    intro r hr g h
    rw [← hr (g * r⁻¹) h]
    congr 1
    group

instance fixers_normal (m : ℕ) : (fixers m).Normal where
  conj_mem := by
    intro r hr x g h
    rw [show g * (x * r * x⁻¹) * h = g * x * r * (x⁻¹ * h) by group, hr]
    congr 1
    group

lemma mk_three (i j : Fin m) :
    (of i * of j * of i : FreeGroup (Fin m)) = mk [(i, true), (j, true), (i, true)] := by
  simp only [of, mul_mk]; rfl

lemma mk_two (i j : Fin m) : (of i * of j : FreeGroup (Fin m)) = mk [(i, true), (j, true)] := by
  simp only [of, mul_mk]; rfl

lemma rels_le_fixers : QOU.LinkCarrier.rels m ⊆ fixers m := by
  rintro r ⟨i, j, ⟨hij, rfl⟩ | ⟨hij, rfl⟩⟩ g h
  · rw [mk_three, mk_three]
    refine linkOfFree_of_context (fun L₁ L₂ => Quotient.sound ?_) g h
    show DeltaEquiv _ _
    have e : ∀ A : List (Fin m × Bool), toBraidWord (L₁ ++ A ++ L₂) ++ pad m =
        toBraidWord L₁ ++ toBraidWord A ++ (toBraidWord L₂ ++ pad m) := by
      intro A; simp [toBraidWord]
    rw [e, e]
    exact closureLink_braid_uniform _ _ (letter (i, true)) (letter (j, true))
      (by simp [letter]; omega) rfl
  · rw [mk_two, mk_two]
    refine linkOfFree_of_context (fun L₁ L₂ => Quotient.sound ?_) g h
    show DeltaEquiv _ _
    have e : ∀ A : List (Fin m × Bool), toBraidWord (L₁ ++ A ++ L₂) ++ pad m =
        toBraidWord L₁ ++ toBraidWord A ++ (toBraidWord L₂ ++ pad m) := by
      intro A; simp [toBraidWord]
    rw [e, e]
    exact closureLink_far _ _ (letter (i, true)) (letter (j, true)) (Or.inl (by simp [letter]; omega))

lemma normalClosure_le_fixers : Subgroup.normalClosure (QOU.LinkCarrier.rels m) ≤ fixers m :=
  Subgroup.normalClosure_le_normal rels_le_fixers

/-- **The closure of an abstract braid**: the Δ-class of the closure of any word representing it
(up to the padding, removed in `braidLink_mk`). -/
noncomputable def braidLink (m : ℕ) : QOU.LinkCarrier.Braid m → LinkClass :=
  Quotient.lift (linkOfFree (m := m)) (by
    intro a b hab
    have hmem : a⁻¹ * b ∈ fixers m :=
      normalClosure_le_fixers (QuotientGroup.leftRel_apply.mp hab)
    have := hmem a 1
    rw [mul_one, mul_one, mul_inv_cancel_left] at this
    exact this.symm)

lemma braidLink_mk_eq (L : List (Fin m × Bool)) :
    braidLink m (QuotientGroup.mk (mk L)) = ⟦closureLink (toBraidWord L ++ pad m)⟧ := rfl

/-- **For a nonempty word `L`, `braidLink (mk L)` is the Δ-class of `closureLink (toBraidWord L)`.** -/
theorem braidLink_mk (L : List (Fin m × Bool)) (hL : L ≠ []) :
    braidLink m (QuotientGroup.mk (mk L)) = ⟦closureLink (toBraidWord L)⟧ := by
  rw [braidLink_mk_eq]
  obtain ⟨x, L', rfl⟩ := List.exists_cons_of_ne_nil hL
  cases m with
  | zero => exact x.1.elim0
  | succ k =>
    apply Quotient.sound
    show DeltaEquiv _ _
    have h := closureLink_rII (toBraidWord (x :: L')) [] ⟨⟨0, by omega⟩, true⟩ (by simp [toBraidWord])
    simpa [pad] using h

/-- Every braid is the class of a nonempty word. -/
theorem exists_ne_nil_mk (b : QOU.LinkCarrier.Braid m) (hm : 0 < m) :
    ∃ L : List (Fin m × Bool), L ≠ [] ∧ (QuotientGroup.mk (mk L) : QOU.LinkCarrier.Braid m) = b := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective b
  refine ⟨g.toWord ++ [(⟨0, hm⟩, true), (⟨0, hm⟩, false)], by simp, ?_⟩
  have h1 : (mk [((⟨0, hm⟩ : Fin m), true), (⟨0, hm⟩, false)] : FreeGroup (Fin m)) = 1 := by
    rw [← mul_inv_cancel (of (⟨0, hm⟩ : Fin m))]; simp [of, inv_mk, invRev, mul_mk]
  congr 1
  rw [← mul_mk, mk_toWord, h1, mul_one]

/-- Given that the closures of `[c, c⁻¹]` and of the empty word are Δ-equivalent, `braidLink (mk L)`
is the Δ-class of `closureLink (toBraidWord L)` for every word `L`. -/
theorem braidLink_mk_of_rIIempty
    (hRIIempty : ∀ c : BraidCrossing (m + 1),
      DeltaEquiv (closureLink [c, flip c]) (closureLink ([] : BraidWord (m + 1))))
    (L : List (Fin m × Bool)) :
    braidLink m (QuotientGroup.mk (mk L)) = ⟦closureLink (toBraidWord L)⟧ := by
  by_cases hL : L = []
  · subst hL
    rw [braidLink_mk_eq]
    cases m with
    | zero => rfl
    | succ k => exact Quotient.sound (hRIIempty _)
  · exact braidLink_mk L hL

end GeomBraid

end QOU.MathlibExt.PL
