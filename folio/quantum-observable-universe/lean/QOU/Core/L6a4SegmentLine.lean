import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs

/-!
# QOU.Core.L6a4SegmentLine — the L6a4 volume along a segment, generic in the volume function

The L6a4 (Borromean rings) angle structure has 24 angles in eight tetrahedra; tetrahedron
`t` owns angles `3t, 3t+1, 3t+2`. Given any function `L : R → R` (the Lobachevsky function
in the application) and a scale `c : R` (`π`, since angles are in π-units), the volume
functional is `vol x = Σ_t Σ_{k<3} L (c · x(3t+k))`, and the volume along the segment from
`p` to `x` is `line p x s = Σ_t Σ_{k<3} L (c·p(3t+k) + s · c·(x(3t+k) − p(3t+k)))`.

Over any commutative ring `R`, `line p x 0 = vol p` and `line p x 1 = vol x`: both are
`ring` identities inside the argument of `L`, independent of what `L` is.

Extracted from `QOU.Transcendental.BraidKnotOctonion.L6a4VolumeMaximum`, where `L` is
`BlochWignerLobachevsky.Lob` and `c = π`. The one bridge is definitional: that module's
`line`/`vol` are `segLine Lob π`/`segVol Lob π` by unfolding (`L6a4VolumeMaximum.line_one`
is `segLine_one Lob π`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.L6a4SegmentLine

variable {R : Type*} [CommRing R]

/-- One tetrahedron moving linearly: `L(α + s u) + L(β + s v) + L(γ + s w)`. -/
def tetLine (L : R → R) (α β γ u v w s : R) : R :=
  L (α + s * u) + L (β + s * v) + L (γ + s * w)

/-- Tetrahedron `t`'s volume term at the point `x`. -/
def tetTerm (L : R → R) (c : R) (x : ℕ → R) (t : Fin 8) : R :=
  L (c * x (3 * t.val)) + L (c * x (3 * t.val + 1)) + L (c * x (3 * t.val + 2))

/-- The volume functional: the sum of the eight tetrahedron terms. -/
def segVol (L : R → R) (c : R) (x : ℕ → R) : R := ∑ t, tetTerm L c x t

/-- Tetrahedron `t`'s piece of the segment from `p` to `x`. -/
def lineTerm (L : R → R) (c : R) (p x : ℕ → R) (t : Fin 8) (s : R) : R :=
  tetLine L (c * p (3 * t.val)) (c * p (3 * t.val + 1)) (c * p (3 * t.val + 2))
    (c * (x (3 * t.val) - p (3 * t.val))) (c * (x (3 * t.val + 1) - p (3 * t.val + 1)))
    (c * (x (3 * t.val + 2) - p (3 * t.val + 2))) s

/-- The volume along the segment from `p` to `x`. -/
def segLine (L : R → R) (c : R) (p x : ℕ → R) (s : R) : R := ∑ t, lineTerm L c p x t s

/-- At `s = 0` the segment is at `p`. -/
theorem segLine_zero (L : R → R) (c : R) (p x : ℕ → R) : segLine L c p x 0 = segVol L c p := by
  simp only [segLine, lineTerm, tetLine, segVol, tetTerm, zero_mul, add_zero]

/-- At `s = 1` the segment is at `x`: `c·a + 1·(c·(b − a)) = c·b` inside each `L`. -/
theorem segLine_one (L : R → R) (c : R) (p x : ℕ → R) : segLine L c p x 1 = segVol L c x := by
  have e : ∀ a b : R, c * a + 1 * (c * (b - a)) = c * b := fun a b => by ring
  simp only [segLine, lineTerm, tetLine, segVol, tetTerm, e]

section Order

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- **Positivity along a segment.** If `a > 0` and `a + u > 0`, then `a + s u > 0` for every
`s ∈ [0, 1]`: the point is the convex combination `(1 − s) a + s (a + u)`. Over any strictly
ordered commutative ring. -/
theorem pos_on_segment {a u s : S} (ha : 0 < a) (hb : 0 < a + u) (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    0 < a + s * u := by
  rcases eq_or_lt_of_le h0 with h | h
  · subst h; simpa using ha
  · have e : a + s * u = (1 - s) * a + s * (a + u) := by ring
    rw [e]
    exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.2 h1) ha.le) (mul_pos h hb)

end Order

end QOU.Core.L6a4SegmentLine
