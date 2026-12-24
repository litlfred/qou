import QOU.Nuclear.BondWordOptions

/-!
# Conditional class: the bond letter under the junction-only ruling

Owner, 2026-12-03 (card, relayed): *bond words may use only the two junction vertices*
`V(1), V(2)`. Then, after the 7–8 vertex card: *"add lean"*.
Audit: `docs/audits/2026-12-03-bond-letter-comparison.md` §7.

The ruling restricts the alphabet. It does **not** by itself select a letter carrying exchange:
under the fewest-vertex rule the cheapest reading-3 passers are `V(1)³` and `V(2)³`, which are the
identity at `q = 1` (`wordPerm_V1cube`, `wordPerm_V2cube`). A physical-sign letter needs one more
condition that is **not on record**: the bond word is non-trivial at `q = 1`.

`JunctionBondSelection` states that combined selection as a **Conditional** hypothesis, with no
instance. Reading 3 (every two-row level character of `F·X` is non-negative at the pin) is not
formalised here; it enters as the predicate parameter `passesReading3`. What is proved without the
class: the `q = 1` images of the candidate words (`decide`). What is proved from the class:
the selected word is not `V(1)³`/`V(2)³`, and if `B10` passes reading 3 while no shorter non-trivial
word does, the selected word has exactly six vertices.

Not decided here: the tie between `B10` and its reverse (no trace symmetry relates them; audit
2026-11-29 §4), and the fact that both fail reading 3 at `q = 1` (`b10Block33_window`).
-/

namespace QOU.Nuclear.JunctionBond

open Equiv QOU.Nuclear.BondWordOptions

/-- The `q = 1` image of a junction vertex: `0 ↦ V(1)`, `1 ↦ V(2)` on six strands. -/
def junctionVertex (i : Fin 2) : Perm (Fin 6) :=
  if i = 0 then vertex 1 (by omega) else vertex 2 (by omega)

/-- The `q = 1` image of a junction-only bond word (letters multiplied left to right). -/
def wordPerm (w : List (Fin 2)) : Perm (Fin 6) := (w.map junctionVertex).prod

/-- `B10 = V(1)V(2)²V(1)V(2)²` as a junction word. -/
def b10Word : List (Fin 2) := [0, 1, 1, 0, 1, 1]

/-- The reverse `V(2)²V(1)V(2)²V(1)`. -/
def b10revWord : List (Fin 2) := [1, 1, 0, 1, 1, 0]

/-- The ruled `V(2)³` is the identity at `q = 1`. -/
theorem wordPerm_V2cube : wordPerm [1, 1, 1] = 1 := by decide

/-- So is `V(1)³`. -/
theorem wordPerm_V1cube : wordPerm [0, 0, 0] = 1 := by decide

/-- The junction word `B10` has the `q = 1` image `bondB10` of `BondWordOptions`. -/
theorem wordPerm_b10 : wordPerm b10Word = bondB10 := by decide

/-- The reverse word has the image `bondB10rev`. -/
theorem wordPerm_b10rev : wordPerm b10revWord = bondB10rev := by decide

/-- Both B10 words are non-trivial at `q = 1`. -/
theorem wordPerm_b10_ne_one : wordPerm b10Word ≠ 1 ∧ wordPerm b10revWord ≠ 1 := by
  constructor <;> decide

/-- Every junction word is an even permutation at `q = 1` (each vertex is a 3-cycle). -/
theorem sign_wordPerm (w : List (Fin 2)) : Perm.sign (wordPerm w) = 1 := by
  induction w with
  | nil => simp [wordPerm]
  | cons a w ih =>
    have ha : Perm.sign (junctionVertex a) = 1 := by fin_cases a <;> decide
    simp only [wordPerm, List.map_cons, List.prod_cons, map_mul] at ih ⊢
    rw [ha, ih, mul_one]

/-- **Conditional (not on record).** The bond letter selected under the junction-only ruling
together with a non-triviality condition: a junction word, non-trivial at `q = 1`, passing
reading 3, with the fewest vertices among such words. No instance is given. -/
class JunctionBondSelection (passesReading3 : List (Fin 2) → Prop) : Prop where
  exists_selected : ∃ word : List (Fin 2),
    wordPerm word ≠ 1 ∧ passesReading3 word ∧
    ∀ w, wordPerm w ≠ 1 → passesReading3 w → word.length ≤ w.length

variable {P : List (Fin 2) → Prop}

/-- Under the class, the selected word is neither `V(2)³` nor `V(1)³`. -/
theorem selected_ne_cubes [h : JunctionBondSelection P] :
    ∃ word, wordPerm word ≠ 1 ∧ P word ∧ word ≠ [1, 1, 1] ∧ word ≠ [0, 0, 0] := by
  obtain ⟨word, hne, hp, -⟩ := h.exists_selected
  refine ⟨word, hne, hp, ?_, ?_⟩
  · rintro rfl; exact hne wordPerm_V2cube
  · rintro rfl; exact hne wordPerm_V1cube

/-- Under the class, if `B10` passes reading 3 and no non-trivial word of fewer than six vertices
does, the selected word has exactly six vertices (so it ties with `B10` in length). -/
theorem selected_length_eq_six [h : JunctionBondSelection P] (hb : P b10Word)
    (hshort : ∀ w : List (Fin 2), w.length < 6 → wordPerm w ≠ 1 → ¬ P w) :
    ∃ word, wordPerm word ≠ 1 ∧ P word ∧ word.length = 6 := by
  obtain ⟨word, hne, hp, hmin⟩ := h.exists_selected
  refine ⟨word, hne, hp, le_antisymm ?_ ?_⟩
  · exact hmin b10Word wordPerm_b10_ne_one.1 hb
  · by_contra hlt
    exact hshort word (by omega) hne hp

end QOU.Nuclear.JunctionBond
