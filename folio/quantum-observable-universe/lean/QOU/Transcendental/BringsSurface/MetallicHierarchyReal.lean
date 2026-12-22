import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic
import QOU.BringsSurface.MetallicHierarchy

/-!
# The real metallic ratios (transcendental boundary)

The explicit real root `metallic n = (n + √(n²+4))/2` of `x² − n·x − 1`, moved
behind the boundary under the owner ruling of 2026-11-27 (bean `qou-dk7p`). The
algebraic statements, with the root carried as a parameter, are in
`QOU.BringsSurface.MetallicHierarchy`; the theorems below keep their original
names and statements for the existing consumers.

Machine-verified 2026-06-08 (lean v4.24.0): `#print axioms` on every theorem =
`[propext, Classical.choice, Quot.sound]` (no `sorryAx`).

Archimedean step: T3 `sqrt_sq_metallic`. The remaining 9 statement(s) of this file are one per module in the `MetallicHierarchyReal/` chain; import `QOU.Transcendental.BringsSurface.MetallicHierarchyReal.GoldenSelfSimilar` for all of them.
-/

namespace QOU.AlgebraicSubstrate

open Real

/-- The `n`-th **metallic ratio**: the positive root of `x² − n·x − 1 = 0`.
`metallic 1 = φ` (golden), `metallic 2 = 1 + √2` (silver), … -/
noncomputable def metallic (n : ℕ) : ℝ := ((n : ℝ) + Real.sqrt ((n : ℝ) ^ 2 + 4)) / 2

lemma sqrt_sq_metallic (n : ℕ) :
    Real.sqrt ((n : ℝ) ^ 2 + 4) ^ 2 = (n : ℝ) ^ 2 + 4 :=
  Real.sq_sqrt (by positivity)

end QOU.AlgebraicSubstrate