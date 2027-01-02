# Do the two tetrahedra of the figure-eight complement give 8, and so [9] and [10]? Rule first

Date: 2027-01-02. Work item qou-vwl3. Session https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV.
Owner, verbatim (relayed by swarm manager #2): "8 from tetrahedra?" and "non-abelian stokes... on tetrahedra, ...".

## 1. The rule, committed before any value is computed

**Rule C (cusp cells).** Let M be a cusped hyperbolic 3-manifold and let D(M) be its canonical
(Epstein–Penner) ideal cell decomposition, which is an invariant of M. Truncating the ideal vertices of the
cells decomposes the cusp cross-sections into 2-cells, one for each ideal vertex of each cell. Let N(M) be
the number of these 2-cells. Non-abelian Stokes on D(M) cancels the interior faces in pairs and leaves the
cusp cross-sections, so the boundary carries N(M) cells.

**Assignment A (to be examined, not assumed true).** One strand V per boundary cell, symmetrised:
the boundary state space is the degree-N(M) part of the vacuum algebra Vac(V) (polynomial in two
variables after transcription), of q-dimension [N+1]_q; one further strand V gives [N+2]_q; the candidate is
1/α = q^a [N+1]_q [N+2]_q, with the exponent a taken from the cusp holonomy if a rule gives it.

**Variant C′ (area).** N′(M) = total area of a maximal cusp / (area √3/4 of the equilateral triangle of side 1).

**Controls, fixed now:** the Whitehead link complement, the Borromean rings complement, the 5₂ knot
complement, and the closure of the electron word σ₀σ₁σ₀ (a Hopf-link closure, not hyperbolic).

**Predictions written before computing:** N(4₁) = 8 (two regular ideal tetrahedra, 4 ideal vertices each).
Whitehead: one regular ideal octahedron, N = 6, and its cusp cells are squares, not triangles.
Borromean: two regular ideal octahedra, N = 12. 5₂: three tetrahedra, N = 12. The electron closure has no
hyperbolic structure, so the rule gives nothing for it.
