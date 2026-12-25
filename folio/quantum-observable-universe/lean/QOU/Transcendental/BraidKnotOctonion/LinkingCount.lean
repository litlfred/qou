-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

set_option autoImplicit false

/-!
# Computing the linking number at a degenerate cone point

`lk_eq_lkCone` reads `lk P Q` off the cone count at a cone point `o` for which every term
`iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))` has its five orientations nonzero
(`ConeGen`). That fails for most explicit links: any three collinear vertices, or four coplanar
ones, kill an orientation, and braid closures drawn on a grid are full of both.

Most of those terms are harmless because the edge and the cone triangle are far apart. This
file lets each term be *either* generic *or* disjoint (`ConeStable`): a disjoint pair stays
disjoint under small perturbation (`iota_eventually_zero_of_disjoint`), so it contributes `0`
both at the configuration and at every nearby generic one.

## What is a THEOREM here

* `iota_eventually_zero_of_disjoint` — a segment and a triangle that miss each other keep
  missing each other, so their crossing number stays `0`, near the given points.
* `lk_eq_lkCone_of_stable` — `lk P Q = lkCone o P Q` when every term is `ConeStable`.
* `coneStable_of_sep` — a sufficient test for the disjoint case: an affine functional that is
  strictly smaller on the edge than on the triangle.

Archimedean step: T3 `isCompact_hull3`. The remaining 5 statement(s) of this file are one per module in the `LinkingCount/` chain; import `QOU.Transcendental.BraidKnotOctonion.LinkingCount.DisjointOfSep'` for all of them.

-/

namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

/-- A cone term is *stable*: either its five orientations are nonzero, or the edge misses the
cone triangle. -/
def ConeStable (p q a b c : E3) : Prop :=
  ConeGen p q a b c ∨ Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c})

lemma isCompact_hull3 (a b c : E3) : IsCompact (convexHull ℝ {a, b, c}) :=
  ((Set.toFinite _).isCompact_convexHull ℝ)


end QOU.MathlibExt.PL
