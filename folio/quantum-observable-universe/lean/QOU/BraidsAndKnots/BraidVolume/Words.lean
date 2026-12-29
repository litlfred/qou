import MathlibExt.LinkVolumeMoves
import Mathlib.GroupTheory.FreeGroup.Reduce
import QOU.BraidsAndKnots.LinkCarrier

/-!
# Words of the same braid have the same volume class

A word in the letters `σᵢ^{±1}`, `i < m`, spells a braid on `m + 1` strands (`spell`). Two words of the
same braid move every colouring in the same way, and their volume chains differ by relations and
boundaries (`same_of_spell_eq`). The words up to `SameChain` form a monoid, the letters are invertible in it,
and the braid relations hold there, so the braid group maps to its units.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains

variable (R : Type) [CommRing R]

/-- The words up to `SameChain`. -/
abbrev SameWords := (sameCon R).Quotient

/-- The class of a word. -/
def cls (w : Word) : SameWords R := (sameCon R).mk' (FreeMonoid.ofList w)

variable {R} in
theorem cls_eq {w w' : Word} : cls R w = cls R w' ↔ SameChain R w w' := (sameCon R).eq

theorem cls_nil : cls R [] = 1 := rfl

theorem cls_append (w w' : Word) : cls R (w ++ w') = cls R w * cls R w' := rfl

/-- A letter, as a unit. -/
def letterUnit (i : ℕ) : (SameWords R)ˣ where
  val := cls R [(i, true)]
  inv := cls R [(i, false)]
  val_inv := cls_eq.2 (same_cancel i true)
  inv_val := cls_eq.2 (same_cancel i false)

/-- The braid group on `m + 1` strands acts through the words up to `SameChain`. -/
def toSame (m : ℕ) : Braid m →* (SameWords R)ˣ :=
  lift (fun i => letterUnit R i)
    (fun i _ h => Units.ext (cls_eq.2 (h ▸ same_braid i.val)))
    (fun _ _ h => Units.ext (cls_eq.2 (same_far h true true)))

/-- The braid of a letter; letters outside the range give the trivial braid. -/
def letter (m : ℕ) (l : ℕ × Bool) : Braid m :=
  if h : l.1 < m then (if l.2 then σ ⟨l.1, h⟩ else (σ ⟨l.1, h⟩)⁻¹) else 1

/-- The braid that a word spells. -/
def spell (m : ℕ) (w : Word) : Braid m := (w.map (letter m)).prod

theorem spell_nil (m : ℕ) : spell m [] = 1 := rfl

theorem spell_append (m : ℕ) (w w' : Word) : spell m (w ++ w') = spell m w * spell m w' := by
  rw [spell, List.map_append, List.prod_append]; rfl

theorem toSame_spell {m : ℕ} {w : Word} (hw : Valid m w) :
    ((toSame R m (spell m w) : (SameWords R)ˣ) : SameWords R) = cls R w := by
  induction w with
  | nil => rw [spell_nil, map_one]; rfl
  | cons l w ih =>
    have hl : l.1 < m := hw l List.mem_cons_self
    rw [show l :: w = [l] ++ w from rfl, spell_append, map_mul, Units.val_mul,
      ih fun x hx => hw x (List.mem_cons_of_mem _ hx), cls_append]
    congr 1
    obtain ⟨i, b⟩ := l
    rw [spell, List.map_singleton, List.prod_singleton, letter, dif_pos hl]
    cases b
    · rw [if_neg (by simp), map_inv, toSame, lift_σ]; rfl
    · rw [if_pos rfl, toSame, lift_σ]; rfl

/-- **Words of the same braid have the same volume class.** -/
theorem same_of_spell_eq {m : ℕ} {w w' : Word} (hw : Valid m w) (hw' : Valid m w')
    (h : spell m w = spell m w') : SameChain R w w' := by
  rw [← cls_eq, ← toSame_spell R hw, ← toSame_spell R hw', h]

omit [CommRing R] in
theorem _root_.MathlibExt.CrossingChains.Valid.append {m : ℕ} {w w' : Word} (hw : Valid m w)
    (hw' : Valid m w') : Valid m (w ++ w') := fun l hl =>
  (List.mem_append.1 hl).elim (hw l) (hw' l)

/-- Every braid is spelled by a word. -/
theorem exists_spell {m : ℕ} (b : Braid m) : ∃ w, Valid m w ∧ spell m w = b := by
  have h1 : ∀ l : ℕ × Bool, l.1 < m → Valid m [l] := fun l hl x hx => by
    rw [List.mem_singleton.1 hx]; exact hl
  induction b using PresentedGroup.induction_on with
  | _ x =>
    induction x using FreeGroup.induction_on with
    | one => exact ⟨[], fun _ h => absurd h List.not_mem_nil, rfl⟩
    | of i => exact ⟨[(i, true)], h1 _ i.2, by
        rw [spell, List.map_singleton, List.prod_singleton, letter, dif_pos i.2, if_pos rfl]; rfl⟩
    | inv_of i _ => exact ⟨[(i, false)], h1 _ i.2, by
        rw [spell, List.map_singleton, List.prod_singleton, letter, dif_pos i.2, if_neg (by simp)]
        rfl⟩
    | mul x y hx hy =>
      obtain ⟨w, hw, h⟩ := hx
      obtain ⟨w', hw', h'⟩ := hy
      exact ⟨w ++ w', hw.append hw', by rw [spell_append, h, h']; rfl⟩

/-- The reduced word of an element of the free group on the generators. -/
def redWord {m : ℕ} (x : FreeGroup (Fin m)) : Word := x.toWord.map fun l => (l.1.val, l.2)

theorem valid_redWord {m : ℕ} (x : FreeGroup (Fin m)) : Valid m (redWord x) := fun l hl => by
  obtain ⟨a, -, rfl⟩ := List.mem_map.1 hl
  exact a.1.2

theorem spell_redWord {m : ℕ} (x : FreeGroup (Fin m)) :
    spell m (redWord x) = PresentedGroup.mk (rels m) x := by
  have h : ∀ L : List (Fin m × Bool), spell m (L.map fun l => (l.1.val, l.2)) =
      PresentedGroup.mk (rels m) (FreeGroup.mk L) := fun L => by
    induction L with
    | nil => rfl
    | cons l L ih =>
      rw [List.map_cons, show FreeGroup.mk (l :: L) = FreeGroup.mk [l] * FreeGroup.mk L by
        rw [FreeGroup.mul_mk]; rfl, map_mul, ← ih,
        show ∀ (a : ℕ × Bool) (w : Word), a :: w = [a] ++ w from fun _ _ => rfl, spell_append]
      congr 1
      obtain ⟨i, b⟩ := l
      rw [spell, List.map_singleton, List.prod_singleton, letter, dif_pos i.2]
      cases b
      · rw [if_neg (by simp)]; rfl
      · rw [if_pos rfl]; rfl
  rw [redWord, h, FreeGroup.mk_toWord]

theorem spell_stab {m : ℕ} {w : Word} (hw : Valid m w) : spell (m + 1) w = stab m (spell m w) := by
  induction w with
  | nil => rw [spell_nil, spell_nil, map_one]
  | cons l w ih =>
    have hl : l.1 < m := hw l List.mem_cons_self
    rw [show l :: w = [l] ++ w from rfl, spell_append, spell_append, map_mul,
      ih fun x hx => hw x (List.mem_cons_of_mem _ hx)]
    congr 1
    obtain ⟨i, b⟩ := l
    rw [spell, spell, List.map_singleton, List.map_singleton, List.prod_singleton,
      List.prod_singleton, letter, letter, dif_pos hl, dif_pos (Nat.lt_succ_of_lt hl)]
    cases b
    · rw [if_neg (by simp), if_neg (by simp), map_inv, stab_σ]; rfl
    · rw [if_pos rfl, if_pos rfl, stab_σ]; rfl

theorem spell_last (m : ℕ) (ε : Bool) :
    spell (m + 1) [(m, ε)] = if ε then σlast m else (σlast m)⁻¹ := by
  rw [spell, List.map_singleton, List.prod_singleton, letter, dif_pos (Nat.lt_succ_self m)]; rfl

end QOU.LinkCarrier
