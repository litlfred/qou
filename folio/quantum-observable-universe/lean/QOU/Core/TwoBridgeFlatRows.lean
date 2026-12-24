import QOU.Core.TwoBridgeFlat

/-!
# QOU.Core.TwoBridgeFlatRows — the equations of a flat cocycle, row by row

For a flat cocycle on the collapsed triangulation of a mixed 2-bridge word (`Word.FlatCocycle`), each
row of the table of face pairings gives three equations between potentials. We list them for a
**normal** cocycle, one whose elements are `1` on the faces that the path passes over the strand in the
middle of the diagram (`Word.FlatCocycle.Normal`). Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {Γ : Type*} [Group Γ] {one p : Fin (n + 1)}

namespace FlatCocycle

/-- **Normal** cocycles: the element is `1` for the face `N → I` and for the faces down the middle
column. -/
def Normal (c : w.FlatCocycle Γ) (one p : Fin (n + 1)) : Prop :=
  ∀ x y f g σ, w.Table one p x f y g σ → (f = 0 ∨ ∃ i, x = w.N i ∧ f = fa (w.letter i)) →
    c.el x f = 1

variable {c : w.FlatCocycle Γ}

/-- The equation of an edge of a row. -/
theorem tab (h : w.Mixed one p) {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (t : w.Table one p x f y g σ) (e e' : Sym2 (Fin 4)) (hk : f ∉ e ∧ ¬ e.IsDiag ∧ e' = e.map σ) :
    c.pot x e * c.el x f = c.pot y e' := by
  rw [hk.2.2]
  exact c.flat x y f g σ ((isTet_iff h x).1 (t.row h).1) ((isTet_iff h y).1 (t.row h).2.1)
    (t.row h).2.2.1 e hk.2.1 hk.1

section

variable (h : w.Mixed one p)
include h

theorem rows_NS {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    c.pot (w.N i) ax * c.el (w.N i) (fb (w.letter i)) = c.pot (w.S i) ax ∧
      c.pot (w.N i) (e0a (w.letter i)) * c.el (w.N i) (fb (w.letter i)) =
        c.pot (w.S i) (e0b (w.letter i)) ∧
      c.pot (w.N i) (e1a (w.letter i)) * c.el (w.N i) (fb (w.letter i)) =
        c.pot (w.S i) (e1b (w.letter i)) := by
  have t := Table.north_south (w := w) h1 h2
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter i = b <;>
    cases b <;> decide

theorem rows_SI {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    c.pot (w.S i) ax * c.el (w.S i) (fb (w.letter i)) = c.pot (w.I i) ax ∧
      c.pot (w.S i) (e0a (w.letter i)) * c.el (w.S i) (fb (w.letter i)) =
        c.pot (w.I i) (e0b (w.letter i)) ∧
      c.pot (w.S i) (e1a (w.letter i)) * c.el (w.S i) (fb (w.letter i)) =
        c.pot (w.I i) (e1b (w.letter i)) := by
  have t := Table.south_inner (w := w) h1 h2
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter i = b <;>
    cases b <;> decide

theorem rows_outer {i j : Fin (n + 1)} (hij : w.Next i j) (h1 : one ≤ i) (h2 : j ≤ p) :
    c.pot (w.S i) (e0a (w.letter i)) * c.el (w.S i) 1 = c.pot (w.N j) (e1a (w.letter j)) ∧
      c.pot (w.S i) (e0b (w.letter i)) * c.el (w.S i) 1 = c.pot (w.N j) (e1b (w.letter j)) ∧
      c.pot (w.S i) eab * c.el (w.S i) 1 = c.pot (w.N j) eab := by
  have t := Table.outer (w := w) hij h1 h2
  rw [hij.2.1]
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter i = b <;>
    cases b <;> decide

theorem rows_first_I {j : Fin (n + 1)} (hj : one.val + 1 = j.val)
    (hl : w.letter j = w.letter one) :
    c.pot (w.S one) ax * c.el (w.S one) (fb (w.letter one)) = c.pot (w.I j) (e0a (w.letter j)) ∧
      c.pot (w.S one) (e0a (w.letter one)) * c.el (w.S one) (fb (w.letter one)) =
        c.pot (w.I j) eab ∧
      c.pot (w.S one) (e1a (w.letter one)) * c.el (w.S one) (fb (w.letter one)) =
        c.pot (w.I j) (e0b (w.letter j)) := by
  have t := Table.first_inner_I (w := w) (p := p) hj hl
  rw [hl]
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter one = b <;>
    cases b <;> decide

theorem rows_first_N {j : Fin (n + 1)} (hj : one.val + 1 = j.val)
    (hl : w.letter j ≠ w.letter one) :
    c.pot (w.S one) ax * c.el (w.S one) (fb (w.letter one)) = c.pot (w.N j) (e0b (w.letter j)) ∧
      c.pot (w.S one) (e0a (w.letter one)) * c.el (w.S one) (fb (w.letter one)) =
        c.pot (w.N j) eab ∧
      c.pot (w.S one) (e1a (w.letter one)) * c.el (w.S one) (fb (w.letter one)) =
        c.pot (w.N j) (e0a (w.letter j)) := by
  have t := Table.first_inner_N (w := w) (p := p) hj hl
  rw [Bool.eq_not.2 hl]
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter one = b <;>
    cases b <;> decide

theorem rows_first_outer {t : Fin (n + 1)} (h1 : one < t) (ht : w.letter t ≠ w.letter one)
    (hmin : ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) :
    c.pot (w.S one) ax * c.el (w.S one) (fa (w.letter one)) = c.pot (w.N t) (e1b (w.letter t)) ∧
      c.pot (w.S one) (e0b (w.letter one)) * c.el (w.S one) (fa (w.letter one)) =
        c.pot (w.N t) eab ∧
      c.pot (w.S one) (e1b (w.letter one)) * c.el (w.S one) (fa (w.letter one)) =
        c.pot (w.N t) (e1a (w.letter t)) := by
  have t := Table.first_outer (w := w) (p := p) h1 ht hmin
  rw [Bool.eq_not.2 ht]
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter one = b <;>
    cases b <;> decide

theorem rows_last_outer :
    c.pot (w.N p) ax * c.el (w.N p) (fb (w.letter p)) =
        c.pot (w.S (w.turn p)) (e0a (w.letter (w.turn p))) ∧
      c.pot (w.N p) (e0a (w.letter p)) * c.el (w.N p) (fb (w.letter p)) =
        c.pot (w.S (w.turn p)) (e0b (w.letter (w.turn p))) ∧
      c.pot (w.N p) (e1a (w.letter p)) * c.el (w.N p) (fb (w.letter p)) =
        c.pot (w.S (w.turn p)) eab := by
  have t := Table.last_outer (w := w) (one := one) (p := p)
  have hl : w.letter (w.turn p) = !w.letter p := by
    obtain ⟨h1, -⟩ | ⟨-, -, h3, -⟩ := w.before_cases (!w.letter p) p
    · exact absurd h1 h.turn_pos.ne'
    · exact h3
  rw [hl]
  refine ⟨tab h t _ _ ?_, tab h t _ _ ?_, tab h t _ _ ?_⟩ <;> generalize w.letter p = b <;>
    cases b <;> decide

variable (hc : c.Normal one p)
include hc

/-- The equation of an edge of a row with trivial element. -/
theorem tab_one {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (t : w.Table one p x f y g σ) (hf : f = 0 ∨ ∃ i, x = w.N i ∧ f = fa (w.letter i))
    (e e' : Sym2 (Fin 4)) (hk : f ∉ e ∧ ¬ e.IsDiag ∧ e' = e.map σ) : c.pot x e = c.pot y e' := by
  rw [← tab h t e e' hk, hc _ _ _ _ _ t hf, mul_one]

theorem rows_NI {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    c.pot (w.N i) ax = c.pot (w.I i) ax ∧
      c.pot (w.N i) (e0b (w.letter i)) = c.pot (w.I i) (e0a (w.letter i)) ∧
      c.pot (w.N i) (e1b (w.letter i)) = c.pot (w.I i) (e1a (w.letter i)) := by
  have t := tab_one h hc (Table.north_inner (w := w) h1 h2) (Or.inr ⟨i, rfl, rfl⟩)
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter i = b <;> cases b <;> decide

theorem rows_SN {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p)
    (hl : w.letter j = w.letter i) :
    c.pot (w.S i) (e1a (w.letter i)) = c.pot (w.N j) (e0a (w.letter j)) ∧
      c.pot (w.S i) (e1b (w.letter i)) = c.pot (w.N j) (e0b (w.letter j)) ∧
      c.pot (w.S i) eab = c.pot (w.N j) eab := by
  have t := tab_one h hc (Table.middle_SN (w := w) hij h1 h2 hl) (Or.inl rfl)
  rw [hl]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter i = b <;> cases b <;> decide

theorem rows_SI' {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j < p)
    (hl : w.letter j ≠ w.letter i) :
    c.pot (w.S i) (e1a (w.letter i)) = c.pot (w.I j) (e0b (w.letter j)) ∧
      c.pot (w.S i) (e1b (w.letter i)) = c.pot (w.I j) (e0a (w.letter j)) ∧
      c.pot (w.S i) eab = c.pot (w.I j) eab := by
  have t := tab_one h hc (Table.middle_SI (w := w) hij h1 h2 hl) (Or.inl rfl)
  rw [Bool.eq_not.2 hl]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter i = b <;> cases b <;> decide

theorem rows_II {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j < p)
    (hl : w.letter j = w.letter i) :
    c.pot (w.I i) (e1a (w.letter i)) = c.pot (w.I j) (e0a (w.letter j)) ∧
      c.pot (w.I i) (e1b (w.letter i)) = c.pot (w.I j) (e0b (w.letter j)) ∧
      c.pot (w.I i) eab = c.pot (w.I j) eab := by
  have t := tab_one h hc (Table.middle_II (w := w) hij h1 h2 hl) (Or.inl rfl)
  rw [hl]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter i = b <;> cases b <;> decide

theorem rows_IN {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j ≤ p)
    (hl : w.letter j ≠ w.letter i) :
    c.pot (w.I i) (e1a (w.letter i)) = c.pot (w.N j) (e0b (w.letter j)) ∧
      c.pot (w.I i) (e1b (w.letter i)) = c.pot (w.N j) (e0a (w.letter j)) ∧
      c.pot (w.I i) eab = c.pot (w.N j) eab := by
  have t := tab_one h hc (Table.middle_IN (w := w) hij h1 h2 hl) (Or.inl rfl)
  rw [Bool.eq_not.2 hl]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter i = b <;> cases b <;> decide

theorem rows_last_I {i : Fin (n + 1)} (hi : i.val + 1 = p.val) (hl : w.letter p = w.letter i) :
    c.pot (w.N p) ax = c.pot (w.I i) (e1b (w.letter i)) ∧
      c.pot (w.N p) (e0b (w.letter p)) = c.pot (w.I i) (e1a (w.letter i)) ∧
      c.pot (w.N p) (e1b (w.letter p)) = c.pot (w.I i) eab := by
  have t := tab_one h hc (Table.last_inner_I (w := w) (one := one) hi hl) (Or.inr ⟨p, rfl, rfl⟩)
  rw [← hl]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter p = b <;> cases b <;> decide

theorem rows_last_S {i : Fin (n + 1)} (hi : i.val + 1 = p.val) (hl : w.letter p ≠ w.letter i) :
    c.pot (w.N p) ax = c.pot (w.S i) (e1a (w.letter i)) ∧
      c.pot (w.N p) (e0b (w.letter p)) = c.pot (w.S i) (e1b (w.letter i)) ∧
      c.pot (w.N p) (e1b (w.letter p)) = c.pot (w.S i) eab := by
  have t := tab_one h hc (Table.last_inner_S (w := w) (one := one) hi hl) (Or.inr ⟨p, rfl, rfl⟩)
  rw [Bool.eq_not.2 (Ne.symm hl)]
  refine ⟨t _ _ ?_, t _ _ ?_, t _ _ ?_⟩ <;> generalize w.letter p = b <;> cases b <;> decide

end

end FlatCocycle

end Word

end QOU.Core.OctahedralGluing
