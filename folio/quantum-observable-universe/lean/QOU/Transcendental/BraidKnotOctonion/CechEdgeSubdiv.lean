import QOU.Core.Cech.EdgeSubdivMaps
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.ConnFamilyStar

/-!
# Stellar subdivision of an edge, as a homeomorphism (route R3, step S3b)

Let `F` be a finite simplicial complex on `V` and `a ≠ b` two vertices. Subdividing
the edge `{a, b}` adds a vertex (index `none` in `Option V`) and replaces every
face `f ⊇ {a, b}` by the two faces `(f \ {b}) ∪ {m}` and `(f \ {a}) ∪ {m}`;
faces not containing both `a` and `b` are kept. Geometrically `m` is the
midpoint of the edge.

The maps `fwd`, `bwd` and all identities between them are proved over any ordered `ℚ`-algebra in
`QOU.Core.Cech.EdgeSubdivMaps`. This file and its chain add the topology over `ℝ`.

## Results, all sorry-free

* `sub F a b`: the subdivided complex on `Option V`.
* `fwd`, `bwd`: the linear map `q ↦ p` (half of the `m`-coordinate goes to each of
  `a`, `b`) and its piecewise-linear inverse (`q_m = 2 min(p_a, p_b)`).
* `homeo`: they restrict to a homeomorphism `PSpace (sub F a b) ≃ₜ PSpace F`.
* `bwd_none_pos`, `bwd_a_pos`, `bwd_b_pos`, `bwd_some_pos`: in the old barycentric
  coordinates `p`, the new stars are `p_a, p_b > 0`, `p_a > p_b`, `p_b > p_a`, and
  `p_w > 0` (`w ≠ a, b`).

## What this does NOT do

It does not compare Čech `H²` (that is `CechSubdivCover`), and it does not
control mesh. The identification of any realised complex with Bring's curve is
a citation, and `hχ` (Poincaré–Hopf) stays a hypothesis downstream.
Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3/S4

Archimedean step: T3 `continuous_fwd`. The remaining 3 statement(s) of this file are one per module in the `CechEdgeSubdiv/` chain; import `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv.HomeoSymmApply` for all of them.
-/
open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V]
variable {F : Finset (Finset V)} {a b : V}

theorem continuous_fwd : Continuous (fwd (K := ℝ) (V := V) a b) :=
  continuous_pi fun w => (continuous_apply _).add (continuous_const.mul (continuous_apply _))

end CentralExtension.Cech.PL
