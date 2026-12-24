import QOU.Core.IdealGluingCycles
import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# Angle structures and normal curves on a gluing of ideal tetrahedra

The combinatorial and linear part of the Casson–Rivin programme, for a gluing `G` of `n`
tetrahedra along their faces (`QOU.Core.IdealGluingCombinatorics.Gluing`). The three pairs of
opposite edges of a tetrahedron carry the labels `0, 1, 2` of `edgeLabel`.

* `IsAngled G π p`: positive angles, sum `π` in every tetrahedron and `2π` around every edge
  ([futer-gueritaud-angled], Definition 3.1). The half turn `π` is any element of the ring.
* `IsTangent G w`: the directions that keep these sums.
* `Seg n`: a segment of a normal curve in the triangle that truncates the vertex `v` of a
  tetrahedron. It enters through the side in the face `enter` and leaves through the side in the
  face `exit`, and cuts off the corner at the edge opposite `{enter, exit}` (Definition 2.2).
* `IsClosedCurve G s N`: the segments `s 0, …, s (N - 1)` follow each other through the gluing and
  close up.
* `holonomy x s N`: the signed sum of the values `x` at the corners cut off, `+` for a corner to
  the left of the curve and `-` for one to the right, seen from the vertex (Definition 2.3).
* `leadingTrailing s N`: the vector with `+1` at the corner opposite the side of entry and `-1` at
  the corner opposite the side of exit of every segment (Definition 4.1).

No cusp is assumed to be a torus: if `p` is an angle structure, the angle sums give every vertex
link the Euler characteristic `0`.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, §§2–4.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

variable {n : ℕ} (G : Gluing n) {M : Type*} [AddCommGroup M]

/-- The sum of the values `x` once around the edge of a flag. -/
noncomputable def edgeSum (x : Fin n × Fin 3 → M) (φ : Flag n) : M :=
  cycleSum G x φ (Function.minimalPeriod G.next φ)

/-- No edge is glued to itself with its direction reversed, so that the glued space is a
manifold. -/
def NoReversedEdge : Prop :=
  ∀ (i : Fin n) (k l : Fin 4), k ≠ l → ∀ m, G.next^[m] (i, k, l) ≠ (i, l, k)

/-- **An angle structure** on the gluing, with half turn `π`. -/
structure IsAngled {R : Type*} [CommRing R] [LinearOrder R] (π : R) (p : Fin n × Fin 3 → R) :
    Prop where
  pos : ∀ i c, 0 < p (i, c)
  tet : ∀ i, ∑ c, p (i, c) = π
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G p φ = 2 * π

/-- **A tangent direction** of the space of angle structures. -/
structure IsTangent (w : Fin n × Fin 3 → M) : Prop where
  tet : ∀ i, ∑ c, w (i, c) = 0
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G w φ = 0

/-- A segment of a normal curve, in the triangle at the vertex `v` of the tetrahedron `tet`. -/
structure Seg (n : ℕ) where
  /-- The tetrahedron. -/
  tet : Fin n
  /-- The vertex whose link the curve lies in. -/
  v : Fin 4
  /-- The face through which the segment enters. -/
  enter : Fin 4
  /-- The face through which it leaves. -/
  exit : Fin 4
  enter_ne : enter ≠ v
  exit_ne : exit ≠ v
  ne : enter ≠ exit

namespace Seg

/-- `+1` if the corner cut off lies to the left of the segment, `-1` if it lies to the right. The
fourth vertex is `2 - v - enter - exit` modulo `4`. -/
def turn (s : Seg n) : ℤ :=
  if inversions ![s.v, s.enter, s.exit, 2 - s.v - s.enter - s.exit] % 2 = 1 then 1 else -1

/-- The edge pair of the corner cut off. -/
def corner (s : Seg n) : Fin n × Fin 3 := (s.tet, edgeLabel s.enter s.exit)

/-- The edge pair of the corner opposite the side of entry. -/
def leading (s : Seg n) : Fin n × Fin 3 := (s.tet, edgeLabel s.v s.enter)

/-- The edge pair of the corner opposite the side of exit. -/
def trailing (s : Seg n) : Fin n × Fin 3 := (s.tet, edgeLabel s.v s.exit)

/-- `s'` starts where `s` ends: on the other side of the face through which `s` leaves. -/
def Follows (s s' : Seg n) : Prop :=
  s'.tet = (G.partner s.tet s.exit).1 ∧ s'.enter = G.perm s.tet s.exit s.exit ∧
    s'.v = G.perm s.tet s.exit s.v

end Seg

/-- **A closed normal curve** of `N` segments in a vertex link. -/
structure IsClosedCurve (s : ℕ → Seg n) (N : ℕ) : Prop where
  follows : ∀ j, (s j).Follows G (s (j + 1))
  closed : s N = s 0

/-- **The holonomy** of `N` segments, for the logarithms `x` of the shape parameters. -/
def holonomy (x : Fin n × Fin 3 → M) (s : ℕ → Seg n) (N : ℕ) : M :=
  ∑ j ∈ Finset.range N, (s j).turn • x (s j).corner

/-- **The leading–trailing deformation** along `N` segments. -/
def leadingTrailing (s : ℕ → Seg n) (N : ℕ) : Fin n × Fin 3 → ℤ :=
  ∑ j ∈ Finset.range N, (Pi.single (s j).leading 1 - Pi.single (s j).trailing 1)

end QOU.Core.AngledGluing
