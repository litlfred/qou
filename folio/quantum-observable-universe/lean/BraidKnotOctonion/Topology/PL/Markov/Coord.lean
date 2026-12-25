/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.Reads

set_option autoImplicit false

/-!
# The coordinates of the data of an angular closed braid

The data of an angular closed braid give two numbers for each strand and each half-plane.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

variable {m M : ℕ}

/-- The coordinates of the data: strand, half-plane, and `true` for `Y`, `false` for `Z`. -/
abbrev Coord (m M : ℕ) : Type := (Fin (m + 1) × Fin M) × Bool

/-- The data with coordinates `x`. -/
def dataOf (x : Coord m M → ℝ) (p : Fin (m + 1)) (k : ℕ) : ℝ × ℝ :=
  if h : k < M then (x ((p, ⟨k, h⟩), true), x ((p, ⟨k, h⟩), false)) else 0

end QOU.MathlibExt.PL
