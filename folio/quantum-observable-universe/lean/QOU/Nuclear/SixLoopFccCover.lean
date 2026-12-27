/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/

/-!
# Six loops whose lift is the FCC contact graph, with an exchange of two sheets

One marked point, six loops, one face. The twelve loop ends (`Fin 12`) are numbered in the order in
which the boundary of the face runs along them, so the face permutation is `d ↦ d + 1`.
`rev` reverses a loop and `dir` gives its FCC contact vector. The vertex permutation is
`d ↦ rev d + 1`.

**Which surface.** This file is not about Bring's surface. If the face is a disc, one vertex, six
edges and one face give a closed surface of genus 3. On a surface of genus 4, such as Bring's, the
same loops fit when the face carries the remaining handle, so that it is a torus with one hole
instead of a disc. That step is not formalised here, and nothing here uses more of Bring's surface
than its genus.

The covering has a sheet for each site. In the double cover every loop also exchanges the two
sheets `true` and `false` (the roots `q` and `q⁻¹`).

These are the combinatorial statements only. That a rotation system is a drawing on a surface, and
that a map from the loops to a group defines a covering, is standard and not formalised here.
-/
namespace QOU.Nuclear.SixLoopFccCover

abbrev Site := Int × Int × Int
abbrev Dart := Fin 12

def rev : Dart → Dart := fun d => #[9, 11, 6, 10, 7, 8, 2, 4, 5, 0, 3, 1][d]!
def dir : Dart → Site := fun d =>
  #[(-1, 1, 0), (0, 1, 1), (-1, 0, -1), (0, 1, -1), (-1, -1, 0), (1, 0, -1),
    (1, 0, 1), (1, 1, 0), (-1, 0, 1), (1, -1, 0), (0, -1, 1), (0, -1, -1)][d]!
def add (x y : Site) : Site := (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2)
/-- Vertex permutation: the next loop end round the marked point. -/
def rot (d : Dart) : Dart := rev d + 1
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n + 1, x => iter f n (f x)

/-- Reversal pairs the twelve ends into six loops and negates the contact vector. -/
theorem rev_spec : ∀ d, rev (rev d) = d ∧ rev d ≠ d ∧ add (dir d) (dir (rev d)) = (0, 0, 0) := by
  decide
/-- There is one vertex: turning round the marked point meets every loop end. -/
theorem one_vertex : ∀ d e : Dart, ∃ k : Fin 12, iter rot k.val d = e := by decide
/-- There is one face. -/
theorem one_face : ∀ d e : Dart, ∃ k : Fin 12, iter (· + 1) k.val d = e := by decide
/-- Euler's formula for one vertex, six edges and one disc face: genus 3. -/
theorem euler_genus_three : (1 : Int) - 6 + 1 = 2 - 2 * 3 := by decide

/-- One step along the boundary of a lifted face: move to the next site, exchange sheets. -/
def step (p : Site × Bool × Dart) : Site × Bool × Dart :=
  (add p.1 (dir p.2.2), !p.2.1, p.2.2 + 1)

private theorem add_assoc' (x y z : Site) : add (add x y) z = add x (add y z) := by
  simp only [add, Int.add_assoc]

/-- Steps commute with translation of the sites. -/
private theorem iter_step_translate (n : Nat) : ∀ (x y : Site) (s : Bool) (d : Dart),
    iter step n (add x y, s, d) = (add x (iter step n (y, s, d)).1, (iter step n (y, s, d)).2) := by
  induction n with
  | zero => intros; rfl
  | succ n ih =>
    intro x y s d
    show iter step n (add (add x y) (dir d), !s, d + 1) = _
    rw [add_assoc', ih]; rfl

/-- Every lifted face closes after twelve steps, at the same site and on the same sheet. So the
direction map and the exchange of sheets are both well defined on the closed surface. -/
theorem lifted_face_closes (x : Site) (s : Bool) (d : Dart) :
    iter step 12 (x, s, d) = (x, s, d) := by
  have h0 : ∀ (s : Bool) (d : Dart), iter step 12 ((0, 0, 0), s, d) = ((0, 0, 0), s, d) := by decide
  have hx : add x (0, 0, 0) = x := by simp only [add, Int.add_zero]
  have h := iter_step_translate 12 x (0, 0, 0) s d
  rw [hx, h0 s d] at h
  rw [h]; exact congrArg (·, s, d) hx

/-- FCC sites: integer points with even coordinate sum. -/
def IsSite (x : Site) : Prop := (x.1 + x.2.1 + x.2.2) % 2 = 0
def distSq (x y : Site) : Int :=
  (y.1 - x.1) * (y.1 - x.1) + (y.2.1 - x.2.1) * (y.2.1 - x.2.1) + (y.2.2 - x.2.2) * (y.2.2 - x.2.2)

theorem add_dir_isSite (x : Site) (hx : IsSite x) (d : Dart) : IsSite (add x (dir d)) := by
  have h : ∀ d : Dart, ((dir d).1 + (dir d).2.1 + (dir d).2.2) % 2 = 0 := by decide
  have := h d
  simp only [IsSite, add] at *
  omega

private theorem small {a : Int} (h : a * a ≤ 2) : a = -1 ∨ a = 0 ∨ a = 1 := by
  by_cases h1 : 2 ≤ a
  · have := Int.mul_le_mul h1 h1 (by decide) (by omega); omega
  · by_cases h2 : a ≤ -2
    · have h3 : 2 ≤ -a := by omega
      have := Int.mul_le_mul h3 h3 (by decide) (by omega)
      rw [Int.neg_mul_neg] at this; omega
    · omega

private theorem sq_nonneg (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

private theorem root_of_normSq {a b c : Int} (h : a * a + b * b + c * c = 2) :
    ∃ d : Dart, dir d = (a, b, c) := by
  have ha := sq_nonneg a; have hb := sq_nonneg b; have hc := sq_nonneg c
  rcases small (a := a) (by omega) with rfl | rfl | rfl <;>
  rcases small (a := b) (by omega) with rfl | rfl | rfl <;>
  rcases small (a := c) (by omega) with rfl | rfl | rfl <;>
  first
  | exact absurd h (by decide)
  | decide

/-- **The lifted loops are exactly the FCC contacts**: two points are nearest neighbours (squared
distance 2) precisely when one of the twelve loop ends leads from one to the other. -/
theorem contact_iff (x y : Site) : distSq x y = 2 ↔ ∃ d : Dart, y = add x (dir d) := by
  obtain ⟨a, b, c⟩ := x
  obtain ⟨a', b', c'⟩ := y
  constructor
  · intro h
    obtain ⟨d, hd⟩ := root_of_normSq h
    refine ⟨d, ?_⟩
    simp only [add, hd, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩ <;> omega
  · rintro ⟨d, hd⟩
    have h : ∀ d : Dart, (dir d).1 * (dir d).1 + (dir d).2.1 * (dir d).2.1 +
        (dir d).2.2 * (dir d).2.2 = 2 := by decide
    have hd' := h d
    simp only [add, Prod.mk.injEq] at hd
    obtain ⟨rfl, rfl, rfl⟩ := hd
    have e : ∀ u v : Int, u + v - u = v := by intro u v; omega
    simp only [distSq, e]
    exact hd'

/-- Different loop ends lead to different neighbours, so no contact is drawn twice. -/
theorem dir_injective : ∀ d e : Dart, dir d = dir e → d = e := by decide

/-- A place is a site with a sheet; contacts join neighbouring sites on opposite sheets. -/
def Contact (p r : Site × Bool) : Prop := distSq p.1 r.1 = 2 ∧ r.2 = !p.2

/-- Two places on the same sheet are never in contact. -/
theorem no_contact_same_sheet (x y : Site) (s : Bool) : ¬ Contact (x, s) (y, s) := by
  rintro ⟨-, h⟩; cases s <;> simp at h

/-- No three places are in mutual contact. -/
theorem no_triangle (p r t : Site × Bool) : ¬ (Contact p r ∧ Contact r t ∧ Contact t p) := by
  rintro ⟨⟨-, h1⟩, ⟨-, h2⟩, ⟨-, h3⟩⟩
  rw [h1] at h2; rw [h2] at h3
  revert h3; cases p.2 <;> decide

/-- Going round a triangle of FCC sites exchanges the two sheets, so the double cover is connected
over each site and is not two copies. -/
theorem triangle_exchanges_sheets (x : Site) (s : Bool) :
    ∃ p r : Site × Bool, Contact (x, s) p ∧ Contact p r ∧ Contact r (x, !s) := by
  obtain ⟨a, b, c⟩ := x
  refine ⟨(add (a, b, c) (1, 1, 0), !s), (add (a, b, c) (1, 0, 1), s), ⟨?_, rfl⟩, ⟨?_, ?_⟩, ⟨?_, rfl⟩⟩
  · exact (contact_iff _ _).2 ⟨7, rfl⟩
  · refine (contact_iff _ _).2 ⟨10, ?_⟩
    show _ = add (add (a, b, c) (1, 1, 0)) (0, -1, 1)
    simp only [add, Prod.mk.injEq]; refine ⟨?_, ?_, ?_⟩ <;> omega
  · cases s <;> rfl
  · refine (contact_iff _ _).2 ⟨2, ?_⟩
    show _ = add (add (a, b, c) (1, 0, 1)) (-1, 0, -1)
    simp only [add, Prod.mk.injEq]; refine ⟨?_, ?_, ?_⟩ <;> omega

end QOU.Nuclear.SixLoopFccCover
