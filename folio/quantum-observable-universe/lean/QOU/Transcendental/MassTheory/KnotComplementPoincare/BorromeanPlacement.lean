import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Complex.BigOperators

/-!
# `KnotComplementPoincare`: the squares under the two Borromean octahedra

The two ideal octahedra stand over the unit square with corners `0, 1, 1 + i, i` and over its
translate by `−1`. Each of the eight tetrahedra is `(∞, c, p, c + i (p − c))` with `c` the centre
of a square and `p` a corner.

This module only holds the coordinates; it has no archimedean step.
Ref: [thurston1978] Ch. 6
-/

namespace QOU.Archimedean.KnotComplementPoincare

/-- The centres of the two squares, `(1 + i)/2` and `(−1 + i)/2`. -/
noncomputable def borCentre : Fin 8 → ℂ :=
  ![(1 + Complex.I) / 2, (1 + Complex.I) / 2, (1 + Complex.I) / 2, (1 + Complex.I) / 2,
    (-1 + Complex.I) / 2, (-1 + Complex.I) / 2, (-1 + Complex.I) / 2, (-1 + Complex.I) / 2]

/-- The corners of the two squares, in the order of the eight tetrahedra. -/
noncomputable def borCorner : Fin 8 → ℂ :=
  ![0, 1, 1 + Complex.I, Complex.I, -1 + Complex.I, -1, 0, Complex.I]

/-- Closes `borCorner i - borCentre i ≠ 0`, by comparing real parts. -/
macro "bor_corner_ne" i:ident : tactic =>
  `(tactic| (intro h; have h' := congrArg Complex.re h
             fin_cases $i:ident <;> norm_num [borCorner, borCentre] at h'))

end QOU.Archimedean.KnotComplementPoincare
