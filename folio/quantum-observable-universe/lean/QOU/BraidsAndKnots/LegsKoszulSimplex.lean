import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel

/-!
# Stokes around the new edge of the 2-3 move (the legs part is in `MathlibExt/ExteriorLegs.lean`)

**A. Legs** (moved to `MathlibExt.ExteriorLegs`, same names). In any ring, let `m i` ("add letter `i`") and `c i` ("remove letter `i`") satisfy
  `m i m j = −m j m i`, `m i m i = 0`, `c i c j = −c j c i`, `c i c i = 0`,
  `c i m j + m j c i = δ i j`.
Then for every finite set `s` of letters:
* `legs_sum_sq`: `(Σ (m i + c i))² = |s|`, the Dirac operator of all `2|s|` legs squares to `n`;
* `add_sq_zero`, `remove_sq_zero`: `d = Σ m i` and `∂ = Σ c i` square to `0`;
* `add_remove_anticomm`: `d ∂ + ∂ d = |s|`;
* `charge_comm`: a charge `Q = Σ w i • (m i c i)` (a two-leg operator, weights `w i` in any
  commutative ring) satisfies `Q m j − m j Q = w j • m j`, so charges are grading weights;
* `CAR.twist`: multiplying `m i` by a unit `u i` and `c i` by `u i⁻¹` keeps all relations, so a
  holonomy that is a potential on the letters changes nothing.
No `q` enters: everything holds at `q = 1`.

**Model** (also in `MathlibExt.ExteriorLegs`). `exteriorCAR`: on the exterior algebra of any module over a commutative ring, left
multiplication by `ι (e i)` and contraction by `d i`, with `d i (e j) = δ i j`, satisfy the relations.
Over a free module with basis the corners of a simplex, the basis `e_S` of the exterior algebra is the
set of faces including the empty one. `d` is then the augmented simplicial coboundary, and `∂` the
boundary, with the sign convention of the wedge product. This identification is stated here, not
formalised as an isomorphism of chain complexes.

**C. Stokes, abelian.** For phases in an additive commutative group, `F a b c = u a b + u b c + u c a`,
with `u b a = −u a b`:
* `bianchi`: every tetrahedron has `F bcd − F acd + F abd − F abc = 0`;
* `turns_around_new_edge`: after the 2-3 move on corners `0,1,2` (triangle) and `3,4` (tips), the turns
  of the three faces around edge `34` differ by turns of boundary faces only;
* `turns_equal_of_boundary_flat`: if the boundary faces 013, 014, 023, 024 have turn `0`, the three faces around the
  new edge have one and the same turn.
The non-abelian case and the transport of a face to a cell base are not covered here: the book fixes a
base for faces but not for solid cells. No `sorry`.
-/

namespace QOU.BraidsAndKnots.LegsKoszulSimplex

section Stokes

variable {G : Type*} [AddCommGroup G]

/-- Face turn from edge transports, written additively (abelian phases). -/
def turn (u : ℕ → ℕ → G) (a b c : ℕ) : G := u a b + u b c + u c a

variable (u : ℕ → ℕ → G) (hu : ∀ a b, u b a = -u a b)
include hu

/-- Bianchi identity of a tetrahedron, abelian: the oriented boundary turns sum to zero. -/
theorem bianchi (a b c d : ℕ) :
    turn u b c d - turn u a c d + turn u a b d - turn u a b c = 0 := by
  simp only [turn, hu c a, hu d b, hu c b, hu d c, hu b a]
  abel

/-- After the 2-3 move, turns around the new edge `34` differ by boundary turns. -/
theorem turns_around_new_edge :
    turn u 1 3 4 - turn u 0 3 4 = turn u 0 1 3 - turn u 0 1 4 ∧
    turn u 2 3 4 - turn u 0 3 4 = turn u 0 2 3 - turn u 0 2 4 := by
  have h1 := bianchi u hu 0 1 3 4
  have h2 := bianchi u hu 0 2 3 4
  constructor
  · rw [← sub_eq_zero]; rw [← h1]; abel
  · rw [← sub_eq_zero]; rw [← h2]; abel

/-- If the boundary faces have turn `0`, the three faces around the new edge share one turn. -/
theorem turns_equal_of_boundary_flat (h013 : turn u 0 1 3 = 0) (h014 : turn u 0 1 4 = 0)
    (h023 : turn u 0 2 3 = 0) (h024 : turn u 0 2 4 = 0) :
    turn u 1 3 4 = turn u 0 3 4 ∧ turn u 2 3 4 = turn u 0 3 4 := by
  obtain ⟨h1, h2⟩ := turns_around_new_edge u hu
  rw [h013, h014, sub_zero, sub_eq_zero] at h1
  rw [h023, h024, sub_zero, sub_eq_zero] at h2
  exact ⟨h1, h2⟩

end Stokes

end QOU.BraidsAndKnots.LegsKoszulSimplex
