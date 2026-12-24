import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.MathlibExt.StrictConcaveOnSegments
import ToricConicOpt.ConcaveOnSum

/-!
# QOU.Knot.RivinConcavitySimplex — Rivin concavity on the angle simplex, not just on a line

Bean `qou-mlgp` **Gap 3**, completed.

`QOU.Knot.RivinConcavity.strictConcaveOn_tetVolLine` proves that
`Λ(α) + Λ(β) + Λ(γ)` is strictly concave **along a line** in the angle simplex, and its
docstring then says

> Since strict concavity on a convex set is exactly strict concavity along every
> segment, this is Rivin's theorem for a single tetrahedron.

That sentence is true and was **not proved**. It is the difference between a
one-variable statement and Rivin's theorem, and the corpus had no way to cross it:
Mathlib's concavity-from-second-derivative results are all one-dimensional
(see `QOU.MathlibExt.StrictConcaveOnSegments` for the measured gap).

With `strictConcaveOn_of_segments` in hand the crossing is direct, and this file makes
it. `strictConcaveOn_tetVol` below is Rivin's theorem for one ideal tetrahedron, as a
statement about a set in `ℝ³` rather than about a parametrised line.

## What makes the promotion work

The tangency condition is free. `RivinConcavity` needs `u + v + w = 0` — otherwise
`cot_quadratic_pos` does not apply and the angles do not stay summing to `π` along the
line. Here `(u, v, w)` is not chosen: it is `y − x` for two points of the simplex, and
both sum to `π`, so it sums to `0` automatically.

The non-degeneracy is nearly free too: `¬(u = 0 ∧ v = 0)` would fail only if the first
two coordinates agreed, and then `w = −u − v = 0` forces `y = x`, which the strict
hypothesis already excludes.

So the geometry that the line version had to be *given* is exactly what "two distinct
points of the simplex" already supplies.

Archimedean (ℝ).

-- Ref: [rivin1994] Euclidean structures on simplicial surfaces and hyperbolic volume

Archimedean step: T3 `convex_tetAngleSimplex`. The remaining 2 statement(s) of this file are one per module in the `RivinConcavitySimplex/` chain; import `QOU.Transcendental.BraidKnotOctonion.RivinConcavitySimplex.StrictConcaveOnTotalVol` for all of them.

-/

namespace QOU.Knot.Rivin

open Real Set QOU.MathlibExt
open _root_.MathlibExt

/-- The angle simplex of one ideal tetrahedron: three positive dihedral angles
summing to `π`. Points are `(α, β, γ)`. -/
def tetAngleSimplex : Set (ℝ × ℝ × ℝ) :=
  {p | 0 < p.1 ∧ 0 < p.2.1 ∧ 0 < p.2.2 ∧ p.1 + p.2.1 + p.2.2 = π}

/-- The volume functional on the angle simplex, `Λ(α) + Λ(β) + Λ(γ)`. This is the
`tetVolLine` of `RivinConcavity` with the line parametrisation stripped off. -/
noncomputable def tetVol (p : ℝ × ℝ × ℝ) : ℝ :=
  BlochWignerLobachevsky.Lob p.1 + BlochWignerLobachevsky.Lob p.2.1 + BlochWignerLobachevsky.Lob p.2.2

theorem convex_tetAngleSimplex : Convex ℝ tetAngleSimplex := by
  rintro x ⟨hx1, hx2, hx3, hxs⟩ y ⟨hy1, hy2, hy3, hys⟩ a b ha hb hab
  -- A convex combination of two positives is positive: `a + b = 1` stops both
  -- weights vanishing at once.
  have key : ∀ p q : ℝ, 0 < p → 0 < q → 0 < a * p + b * q := by
    intro p q hp hq
    rcases ha.lt_or_eq with h | h
    · exact add_pos_of_pos_of_nonneg (mul_pos h hp) (mul_nonneg hb hq.le)
    · have hb1 : b = 1 := by linarith
      rw [← h, hb1, zero_mul, one_mul, zero_add]; exact hq
  refine ⟨key _ _ hx1 hy1, key _ _ hx2 hy2, key _ _ hx3 hy3, ?_⟩
  show a * x.1 + b * y.1 + (a * x.2.1 + b * y.2.1) + (a * x.2.2 + b * y.2.2) = π
  -- `a·(Σx) + b·(Σy) = a·π + b·π = π`.
  linear_combination a * hxs + b * hys + π * hab


end QOU.Knot.Rivin
