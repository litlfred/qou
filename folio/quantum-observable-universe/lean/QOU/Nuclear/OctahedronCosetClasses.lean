import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Basic
import QOU.Nuclear.FccOctahedralCavities

/-!
# The six corners of an FCC octahedron fall in three sublattice classes, two each

Owner card 2026-12-05 option A, route 2 bridge; beans `qou-h1e0`, `qou-brng`.

The production fill puts nucleons on the four simple-cubic sublattices of the FCC lattice
(`p mod 2`), the Wigner colour classes. For the octahedron centred at `c`, the corners `c ± eᵢ`
satisfy:

* `cls_opposite`: opposite corners lie in the same class (they differ by `2 eᵢ`);
* `cls_ne_of_ne_axis`: corners on different axes lie in different classes.

So an octahedron has exactly three classes, two corners each, and each of its 12 edges joins two
different classes. Any rule that labels an edge by the classes of its ends therefore gives the
octahedron at most three labels, and every one of its 8 faces carries one edge of each pair of
classes. This fixes the shape of the bridge; it does not say which edge label a class pair carries.
-/

namespace QOU.Nuclear.OctahedronCosetClasses

open QOU.Nuclear.FccOctahedralCavities

/-- Sublattice class of a lattice point: coordinates mod 2. -/
def cls (p : Pt) : ℤ × ℤ × ℤ := (p.1 % 2, p.2.1 % 2, p.2.2 % 2)

theorem cls_opposite (c : Pt) :
    cls (c.1 + 1, c.2.1, c.2.2) = cls (c.1 - 1, c.2.1, c.2.2) ∧
    cls (c.1, c.2.1 + 1, c.2.2) = cls (c.1, c.2.1 - 1, c.2.2) ∧
    cls (c.1, c.2.1, c.2.2 + 1) = cls (c.1, c.2.1, c.2.2 - 1) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [cls, Prod.ext_iff] <;> omega

theorem cls_ne_of_ne_axis (c : Pt) :
    cls (c.1 + 1, c.2.1, c.2.2) ≠ cls (c.1, c.2.1 + 1, c.2.2) ∧
    cls (c.1 + 1, c.2.1, c.2.2) ≠ cls (c.1, c.2.1, c.2.2 + 1) ∧
    cls (c.1, c.2.1 + 1, c.2.2) ≠ cls (c.1, c.2.1, c.2.2 + 1) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro h <;> simp [cls, Prod.ext_iff] at h <;>
    obtain ⟨h1, h2⟩ := h <;> omega


/-- Reading the four classes as the four spin-isospin states `(s, t) ∈ Bool × Bool` (a Wigner
quartet), a pair of distinct states differs in spin only, isospin only, or both. Any three
distinct states, the classes met by one octahedron, contain exactly one pair of each kind. -/
def kind (a b : Bool × Bool) : ℕ := (if a.1 ≠ b.1 then 1 else 0) + (if a.2 ≠ b.2 then 2 else 0)

theorem three_classes_have_one_pair_of_each_kind :
    ∀ a b c : Bool × Bool, a ≠ b → a ≠ c → b ≠ c →
      ({kind a b, kind a c, kind b c} : Finset ℕ) = {1, 2, 3} := by decide

end QOU.Nuclear.OctahedronCosetClasses
