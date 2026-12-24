import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Ring

/-!
# The full level-4 6j-symbols (half-integer spins included): the pentagon over `ℚ(√3)`

All five simples of `SU(2)_4` (`2 j ∈ {0, 1, 2, 3, 4}`, fusion `a ⊗ b = ⊕ c` over
`|a − b| ≤ c ≤ a + b`, `a + b + c` even, `a + b + c ≤ 8`). The F-symbols are the
Kirillov–Reshetikhin 6j in the vertex gauge `Δ(x, y, z)·√[z+1]` of `SixJLevelFour`, now with
values in `ℚ(√3)`: an element `a + b√3` is the pair `(a, b)` (`Q3`, with `q3add`, `q3mul`,
`√3² = 3`). There is **no** vertex gauge making all 329 entries rational: the parity of the
`√3`-exponent is a `𝔽₂`-cocycle that is not a coboundary
(`computations/probes/six-j-level-four/sqrt3gauge.py`), so `ℚ(√3)` is the field of definition
reachable by vertex gauges.

* `pentagon_pruned`: Mac Lane's pentagon whenever its six outer vertices are admissible, by
  kernel evaluation (3278 nontrivial instances).
* `pentagon`: the pentagon for all `5⁹` label choices; when an outer vertex is not admissible,
  every monomial contains an F-symbol with that vertex, hence vanishes (`Fq3_supp`).

Ocneanu rigidity for this category is checked by exact arithmetic over `ℚ(√3)`
(`computations/probes/six-j-level-four/full_rig.py`, `full_rank_g.py`): the linearised pentagon
system has rank `299 = 329 − 30`, and `30` is the rank of the gauge map on the 35 vertices
(`35 − 5`, one scalar per simple). So `H³_DY = 0` for the whole `SU(2)_4`. The Lean certificate
for that statement exists only for the integer-spin part (`SixJLevelFour.tangent_eq_gauge`);
for the full category it is a computation, not yet Lean.

No `sorry`, standard axioms only, no `ℝ`, no empirical input.
-/

namespace QOU.HeckeTemperleyLieb.SixJLevelFourFull

/-- `ℚ(√3)` as pairs `(a, b) ↦ a + b√3`. -/
abbrev Q3 := ℚ × ℚ

def q3add (x y : Q3) : Q3 := (x.1 + y.1, x.2 + y.2)
def q3mul (x y : Q3) : Q3 := (x.1 * y.1 + 3 * (x.2 * y.2), x.1 * y.2 + x.2 * y.1)

/-- Label tuples `(j₁, j₂, j₃, j, j₁₂, j₂₃)`, `2 j ∈ Fin 5`. -/
abbrev Lab := Fin 5 × Fin 5 × Fin 5 × Fin 5 × Fin 5 × Fin 5

/-- The level-4 fusion rule: `c ⊂ a ⊗ b`. -/
def N (a b c : Fin 5) : Bool :=
  (a.val + b.val + c.val) % 2 == 0 && c.val + a.val ≥ b.val && c.val + b.val ≥ a.val &&
    c.val ≤ a.val + b.val && a.val + b.val + c.val ≤ 8

/-- Admissible tuples: all four vertices allowed. -/
def adm : Lab → Bool
  | (j₁, j₂, j₃, j, j₁₂, j₂₃) => N j₁ j₂ j₁₂ && N j₁₂ j₃ j && N j₂ j₃ j₂₃ && N j₁ j₂₃ j

/-- The table of nonzero level-4 F-symbols in `ℚ(√3)`. -/
def Ftab : Lab → Q3
  | (0, 0, 0, 0, 0, 0) => (1, 0)
  | (0, 0, 1, 1, 0, 1) => (1, 0)
  | (0, 0, 2, 2, 0, 2) => (1, 0)
  | (0, 0, 3, 3, 0, 3) => (1, 0)
  | (0, 0, 4, 4, 0, 4) => (1, 0)
  | (0, 1, 0, 1, 1, 1) => (1, 0)
  | (0, 1, 1, 0, 1, 0) => (1, 0)
  | (0, 1, 1, 2, 1, 2) => (1, 0)
  | (0, 1, 2, 1, 1, 1) => (1, 0)
  | (0, 1, 2, 3, 1, 3) => (1, 0)
  | (0, 1, 3, 2, 1, 2) => (1, 0)
  | (0, 1, 3, 4, 1, 4) => (1, 0)
  | (0, 1, 4, 3, 1, 3) => (1, 0)
  | (0, 2, 0, 2, 2, 2) => (1, 0)
  | (0, 2, 1, 1, 2, 1) => (1, 0)
  | (0, 2, 1, 3, 2, 3) => (1, 0)
  | (0, 2, 2, 0, 2, 0) => (1, 0)
  | (0, 2, 2, 2, 2, 2) => (1, 0)
  | (0, 2, 2, 4, 2, 4) => (1, 0)
  | (0, 2, 3, 1, 2, 1) => (1, 0)
  | (0, 2, 3, 3, 2, 3) => (1, 0)
  | (0, 2, 4, 2, 2, 2) => (1, 0)
  | (0, 3, 0, 3, 3, 3) => (1, 0)
  | (0, 3, 1, 2, 3, 2) => (1, 0)
  | (0, 3, 1, 4, 3, 4) => (1, 0)
  | (0, 3, 2, 1, 3, 1) => (1, 0)
  | (0, 3, 2, 3, 3, 3) => (1, 0)
  | (0, 3, 3, 0, 3, 0) => (1, 0)
  | (0, 3, 3, 2, 3, 2) => (1, 0)
  | (0, 3, 4, 1, 3, 1) => (1, 0)
  | (0, 4, 0, 4, 4, 4) => (1, 0)
  | (0, 4, 1, 3, 4, 3) => (1, 0)
  | (0, 4, 2, 2, 4, 2) => (1, 0)
  | (0, 4, 3, 1, 4, 1) => (1, 0)
  | (0, 4, 4, 0, 4, 0) => (1, 0)
  | (1, 0, 0, 1, 1, 0) => (1, 0)
  | (1, 0, 1, 0, 1, 1) => (1, 0)
  | (1, 0, 1, 2, 1, 1) => (1, 0)
  | (1, 0, 2, 1, 1, 2) => (1, 0)
  | (1, 0, 2, 3, 1, 2) => (1, 0)
  | (1, 0, 3, 2, 1, 3) => (1, 0)
  | (1, 0, 3, 4, 1, 3) => (1, 0)
  | (1, 0, 4, 3, 1, 4) => (1, 0)
  | (1, 1, 0, 0, 0, 1) => (1, 0)
  | (1, 1, 0, 2, 2, 1) => (1, 0)
  | (1, 1, 1, 1, 0, 0) => (0, -1/3)
  | (1, 1, 1, 1, 0, 2) => (0, 1/3)
  | (1, 1, 1, 1, 2, 0) => (0, 2/3)
  | (1, 1, 1, 1, 2, 2) => (0, 1/3)
  | (1, 1, 1, 3, 2, 2) => (1, 0)
  | (1, 1, 2, 0, 2, 1) => (1, 0)
  | (1, 1, 2, 2, 0, 1) => (-1/2, 0)
  | (1, 1, 2, 2, 0, 3) => (1/2, 0)
  | (1, 1, 2, 2, 2, 1) => (0, 1/2)
  | (1, 1, 2, 2, 2, 3) => (0, 1/2)
  | (1, 1, 2, 4, 2, 3) => (1, 0)
  | (1, 1, 3, 1, 2, 2) => (1, 0)
  | (1, 1, 3, 3, 0, 2) => (0, -1/3)
  | (1, 1, 3, 3, 0, 4) => (0, 1/3)
  | (1, 1, 3, 3, 2, 2) => (0, 1/3)
  | (1, 1, 3, 3, 2, 4) => (0, 2/3)
  | (1, 1, 4, 2, 2, 3) => (1, 0)
  | (1, 1, 4, 4, 0, 3) => (-1, 0)
  | (1, 2, 0, 1, 1, 2) => (1, 0)
  | (1, 2, 0, 3, 3, 2) => (1, 0)
  | (1, 2, 1, 0, 1, 1) => (1, 0)
  | (1, 2, 1, 2, 1, 1) => (-1/2, 0)
  | (1, 2, 1, 2, 1, 3) => (0, 1/2)
  | (1, 2, 1, 2, 3, 1) => (0, 1/2)
  | (1, 2, 1, 2, 3, 3) => (1/2, 0)
  | (1, 2, 1, 4, 3, 3) => (1, 0)
  | (1, 2, 2, 1, 1, 0) => (-1, 0)
  | (1, 2, 2, 1, 1, 2) => (0, 1/3)
  | (1, 2, 2, 1, 3, 0) => (1, 0)
  | (1, 2, 2, 1, 3, 2) => (0, 1/3)
  | (1, 2, 2, 3, 1, 2) => (0, -1/3)
  | (1, 2, 2, 3, 1, 4) => (1, 0)
  | (1, 2, 2, 3, 3, 2) => (0, 1/3)
  | (1, 2, 2, 3, 3, 4) => (1, 0)
  | (1, 2, 3, 0, 3, 1) => (1, 0)
  | (1, 2, 3, 2, 1, 1) => (0, -1/2)
  | (1, 2, 3, 2, 1, 3) => (1/2, 0)
  | (1, 2, 3, 2, 3, 1) => (1/2, 0)
  | (1, 2, 3, 2, 3, 3) => (0, 1/2)
  | (1, 2, 3, 4, 1, 3) => (-1, 0)
  | (1, 2, 4, 1, 3, 2) => (1, 0)
  | (1, 2, 4, 3, 1, 2) => (-1, 0)
  | (1, 3, 0, 2, 2, 3) => (1, 0)
  | (1, 3, 0, 4, 4, 3) => (1, 0)
  | (1, 3, 1, 1, 2, 2) => (1, 0)
  | (1, 3, 1, 3, 2, 2) => (0, -1/3)
  | (1, 3, 1, 3, 2, 4) => (0, 2/3)
  | (1, 3, 1, 3, 4, 2) => (0, 1/3)
  | (1, 3, 1, 3, 4, 4) => (0, 1/3)
  | (1, 3, 2, 0, 2, 1) => (1, 0)
  | (1, 3, 2, 2, 2, 1) => (0, -1/2)
  | (1, 3, 2, 2, 2, 3) => (0, 1/2)
  | (1, 3, 2, 2, 4, 1) => (1/2, 0)
  | (1, 3, 2, 2, 4, 3) => (1/2, 0)
  | (1, 3, 2, 4, 2, 3) => (-1, 0)
  | (1, 3, 3, 1, 2, 0) => (0, -2/3)
  | (1, 3, 3, 1, 2, 2) => (0, 1/3)
  | (1, 3, 3, 1, 4, 0) => (0, 1/3)
  | (1, 3, 3, 1, 4, 2) => (0, 1/3)
  | (1, 3, 3, 3, 2, 2) => (-1, 0)
  | (1, 3, 4, 0, 4, 1) => (1, 0)
  | (1, 3, 4, 2, 2, 1) => (-1, 0)
  | (1, 4, 0, 3, 3, 4) => (1, 0)
  | (1, 4, 1, 2, 3, 3) => (1, 0)
  | (1, 4, 1, 4, 3, 3) => (-1, 0)
  | (1, 4, 2, 1, 3, 2) => (1, 0)
  | (1, 4, 2, 3, 3, 2) => (-1, 0)
  | (1, 4, 3, 0, 3, 1) => (1, 0)
  | (1, 4, 3, 2, 3, 1) => (-1, 0)
  | (1, 4, 4, 1, 3, 0) => (-1, 0)
  | (2, 0, 0, 2, 2, 0) => (1, 0)
  | (2, 0, 1, 1, 2, 1) => (1, 0)
  | (2, 0, 1, 3, 2, 1) => (1, 0)
  | (2, 0, 2, 0, 2, 2) => (1, 0)
  | (2, 0, 2, 2, 2, 2) => (1, 0)
  | (2, 0, 2, 4, 2, 2) => (1, 0)
  | (2, 0, 3, 1, 2, 3) => (1, 0)
  | (2, 0, 3, 3, 2, 3) => (1, 0)
  | (2, 0, 4, 2, 2, 4) => (1, 0)
  | (2, 1, 0, 1, 1, 1) => (1, 0)
  | (2, 1, 0, 3, 3, 1) => (1, 0)
  | (2, 1, 1, 0, 1, 2) => (1, 0)
  | (2, 1, 1, 2, 1, 0) => (-1, 0)
  | (2, 1, 1, 2, 1, 2) => (0, 1/3)
  | (2, 1, 1, 2, 3, 0) => (1, 0)
  | (2, 1, 1, 2, 3, 2) => (0, 1/3)
  | (2, 1, 1, 4, 3, 2) => (1, 0)
  | (2, 1, 2, 1, 1, 1) => (-1/2, 0)
  | (2, 1, 2, 1, 1, 3) => (0, 1/2)
  | (2, 1, 2, 1, 3, 1) => (0, 1/2)
  | (2, 1, 2, 1, 3, 3) => (1/2, 0)
  | (2, 1, 2, 3, 1, 1) => (0, -1/2)
  | (2, 1, 2, 3, 1, 3) => (1/2, 0)
  | (2, 1, 2, 3, 3, 1) => (1/2, 0)
  | (2, 1, 2, 3, 3, 3) => (0, 1/2)
  | (2, 1, 3, 0, 3, 2) => (1, 0)
  | (2, 1, 3, 2, 1, 2) => (0, -1/3)
  | (2, 1, 3, 2, 1, 4) => (1, 0)
  | (2, 1, 3, 2, 3, 2) => (0, 1/3)
  | (2, 1, 3, 2, 3, 4) => (1, 0)
  | (2, 1, 3, 4, 1, 2) => (-1, 0)
  | (2, 1, 4, 1, 3, 3) => (1, 0)
  | (2, 1, 4, 3, 1, 3) => (-1, 0)
  | (2, 2, 0, 0, 0, 2) => (1, 0)
  | (2, 2, 0, 2, 2, 2) => (1, 0)
  | (2, 2, 0, 4, 4, 2) => (1, 0)
  | (2, 2, 1, 1, 0, 1) => (-1/2, 0)
  | (2, 2, 1, 1, 0, 3) => (1/2, 0)
  | (2, 2, 1, 1, 2, 1) => (0, 1/2)
  | (2, 2, 1, 1, 2, 3) => (0, 1/2)
  | (2, 2, 1, 3, 2, 1) => (0, -1/2)
  | (2, 2, 1, 3, 2, 3) => (0, 1/2)
  | (2, 2, 1, 3, 4, 1) => (1/2, 0)
  | (2, 2, 1, 3, 4, 3) => (1/2, 0)
  | (2, 2, 2, 0, 2, 2) => (1, 0)
  | (2, 2, 2, 2, 0, 0) => (1/2, 0)
  | (2, 2, 2, 2, 0, 2) => (-1/3, 0)
  | (2, 2, 2, 2, 0, 4) => (1/2, 0)
  | (2, 2, 2, 2, 2, 0) => (-3/2, 0)
  | (2, 2, 2, 2, 2, 4) => (3/2, 0)
  | (2, 2, 2, 2, 4, 0) => (1/2, 0)
  | (2, 2, 2, 2, 4, 2) => (1/3, 0)
  | (2, 2, 2, 2, 4, 4) => (1/2, 0)
  | (2, 2, 2, 4, 2, 2) => (-1, 0)
  | (2, 2, 3, 1, 2, 1) => (0, -1/2)
  | (2, 2, 3, 1, 2, 3) => (0, 1/2)
  | (2, 2, 3, 1, 4, 1) => (1/2, 0)
  | (2, 2, 3, 1, 4, 3) => (1/2, 0)
  | (2, 2, 3, 3, 0, 1) => (1/2, 0)
  | (2, 2, 3, 3, 0, 3) => (-1/2, 0)
  | (2, 2, 3, 3, 2, 1) => (0, -1/2)
  | (2, 2, 3, 3, 2, 3) => (0, -1/2)
  | (2, 2, 4, 0, 4, 2) => (1, 0)
  | (2, 2, 4, 2, 2, 2) => (-1, 0)
  | (2, 2, 4, 4, 0, 2) => (1, 0)
  | (2, 3, 0, 1, 1, 3) => (1, 0)
  | (2, 3, 0, 3, 3, 3) => (1, 0)
  | (2, 3, 1, 0, 1, 2) => (1, 0)
  | (2, 3, 1, 2, 1, 2) => (0, -1/3)
  | (2, 3, 1, 2, 1, 4) => (1, 0)
  | (2, 3, 1, 2, 3, 2) => (0, 1/3)
  | (2, 3, 1, 2, 3, 4) => (1, 0)
  | (2, 3, 1, 4, 3, 2) => (-1, 0)
  | (2, 3, 2, 1, 1, 1) => (0, -1/2)
  | (2, 3, 2, 1, 1, 3) => (1/2, 0)
  | (2, 3, 2, 1, 3, 1) => (1/2, 0)
  | (2, 3, 2, 1, 3, 3) => (0, 1/2)
  | (2, 3, 2, 3, 1, 1) => (1/2, 0)
  | (2, 3, 2, 3, 1, 3) => (0, -1/2)
  | (2, 3, 2, 3, 3, 1) => (0, -1/2)
  | (2, 3, 2, 3, 3, 3) => (-1/2, 0)
  | (2, 3, 3, 0, 3, 2) => (1, 0)
  | (2, 3, 3, 2, 1, 0) => (1, 0)
  | (2, 3, 3, 2, 1, 2) => (0, -1/3)
  | (2, 3, 3, 2, 3, 0) => (-1, 0)
  | (2, 3, 3, 2, 3, 2) => (0, -1/3)
  | (2, 3, 3, 4, 1, 2) => (1, 0)
  | (2, 3, 4, 1, 3, 1) => (-1, 0)
  | (2, 3, 4, 3, 1, 1) => (1, 0)
  | (2, 4, 0, 2, 2, 4) => (1, 0)
  | (2, 4, 1, 1, 2, 3) => (1, 0)
  | (2, 4, 1, 3, 2, 3) => (-1, 0)
  | (2, 4, 2, 0, 2, 2) => (1, 0)
  | (2, 4, 2, 2, 2, 2) => (-1, 0)
  | (2, 4, 2, 4, 2, 2) => (1, 0)
  | (2, 4, 3, 1, 2, 1) => (-1, 0)
  | (2, 4, 3, 3, 2, 1) => (1, 0)
  | (2, 4, 4, 2, 2, 0) => (1, 0)
  | (3, 0, 0, 3, 3, 0) => (1, 0)
  | (3, 0, 1, 2, 3, 1) => (1, 0)
  | (3, 0, 1, 4, 3, 1) => (1, 0)
  | (3, 0, 2, 1, 3, 2) => (1, 0)
  | (3, 0, 2, 3, 3, 2) => (1, 0)
  | (3, 0, 3, 0, 3, 3) => (1, 0)
  | (3, 0, 3, 2, 3, 3) => (1, 0)
  | (3, 0, 4, 1, 3, 4) => (1, 0)
  | (3, 1, 0, 2, 2, 1) => (1, 0)
  | (3, 1, 0, 4, 4, 1) => (1, 0)
  | (3, 1, 1, 1, 2, 2) => (1, 0)
  | (3, 1, 1, 3, 2, 0) => (0, -2/3)
  | (3, 1, 1, 3, 2, 2) => (0, 1/3)
  | (3, 1, 1, 3, 4, 0) => (0, 1/3)
  | (3, 1, 1, 3, 4, 2) => (0, 1/3)
  | (3, 1, 2, 0, 2, 3) => (1, 0)
  | (3, 1, 2, 2, 2, 1) => (0, -1/2)
  | (3, 1, 2, 2, 2, 3) => (0, 1/2)
  | (3, 1, 2, 2, 4, 1) => (1/2, 0)
  | (3, 1, 2, 2, 4, 3) => (1/2, 0)
  | (3, 1, 2, 4, 2, 1) => (-1, 0)
  | (3, 1, 3, 1, 2, 2) => (0, -1/3)
  | (3, 1, 3, 1, 2, 4) => (0, 2/3)
  | (3, 1, 3, 1, 4, 2) => (0, 1/3)
  | (3, 1, 3, 1, 4, 4) => (0, 1/3)
  | (3, 1, 3, 3, 2, 2) => (-1, 0)
  | (3, 1, 4, 0, 4, 3) => (1, 0)
  | (3, 1, 4, 2, 2, 3) => (-1, 0)
  | (3, 2, 0, 1, 1, 2) => (1, 0)
  | (3, 2, 0, 3, 3, 2) => (1, 0)
  | (3, 2, 1, 0, 1, 3) => (1, 0)
  | (3, 2, 1, 2, 1, 1) => (0, -1/2)
  | (3, 2, 1, 2, 1, 3) => (1/2, 0)
  | (3, 2, 1, 2, 3, 1) => (1/2, 0)
  | (3, 2, 1, 2, 3, 3) => (0, 1/2)
  | (3, 2, 1, 4, 3, 1) => (-1, 0)
  | (3, 2, 2, 1, 1, 2) => (0, -1/3)
  | (3, 2, 2, 1, 1, 4) => (1, 0)
  | (3, 2, 2, 1, 3, 2) => (0, 1/3)
  | (3, 2, 2, 1, 3, 4) => (1, 0)
  | (3, 2, 2, 3, 1, 0) => (1, 0)
  | (3, 2, 2, 3, 1, 2) => (0, -1/3)
  | (3, 2, 2, 3, 3, 0) => (-1, 0)
  | (3, 2, 2, 3, 3, 2) => (0, -1/3)
  | (3, 2, 3, 0, 3, 3) => (1, 0)
  | (3, 2, 3, 2, 1, 1) => (1/2, 0)
  | (3, 2, 3, 2, 1, 3) => (0, -1/2)
  | (3, 2, 3, 2, 3, 1) => (0, -1/2)
  | (3, 2, 3, 2, 3, 3) => (-1/2, 0)
  | (3, 2, 3, 4, 1, 1) => (1, 0)
  | (3, 2, 4, 1, 3, 2) => (-1, 0)
  | (3, 2, 4, 3, 1, 2) => (1, 0)
  | (3, 3, 0, 0, 0, 3) => (1, 0)
  | (3, 3, 0, 2, 2, 3) => (1, 0)
  | (3, 3, 1, 1, 0, 2) => (0, -1/3)
  | (3, 3, 1, 1, 0, 4) => (0, 1/3)
  | (3, 3, 1, 1, 2, 2) => (0, 1/3)
  | (3, 3, 1, 1, 2, 4) => (0, 2/3)
  | (3, 3, 1, 3, 2, 2) => (-1, 0)
  | (3, 3, 2, 0, 2, 3) => (1, 0)
  | (3, 3, 2, 2, 0, 1) => (1/2, 0)
  | (3, 3, 2, 2, 0, 3) => (-1/2, 0)
  | (3, 3, 2, 2, 2, 1) => (0, -1/2)
  | (3, 3, 2, 2, 2, 3) => (0, -1/2)
  | (3, 3, 2, 4, 2, 1) => (1, 0)
  | (3, 3, 3, 1, 2, 2) => (-1, 0)
  | (3, 3, 3, 3, 0, 0) => (0, -1/3)
  | (3, 3, 3, 3, 0, 2) => (0, 1/3)
  | (3, 3, 3, 3, 2, 0) => (0, 2/3)
  | (3, 3, 3, 3, 2, 2) => (0, 1/3)
  | (3, 3, 4, 2, 2, 1) => (1, 0)
  | (3, 3, 4, 4, 0, 1) => (-1, 0)
  | (3, 4, 0, 1, 1, 4) => (1, 0)
  | (3, 4, 1, 0, 1, 3) => (1, 0)
  | (3, 4, 1, 2, 1, 3) => (-1, 0)
  | (3, 4, 2, 1, 1, 2) => (-1, 0)
  | (3, 4, 2, 3, 1, 2) => (1, 0)
  | (3, 4, 3, 2, 1, 1) => (1, 0)
  | (3, 4, 3, 4, 1, 1) => (-1, 0)
  | (3, 4, 4, 3, 1, 0) => (-1, 0)
  | (4, 0, 0, 4, 4, 0) => (1, 0)
  | (4, 0, 1, 3, 4, 1) => (1, 0)
  | (4, 0, 2, 2, 4, 2) => (1, 0)
  | (4, 0, 3, 1, 4, 3) => (1, 0)
  | (4, 0, 4, 0, 4, 4) => (1, 0)
  | (4, 1, 0, 3, 3, 1) => (1, 0)
  | (4, 1, 1, 2, 3, 2) => (1, 0)
  | (4, 1, 1, 4, 3, 0) => (-1, 0)
  | (4, 1, 2, 1, 3, 3) => (1, 0)
  | (4, 1, 2, 3, 3, 1) => (-1, 0)
  | (4, 1, 3, 0, 3, 4) => (1, 0)
  | (4, 1, 3, 2, 3, 2) => (-1, 0)
  | (4, 1, 4, 1, 3, 3) => (-1, 0)
  | (4, 2, 0, 2, 2, 2) => (1, 0)
  | (4, 2, 1, 1, 2, 3) => (1, 0)
  | (4, 2, 1, 3, 2, 1) => (-1, 0)
  | (4, 2, 2, 0, 2, 4) => (1, 0)
  | (4, 2, 2, 2, 2, 2) => (-1, 0)
  | (4, 2, 2, 4, 2, 0) => (1, 0)
  | (4, 2, 3, 1, 2, 3) => (-1, 0)
  | (4, 2, 3, 3, 2, 1) => (1, 0)
  | (4, 2, 4, 2, 2, 2) => (1, 0)
  | (4, 3, 0, 1, 1, 3) => (1, 0)
  | (4, 3, 1, 0, 1, 4) => (1, 0)
  | (4, 3, 1, 2, 1, 2) => (-1, 0)
  | (4, 3, 2, 1, 1, 3) => (-1, 0)
  | (4, 3, 2, 3, 1, 1) => (1, 0)
  | (4, 3, 3, 2, 1, 2) => (1, 0)
  | (4, 3, 3, 4, 1, 0) => (-1, 0)
  | (4, 3, 4, 3, 1, 1) => (-1, 0)
  | (4, 4, 0, 0, 0, 4) => (1, 0)
  | (4, 4, 1, 1, 0, 3) => (-1, 0)
  | (4, 4, 2, 2, 0, 2) => (1, 0)
  | (4, 4, 3, 3, 0, 1) => (-1, 0)
  | (4, 4, 4, 4, 0, 0) => (1, 0)
  | _ => (0, 0)

/-- The full level-4 F-symbols, zero off admissible tuples by definition. -/
def Fq3 (x : Lab) : Q3 := if adm x = true then Ftab x else (0, 0)

theorem Fq3_supp (a b c d e f : Fin 5) (h : adm (a, b, c, d, e, f) = false) :
    Fq3 (a, b, c, d, e, f) = (0, 0) := by
  simp [Fq3, h]

/-- Sum over the five internal labels. -/
def sum5 (g : Fin 5 → Q3) : Q3 := q3add (q3add (q3add (q3add (g 0) (g 1)) (g 2)) (g 3)) (g 4)

/-- The pentagon at one choice of labels. -/
def Pent (a b c d e f g k l : Fin 5) : Prop :=
  q3mul (Fq3 (f, c, d, e, g, l)) (Fq3 (a, b, l, e, f, k)) =
    sum5 (fun h => q3mul (q3mul (Fq3 (a, b, c, g, f, h)) (Fq3 (a, h, d, e, g, k)))
      (Fq3 (b, c, d, k, h, l)))

instance (a b c d e f g k l : Fin 5) : Decidable (Pent a b c d e f g k l) := by
  unfold Pent; infer_instance

/-! The pruned pentagon, split by the first two labels so each kernel check stays small. -/

theorem pent_0_0 : ∀ f : Fin 5, N 0 0 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 0 l k = true →
    N 0 k e = true → Pent 0 0 c d e f g k l := by
  decide +kernel

theorem pent_0_1 : ∀ f : Fin 5, N 0 1 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 1 l k = true →
    N 0 k e = true → Pent 0 1 c d e f g k l := by
  decide +kernel

theorem pent_0_2 : ∀ f : Fin 5, N 0 2 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 2 l k = true →
    N 0 k e = true → Pent 0 2 c d e f g k l := by
  decide +kernel

theorem pent_0_3 : ∀ f : Fin 5, N 0 3 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 3 l k = true →
    N 0 k e = true → Pent 0 3 c d e f g k l := by
  decide +kernel

theorem pent_0_4 : ∀ f : Fin 5, N 0 4 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 4 l k = true →
    N 0 k e = true → Pent 0 4 c d e f g k l := by
  decide +kernel

theorem pent_1_0 : ∀ f : Fin 5, N 1 0 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 0 l k = true →
    N 1 k e = true → Pent 1 0 c d e f g k l := by
  decide +kernel

theorem pent_1_1 : ∀ f : Fin 5, N 1 1 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 1 l k = true →
    N 1 k e = true → Pent 1 1 c d e f g k l := by
  decide +kernel

theorem pent_1_2 : ∀ f : Fin 5, N 1 2 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 2 l k = true →
    N 1 k e = true → Pent 1 2 c d e f g k l := by
  decide +kernel

theorem pent_1_3 : ∀ f : Fin 5, N 1 3 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 3 l k = true →
    N 1 k e = true → Pent 1 3 c d e f g k l := by
  decide +kernel

theorem pent_1_4 : ∀ f : Fin 5, N 1 4 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 4 l k = true →
    N 1 k e = true → Pent 1 4 c d e f g k l := by
  decide +kernel

theorem pent_2_0 : ∀ f : Fin 5, N 2 0 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 0 l k = true →
    N 2 k e = true → Pent 2 0 c d e f g k l := by
  decide +kernel

theorem pent_2_1 : ∀ f : Fin 5, N 2 1 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 1 l k = true →
    N 2 k e = true → Pent 2 1 c d e f g k l := by
  decide +kernel

theorem pent_2_2 : ∀ f : Fin 5, N 2 2 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 2 l k = true →
    N 2 k e = true → Pent 2 2 c d e f g k l := by
  decide +kernel

theorem pent_2_3 : ∀ f : Fin 5, N 2 3 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 3 l k = true →
    N 2 k e = true → Pent 2 3 c d e f g k l := by
  decide +kernel

theorem pent_2_4 : ∀ f : Fin 5, N 2 4 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 4 l k = true →
    N 2 k e = true → Pent 2 4 c d e f g k l := by
  decide +kernel

theorem pent_3_0 : ∀ f : Fin 5, N 3 0 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 0 l k = true →
    N 3 k e = true → Pent 3 0 c d e f g k l := by
  decide +kernel

theorem pent_3_1 : ∀ f : Fin 5, N 3 1 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 1 l k = true →
    N 3 k e = true → Pent 3 1 c d e f g k l := by
  decide +kernel

theorem pent_3_2 : ∀ f : Fin 5, N 3 2 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 2 l k = true →
    N 3 k e = true → Pent 3 2 c d e f g k l := by
  decide +kernel

theorem pent_3_3 : ∀ f : Fin 5, N 3 3 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 3 l k = true →
    N 3 k e = true → Pent 3 3 c d e f g k l := by
  decide +kernel

theorem pent_3_4 : ∀ f : Fin 5, N 3 4 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 4 l k = true →
    N 3 k e = true → Pent 3 4 c d e f g k l := by
  decide +kernel

theorem pent_4_0 : ∀ f : Fin 5, N 4 0 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 0 l k = true →
    N 4 k e = true → Pent 4 0 c d e f g k l := by
  decide +kernel

theorem pent_4_1 : ∀ f : Fin 5, N 4 1 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 1 l k = true →
    N 4 k e = true → Pent 4 1 c d e f g k l := by
  decide +kernel

theorem pent_4_2 : ∀ f : Fin 5, N 4 2 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 2 l k = true →
    N 4 k e = true → Pent 4 2 c d e f g k l := by
  decide +kernel

theorem pent_4_3 : ∀ f : Fin 5, N 4 3 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 3 l k = true →
    N 4 k e = true → Pent 4 3 c d e f g k l := by
  decide +kernel

theorem pent_4_4 : ∀ f : Fin 5, N 4 4 f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N 4 l k = true →
    N 4 k e = true → Pent 4 4 c d e f g k l := by
  decide +kernel

/-- **The pentagon** whenever the six outer vertices are admissible. -/
theorem pentagon_pruned : ∀ a b f : Fin 5, N a b f = true → ∀ c g : Fin 5, N f c g = true →
    ∀ d e : Fin 5, N g d e = true → ∀ l : Fin 5, N c d l = true → ∀ k : Fin 5, N b l k = true →
    N a k e = true → Pent a b c d e f g k l
  | 0, 0 => pent_0_0
  | 0, 1 => pent_0_1
  | 0, 2 => pent_0_2
  | 0, 3 => pent_0_3
  | 0, 4 => pent_0_4
  | 1, 0 => pent_1_0
  | 1, 1 => pent_1_1
  | 1, 2 => pent_1_2
  | 1, 3 => pent_1_3
  | 1, 4 => pent_1_4
  | 2, 0 => pent_2_0
  | 2, 1 => pent_2_1
  | 2, 2 => pent_2_2
  | 2, 3 => pent_2_3
  | 2, 4 => pent_2_4
  | 3, 0 => pent_3_0
  | 3, 1 => pent_3_1
  | 3, 2 => pent_3_2
  | 3, 3 => pent_3_3
  | 3, 4 => pent_3_4
  | 4, 0 => pent_4_0
  | 4, 1 => pent_4_1
  | 4, 2 => pent_4_2
  | 4, 3 => pent_4_3
  | 4, 4 => pent_4_4

theorem q3mul_zero_left (x : Q3) : q3mul (0, 0) x = (0, 0) := by simp [q3mul]
theorem q3mul_zero_right (x : Q3) : q3mul x (0, 0) = (0, 0) := by simp [q3mul]

theorem sum5_zero : sum5 (fun _ => ((0, 0) : Q3)) = (0, 0) := by simp [sum5, q3add]

/-- **The pentagon for all `5⁹` label choices.** -/
theorem pentagon (a b c d e f g k l : Fin 5) : Pent a b c d e f g k l := by
  have z : ∀ x : Lab, adm x = false → Fq3 x = (0, 0) := by
    rintro ⟨x1, x2, x3, x4, x5, x6⟩ h; exact Fq3_supp x1 x2 x3 x4 x5 x6 h
  by_cases h1 : N a b f = true
  · by_cases h2 : N f c g = true
    · by_cases h3 : N g d e = true
      · by_cases h4 : N c d l = true
        · by_cases h5 : N b l k = true
          · by_cases h6 : N a k e = true
            · exact pentagon_pruned a b f h1 c g h2 d e h3 l h4 k h5 h6
            · simp only [Bool.not_eq_true] at h6
              unfold Pent
              rw [z (a, b, l, e, f, k) (by simp [adm, h6]), q3mul_zero_right]
              simp only [z (a, _, d, e, g, k) (by simp [adm, h6]), q3mul_zero_left,
                q3mul_zero_right, sum5_zero]
          · simp only [Bool.not_eq_true] at h5
            unfold Pent
            rw [z (a, b, l, e, f, k) (by simp [adm, h5]), q3mul_zero_right]
            simp only [z (b, c, d, k, _, l) (by simp [adm, h5]), q3mul_zero_right, sum5_zero]
        · simp only [Bool.not_eq_true] at h4
          unfold Pent
          rw [z (f, c, d, e, g, l) (by simp [adm, h4]), q3mul_zero_left]
          simp only [z (b, c, d, k, _, l) (by simp [adm, h4]), q3mul_zero_right, sum5_zero]
      · simp only [Bool.not_eq_true] at h3
        unfold Pent
        rw [z (f, c, d, e, g, l) (by simp [adm, h3]), q3mul_zero_left]
        simp only [z (a, _, d, e, g, k) (by simp [adm, h3]), q3mul_zero_left,
          q3mul_zero_right, sum5_zero]
    · simp only [Bool.not_eq_true] at h2
      unfold Pent
      rw [z (f, c, d, e, g, l) (by simp [adm, h2]), q3mul_zero_left]
      simp only [z (a, b, c, g, f, _) (by simp [adm, h2]), q3mul_zero_left, sum5_zero]
  · simp only [Bool.not_eq_true] at h1
    unfold Pent
    rw [z (a, b, l, e, f, k) (by simp [adm, h1]), q3mul_zero_right]
    simp only [z (a, b, c, g, f, _) (by simp [adm, h1]), q3mul_zero_left, sum5_zero]

end QOU.HeckeTemperleyLieb.SixJLevelFourFull
