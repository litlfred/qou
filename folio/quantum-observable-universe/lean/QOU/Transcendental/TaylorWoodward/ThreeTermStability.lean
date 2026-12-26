/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermStability.Bound

/-!
# Stability of an oscillating three-term recurrence

Let `e (n+2) = 2 a (n+1) e (n+1) - e n + g n` with `|a n| ≤ κ < 1` and `a` slowly varying,
`|a (n+1) - a n| ≤ η`. The quadratic form `x² - 2 a x y + y²` is positive, and up to the change of `a` it
is preserved by the recurrence. So `e` stays of the size of its first two values and of the sum of the
`g n`, over `1/η` steps (`ThreeTerm.bound`).

This compares a solution of a recurrence with an approximate solution, such as the one read off from the
geometry of a tetrahedron.
-/
