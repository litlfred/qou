import Mathlib.Data.Int.Basic
import Mathlib.Data.List.Basic

/-!
# Moves of a polygonal link with integer vertices, checked by integer arithmetic

A polygonal link in space is given by the list of its edges, with integer vertices. A move replaces the edge from `a` to `b` by the two edges
from `a` to `c` and from `c` to `b`, or the other way round. It is allowed if the triangle `a, b, c` meets the other edges only in `a` and
`b`. This is shown by linear functions: for every other edge there is one that separates it from the triangle, and for the two edges
next to `a` and `b` there is one that is largest on the triangle at `a` or at `b`, and larger at the other end of the edge. The functions tried
are cross products of the directions that occur.

`run` applies a list of moves and gives `none` if one of them is not allowed. All of this is computed with integers.
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

/-- A point of space with integer coordinates. -/
abbrev Pt := ℤ × ℤ × ℤ

/-- An edge, from its first to its last point. -/
abbrev Edge := Pt × Pt

/-- The difference of two points. -/
def diff (a b : Pt) : Pt := (a.1 - b.1, a.2.1 - b.2.1, a.2.2 - b.2.2)

/-- The scalar product. -/
def dot (a b : Pt) : ℤ := a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2

/-- The cross product. -/
def cross (a b : Pt) : Pt := (a.2.1 * b.2.2 - a.2.2 * b.2.1, a.2.2 * b.1 - a.1 * b.2.2, a.1 * b.2.1 - a.2.1 * b.1)

/-- A normal vector of the triangle. -/
def normal (a b c : Pt) : Pt := cross (diff b a) (diff c a)

/-- Does the function `n` separate the triangle from the edge? -/
def Separates (n a b c p q : Pt) : Prop :=
  (dot n a < dot n p ∧ dot n b < dot n p ∧ dot n c < dot n p) ∧ dot n a < dot n q ∧ dot n b < dot n q ∧ dot n c < dot n q

instance (n a b c p q : Pt) : Decidable (Separates n a b c p q) := inferInstanceAs (Decidable (_ ∧ _))

/-- Is the function `n` largest on the triangle at `a`, and larger at `p`? -/
def Leaves (n a b c p : Pt) : Prop := dot n a < dot n p ∧ dot n b ≤ dot n a ∧ dot n c ≤ dot n a

instance (n a b c p : Pt) : Decidable (Leaves n a b c p) := inferInstanceAs (Decidable (_ ∧ _))

/-- The functions tried to separate a triangle from an edge. -/
def candidates (a b c p q : Pt) : List Pt :=
  let l := [normal a b c, cross (diff b a) (diff q p), cross (diff c b) (diff q p), cross (diff a c) (diff q p),
    cross (normal a b c) (diff b a), cross (normal a b c) (diff c b), cross (normal a b c) (diff a c),
    cross (normal a b c) (diff q p), diff q p]
  l ++ l.map (diff (0, 0, 0))

/-- The functions tried at the vertex `a`. -/
def leaving (a b c : Pt) : List Pt :=
  let l := [normal a b c, cross (normal a b c) (diff b a), cross (normal a b c) (diff c a)]
  l ++ l.map (diff (0, 0, 0))

/-- **Is the triangle free?** `a'` and `b'` are the neighbours of `a` and `b`, and `R` is the list of the other edges. -/
def Free (a' a b b' c : Pt) (R : List Edge) : Prop :=
  normal a b c ≠ (0, 0, 0) ∧ (∃ n ∈ leaving a b c, Leaves n a b c a') ∧ (∃ n ∈ leaving b a c, Leaves n b a c b') ∧
    ∀ s ∈ R, ∃ n ∈ candidates a b c s.1 s.2, Separates n a b c s.1 s.2

instance (a' a b b' c : Pt) (R : List Edge) : Decidable (Free a' a b b' c R) := inferInstanceAs (Decidable (_ ∧ _))

/-- Does `c` divide the edge from `a` to `b` in the ratio `t` to `s`? -/
def Divides (s t : ℕ) (a b c : Pt) : Prop :=
  0 < s + t ∧ (s + t) * c.1 = s * a.1 + t * b.1 ∧ (s + t) * c.2.1 = s * a.2.1 + t * b.2.1 ∧
    (s + t) * c.2.2 = s * a.2.2 + t * b.2.2

instance (s t : ℕ) (a b c : Pt) : Decidable (Divides s t a b c) := inferInstanceAs (Decidable (_ ∧ _))

/-- The sum of the absolute values of the coordinates. -/
def size (a : Pt) : ℕ := a.1.natAbs + a.2.1.natAbs + a.2.2.natAbs

/-- **A move.** -/
inductive Move
  /-- Replace the edge from `a` to `b` by the edges through `c`. -/
  | insert (a' a b b' c : Pt)
  /-- Replace the edges through `c` by the edge from `a` to `b`. -/
  | delete (a' a b b' c : Pt)
  /-- Forget a vertex `c` on the straight edge from `a` to `b`. -/
  | merge (a b c : Pt)

/-- The other edges. -/
def others (S l : List Edge) : List Edge := S.filter fun s => s ∉ l

/-- **One move.** -/
def step (S : List Edge) : Move → Option (List Edge)
  | .insert a' a b b' c =>
    let l := [(a', a), (a, b), (b, b')]
    if (∀ s ∈ l, s ∈ S) ∧ Free a' a b b' c (others S l) then
      some ((a', a) :: (a, c) :: (c, b) :: (b, b') :: others S l) else none
  | .delete a' a b b' c =>
    let l := [(a', a), (a, c), (c, b), (b, b')]
    if (∀ s ∈ l, s ∈ S) ∧ Free a' a b b' c (others S l) then
      some ((a', a) :: (a, b) :: (b, b') :: others S l) else none
  | .merge a b c =>
    let l := [(a, c), (c, b)]
    if (∀ s ∈ l, s ∈ S) ∧ Divides (size (diff b c)) (size (diff c a)) a b c then some ((a, b) :: others S l) else none

/-- **A list of moves.** -/
def run (S : List Edge) : List Move → Option (List Edge)
  | [] => some S
  | m :: ms => (step S m).bind fun S' => run S' ms

end QOU.Core.PolygonMoves
