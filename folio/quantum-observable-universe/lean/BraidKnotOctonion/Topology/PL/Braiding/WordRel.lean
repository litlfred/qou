-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Logic.Relation
import Mathlib.Data.Nat.Notation

set_option autoImplicit false

/-!
# Braid moves on words

Words in the letters `σ_i^{±1}`, `i < m`, written as lists of `(i, b)` with `b = true` for
`σ_i`. A **braid move** replaces, inside a word,

* `σ_i^b σ_i^{-b}` by nothing (a pair that cancels);
* `σ_i^b σ_j^c` by `σ_j^c σ_i^b`, for `j ≥ i + 2` (far generators commute);
* `σ_i^a σ_{i+1}^b σ_i^c` by `σ_{i+1}^c σ_i^b σ_{i+1}^a`, when `b = a` or `b = c` (the braid relation
  and its signed forms).

Words related by braid moves are equal in the braid group
(`QOU/BraidsAndKnots/GenBraid/WordRelBraid.lean`).

## What is a DEFINITION here

* `WordStep`, `WordRel` — one braid move, and the equivalence they generate.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- **One braid move** on words in the letters `σ_i^{±1}`, `i < m`. -/
inductive WordStep {m : ℕ} : List (Fin m × Bool) → List (Fin m × Bool) → Prop
  | cancel (u v : List (Fin m × Bool)) (i : Fin m) (b : Bool) :
      WordStep (u ++ (i, b) :: (i, !b) :: v) (u ++ v)
  | comm (u v : List (Fin m × Bool)) (i j : Fin m) (b c : Bool) (h : i.val + 2 ≤ j.val) :
      WordStep (u ++ (i, b) :: (j, c) :: v) (u ++ (j, c) :: (i, b) :: v)
  | braid (u v : List (Fin m × Bool)) (i j : Fin m) (h : i.val + 1 = j.val) (a b c : Bool)
      (hb : b = a ∨ b = c) :
      WordStep (u ++ (i, a) :: (j, b) :: (i, c) :: v) (u ++ (j, c) :: (i, b) :: (j, a) :: v)

/-- **Words related by braid moves.** -/
def WordRel {m : ℕ} : List (Fin m × Bool) → List (Fin m × Bool) → Prop := Relation.EqvGen WordStep

lemma WordRel.refl {m : ℕ} (l : List (Fin m × Bool)) : WordRel l l := Relation.EqvGen.refl l

lemma WordRel.symm {m : ℕ} {l l' : List (Fin m × Bool)} (h : WordRel l l') : WordRel l' l :=
  Relation.EqvGen.symm _ _ h

lemma WordRel.trans {m : ℕ} {l l' l'' : List (Fin m × Bool)} (h : WordRel l l')
    (h' : WordRel l' l'') : WordRel l l'' := Relation.EqvGen.trans _ _ _ h h'

/-- **Braid moves inside a word.** -/
lemma WordRel.append {m : ℕ} {l l' : List (Fin m × Bool)} (h : WordRel l l')
    (u v : List (Fin m × Bool)) : WordRel (u ++ l ++ v) (u ++ l' ++ v) := by
  induction h with
  | rel a b hab =>
    refine Relation.EqvGen.rel _ _ ?_
    cases hab with
    | cancel w z i b =>
      have := WordStep.cancel (u ++ w) (z ++ v) i b
      simpa [List.append_assoc] using this
    | comm w z i j b c hij =>
      have := WordStep.comm (u ++ w) (z ++ v) i j b c hij
      simpa [List.append_assoc] using this
    | braid w z i j hij a b c hb =>
      have := WordStep.braid (u ++ w) (z ++ v) i j hij a b c hb
      simpa [List.append_assoc] using this
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2

end QOU.MathlibExt.PL
