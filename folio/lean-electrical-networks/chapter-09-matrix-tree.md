# Chapter 9. The matrix-tree theorem

*Draft for review. Part III of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Part III turns from potentials and currents to counting. The bridge between the two is a single determinant: ground one vertex of a network, take the determinant of the Laplacian on the remaining vertices, and the result is a sum over spanning trees, each weighted by the product of its conductances. The library names the undirected statement after Kirchhoff, and its source is Biggs [biggs1993, Ch. 6]. This chapter follows the library through three modules. The first proves the theorem over an arbitrary commutative ring, in a directed form that needs no symmetry of the conductances. The second proves the all-minors generalisation, in which several rows are removed at once and the trees become forests rooted in a set of vertices; the docstring credits this form to Chaiken [chaiken1982]. The third draws the consequences: the count of spanning trees of a graph, the fact that invertibility of the reduced Laplacian does not depend on the grounded vertex, and a form of Foster's theorem whose only hypothesis is about trees. No order on the ring is used, and no division except the inverse of a determinant that is assumed to be a unit; every theorem holds over a commutative ring.

## Grounding a vertex and expanding the determinant

The library sets the problem up on the free module over the non-grounded vertices. Conductances are a function `c : V → V → R` into a commutative ring `R`, not assumed symmetric, and the grounded vertex is `r`. The basis vector of `r` is declared to be zero, so that an edge into the ground simply disappears from the equations.

> **Definition (grounded Laplacian).** For `c : V → V → R` and a vertex `r`, `groundLap c r` is the linear endomorphism of the free module on the vertices `x ≠ r` that sends `e_x` to `∑_z c x z • (e_x − e_z)`, with `e_r = 0`. For symmetric `c` it is the Laplacian of the network acting on potentials that vanish at `r`.
> Lean: [`MatrixTree.groundLap`](../quantum-observable-universe/lean/ElectricalNetworks/MatrixTree.lean).

The combinatorial objects that the determinant counts are maps rather than trees. A map `f` assigns to each vertex `x ≠ r` a vertex `f x`, and following `f` from any starting point is a walk that either reaches `r` or falls into a cycle. The predicate `Leads f` says that every vertex reaches `r` in finitely many steps.

> **Theorem (matrix-tree theorem, directed form).** For any `c : V → V → R` over a commutative ring and any vertex `r`, the determinant of `groundLap c r` is the sum, over the maps `f` from the vertices `x ≠ r` to `V` that lead every vertex to `r`, of `∏_{x ≠ r} c x (f x)`.
> Lean: `MatrixTree.det_groundLap`.

The module docstring attributes this directed form to Tutte, and the Lean names it that way. As the module docstring sketches it, the proof uses nothing about the determinant except that it is multilinear and alternating. Multilinearity expands the determinant into a sum over all maps `f`, each term being `∏ c x (f x)` times the determinant of the family `e_x − e_{f x}` (`det_groundLap_expand`). When `f` leads to `r`, that determinant is `1` (`det_family_of_leads`): expanding again, every term in which some `e_x` has been replaced by `e_{f x}` contains a zero or a repeated vector at the replaced vertex nearest to `r`, and only the identity term survives. When `f` does not lead to `r`, some orbit closes into a cycle, the vectors `e_x − e_{f x}` along the cycle sum to zero, and the determinant vanishes (`det_family_of_not_leads`). A small lemma, `reach_iff`, makes `Leads` decidable by bounding the number of steps by the number of vertices.

## From maps to spanning trees

A map that leads to `r` is a spanning tree with its edges oriented toward the root, and the second half of the module makes this precise. The graph of `f` has the edges `{x, f x}` (`MatrixTree.graph`). When `f` leads to `r`, each edge comes from exactly one vertex (`edge_injective`), the graph is connected (`connected_graph`), it is a tree (`isTree_graph`), and `f` can be recovered from it (`graph_injective`). Conversely every tree arises this way, by sending each vertex to its neighbour one step closer to `r` (`exists_graph_eq`). The sum over maps is therefore a sum over trees.

> **Theorem (Kirchhoff's matrix-tree theorem).** Let `w : Sym2 V → R` be a weight on unordered pairs of vertices, and `r` a vertex. The determinant of the Laplacian with conductances `c x y = w s(x, y)`, grounded at `r`, equals `∑_T ∏_{e ∈ T} w e`, the sum running over the spanning trees `T` of the vertex set and the product over the edges of `T`.
> Lean: `MatrixTree.matrix_tree`.

The statement ranges over all trees on `V`, not over the subtrees of a given graph. This costs nothing, because a weight of `0` kills every tree that uses a missing edge, and so the theorem covers every graph on `V` at once. The Lean statement carries two typeclass hypotheses, decidability of `IsTree` and finiteness of edge sets, which serve only to make the sum over trees a finite sum. The same identity is then transported to the reduced Laplacian of Chapter 1's ring networks, the matrix obtained by deleting the row and column of `r` from the Laplacian matrix.

> **Theorem (matrix-tree theorem for a network over a commutative ring).** For a network `N` over a commutative ring, with symmetric conductances `N.c`, and a vertex `r`, the determinant of the reduced Laplacian `N.redLap r` is the sum over spanning trees of the products of their conductances.
> Lean: `RNetwork.det_redLap_eq_trees`.

The proof compares the matrix `N.redLap r` with the linear map `groundLap` in the standard basis entry by entry. Its value lies in what it connects to: the module [`RingFoster`](../quantum-observable-universe/lean/ElectricalNetworks/RingFoster.lean) of Chapter 1 proves Foster's theorem under the hypothesis that this determinant is a unit, and the theorem above names that determinant.

## Removing several rows at once

The all-minors theorem removes a whole set `A` of rows instead of one. The module [`AllMinors`](../quantum-observable-universe/lean/ElectricalNetworks/AllMinors.lean) phrases the minor without deleting anything: it keeps the full vertex set, keeps the Laplacian row `rowLap c x = ∑_y c x y • (e_x − e_y)` at every `x ∉ A`, and replaces the row of each `a ∈ A` by a unit vector `e_{b a}`, for a chosen map `b : V → V`. The module docstring reads this as follows: when `b` is injective on `A`, the determinant `D` of these rows is, up to sign, the minor of the Laplacian with the rows `A` and the columns `b(A)` removed.

The combinatorics again consists of maps. Now `Leads A f` says that `f : V → V` fixes every vertex of `A` and that every vertex reaches `A` under iteration of `f`, and `root f x` is the vertex of `A` where `x` ends up.

> **Theorem (all-minors matrix-tree theorem).** For any `c : V → V → R` over a commutative ring, any finite set `A` of vertices and any `b : V → V`, the determinant of the rows `e_{b x}` for `x ∈ A` and `rowLap c x` for `x ∉ A` equals the sum, over the maps `f` with `Leads A f`, of `∏_{x ∉ A} c x (f x)` times the determinant of the rows `e_{root f (b x)}` for `x ∈ A` and `e_x` for `x ∉ A`.
> Lean: `AllMinors.det_rows`.

The second factor is where the signs live. Its rows outside `A` are unit vectors, so it reduces to a determinant on `A` alone (`D_block`, stated for any injection `ν`); the docstring reads it as the sign of the permutation `a ↦ root f (b a)` of `A` when that map is a permutation, and `0` otherwise. The docstring also reads the single-root theorem as the case `A = {r}`, where there is only one permutation.

The proof repeats the one-row argument with more bookkeeping. Multilinearity gives the sum over maps; a map that moves a vertex of `A` picks up a factor `0` from the unit-vector rows. A map with a cycle outside `A` contributes nothing (`D_not_leads`), by the same telescoping sum along the cycle. For a map that leads to `A`, the step rows `e_x − e_{f x}` have determinant `1` (`D_stepRow`), and every unit vector `e_v` can be written as a combination of step rows whose coefficients on `A` are those of `e_{root f v}`; this is `D_leads`, which moves each unit vector down its path to the root. Two pieces of general linear algebra support all this: row operations that add multiples of the rows outside `A` to the rows in `A` leave the determinant unchanged (`D_addRows`, `D_restrict`), and the determinant is multiplicative under composition of rows (`D_mul`).

## Counting spanning trees and grounding anywhere

The last module, [`SpanningTreeCount`](../quantum-observable-universe/lean/ElectricalNetworks/SpanningTreeCount.lean), specialises the theorem. Its first consequence is the version that names the theorem in most textbooks: give every edge of a finite simple graph `G` conductance `1` and the tree sum becomes a count.

> **Theorem (Kirchhoff's count).** Let `G` be a finite simple graph and `graphNet R G` its network over a commutative ring `R`, with conductance `1` on every edge and `0` elsewhere. For every vertex `r`, the determinant of the reduced Laplacian is the number of spanning trees `T ≤ G`, cast into `R`.
> Lean: `det_redLap_graphNet`.

The count is cast into `R`, so the theorem holds verbatim over `ℤ`, over a finite field, or over a polynomial ring, and reading it over `ℤ` gives the integer count itself. The same module records the abstract version of the right-hand side as the spanning-tree polynomial `treePoly`, the sum over spanning trees of the products of conductances. Because this polynomial makes no reference to the grounded vertex, the matrix-tree theorem immediately gives a statement that is not obvious from the matrices.

> **Theorem (invertibility does not depend on the ground).** For a network over a commutative ring and any vertex `r`, the determinant of `N.redLap r` is a unit exactly when the spanning-tree polynomial `N.treePoly` is a unit.
> Lean: `RNetwork.isUnit_redLap_iff`.

Foster's theorem from Chapter 1 asks for exactly this unit hypothesis at some ground. With the equivalence in hand it can be stated in terms of trees alone: if `treePoly` is a unit then, for any `r`, the grounded Green function built from the inverse of `N.redLap r` satisfies `∑_{x,y} c x y (G(x,x) + G(y,y) − G(x,y) − G(y,x)) = 2(|V| − 1)` (`RNetwork.foster_of_isUnit_treePoly`). The module does not connect this hypothesis to connectedness or positivity; its version holds in any commutative ring in which the polynomial happens to be invertible.

The module closes with a tool for explicit graphs rather than a theorem about all of them. Its docstring calls it an elimination certificate: it lets a concrete determinant be checked by triangular elimination without dividing by any entry.

> **Theorem (elimination certificate).** Let `V` be linearly ordered, `P` a matrix on the vertices `x ≠ r` that is upper triangular, and suppose `N.redLap r * P` is lower triangular with diagonal `d`, in the sense that its entries on and above the diagonal are `d x` on the diagonal and `0` above it. Then `det(N.redLap r) · ∏_x P x x = ∏_x d x`.
> Lean: `RNetwork.det_redLap_mul_prod`.

The proof is two applications of the determinant of a triangular matrix and one of multiplicativity, `det(L_r P) = det L_r · det P`, so a reader can read `P` as the record of the column operations of an elimination. Because the conclusion multiplies rather than divides, it stays inside the commutative ring, in keeping with the rest of the chapter.

## The modules of this chapter

[`MatrixTree`](../quantum-observable-universe/lean/ElectricalNetworks/MatrixTree.lean) proves the directed matrix-tree theorem for an arbitrary conductance function over a commutative ring, converts maps that lead to the root into spanning trees to obtain Kirchhoff's theorem, and identifies the tree sum with the determinant of the reduced Laplacian on which Foster's theorem in [`RingFoster`](../quantum-observable-universe/lean/ElectricalNetworks/RingFoster.lean) depends. [`AllMinors`](../quantum-observable-universe/lean/ElectricalNetworks/AllMinors.lean) removes a set of rows instead of one, expresses the result as a sum over maps that lead to that set weighted by the sign of a permutation, and supplies the block and row-operation lemmas for determinants of row families that the grove modules of the next chapter reuse. [`SpanningTreeCount`](../quantum-observable-universe/lean/ElectricalNetworks/SpanningTreeCount.lean) counts the spanning trees of a simple graph, shows that invertibility of the reduced Laplacian is a property of the spanning-tree polynomial and so of no particular ground, restates Foster's theorem under that hypothesis, and gives a division-free elimination certificate for explicit computations.
