# Preregistration addendum: the shelling route (owner card 2026-12-07 07:49Z, "PR, then try shelling route")

Written before the Lean proof and the exact check below. Disclosure: one exploratory enumeration was run first
(the back-degree multisets of the 720 vertex orders of the octahedron; pure combinatorics, no measured value,
no weight). Nothing else.

## Hypothesis (class `ShellingProductWeight`, no instance)
A cell's weight is built vertex by vertex: `W = C · Π_i f(d_i)`, where `d_i` is the number of earlier vertices
adjacent to vertex `i` (its back-degree), and `W` does not depend on the vertex order. `f` and `C` are unknown.
Face = `b·ρ`, tetrahedron = `b·ρ²`, edge = `b` are the inputs (production values; `ρ² = [2][3]/[4]`).

## Literature
Shellings of simplicial and polytopal complexes (Bruggesser–Mani 1971; Ziegler, *Lectures on Polytopes* ch. 8);
vertex elimination as a product of Schur-complement pivots (Kirchhoff; Kenyon 2002 for isoradial weights).
The hypothesis is the vertex-local form of that product: each pivot depends only on how the vertex attaches.

## Predictions (exact, no measured value)
- S1 On simplices every order gives back-degrees `0, 1, …, n−1`, so simplices impose no consistency.
- S2 The octahedron `K_{2,2,2}` has five back-degree multisets: (0,1,2,2,3,4), (0,1,1,3,3,4), (0,1,1,2,4,4),
  (0,0,2,3,3,4), (0,0,2,2,4,4). Order independence forces `f` geometric on 0…4: `f(d) = f(0)·rᵈ`, so
  `W = C·f(0)^V·r^E`.
- S3 With edge, face, tetrahedron: `r = 1`, `f(0) = ρ`, so `W = b·ρ^{V−2}` on every cell built this way; the
  octahedron gets **b·ρ⁴**. The per-dimension rule (`b·ρ²`) is not a shelling product.
- S4 Lean: `shelling_oct_weight` (octahedron = b·ρ⁴ from edge, face, tetrahedron and three octahedral orders),
  `oct_forces_geometric`, over a commutative ring with no zero divisors, no division.
Verdict expected: a **conditional derivation** — ρ⁴ follows from the shelling hypothesis plus the production face
and tetrahedron weights; it is not an instance, because the shelling hypothesis and the tetrahedron's ρ² remain
underived.
