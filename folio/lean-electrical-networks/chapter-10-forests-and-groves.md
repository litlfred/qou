# Chapter 10. Forests, groves and boundary partitions

*Draft for review. Part III of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

A network with marked boundary vertices, called nodes, carries more combinatorics than its spanning trees. A spanning forest in which every tree contains a node is a *grove*, and each grove partitions the nodes according to which of them share a tree. Kenyon and Wilson [kenyon-wilson2011] showed that for a network drawn in a disc the weighted count of groves with a given partition, divided by a suitable normalising count, is a polynomial with integer coefficients in the response matrix, or in the effective resistances between the nodes. The chapter follows that theorem through three modules, which rest on the all-minors theorem of Chapter 9; they hold over any commutative ring, except the final form for connected networks, which is over an ordered field. A second line of four modules, which cite no source, encodes partitions of the vertices as vectors in an exterior algebra, using machinery from modules placed in Part IV, and proves a positivity statement about the single vector this attaches to a network.

## Groves and the minors that count them

The module [`Groves`](../quantum-observable-universe/lean/ElectricalNetworks/Groves.lean) works with a network over a commutative ring and an embedding `ν : ι ↪ V` of a finite set of nodes. The weight of a graph on `V` is the product of the conductances of its edges, so a graph that uses a missing edge has weight `0`.

> **Definition (grove, node partition, grove sum).** A *grove* is a graph on `V` that is acyclic and in which every vertex is joined to some node (`IsGrove`). Its *node partition* identifies `i` and `j` when `ν i` and `ν j` lie in the same tree (`nodePart`). For a partition `σ` of the nodes, `grove N ν σ` is the sum of the weights of the groves whose node partition is `σ`.
> Lean: [`AllMinors.IsGrove`, `AllMinors.nodePart`, `AllMinors.grove`](../quantum-observable-universe/lean/ElectricalNetworks/Groves.lean).

The bridge to determinants is that a map leading every vertex to a set `A`, the object counted by the all-minors theorem, is the same thing as a forest with exactly one vertex of `A` in each tree (`forest_isAcyclic`, `forest_injective`, `exists_forest_eq`). When `A` is the image of a set `α` of nodes that meets every block of `σ` exactly once, a condition called `Transversal σ α`, the weighted sum over the maps that lead to `A` with node partition `σ` is `grove N ν σ` (`sum_leads_eq_grove`). Feeding this into the all-minors theorem gives the main result of the module.

> **Theorem (minors of the Laplacian as signed grove sums).** For a set `α` of nodes and a map `β` of nodes, let `minorRow N ν α β` be the rows of the Laplacian at the vertices outside `ν(α)`, with the row at `ν a`, for `a ∈ α`, replaced by the unit vector at `ν (β a)`. Then `D (minorRow N ν α β) = ∑_σ sgn σ α β · grove N ν σ`, where `sgn σ α β` is an integer depending only on `σ`, `α` and `β`.
> Lean: `AllMinors.minor_eq_sum_grove`.

The integer `sgn σ α β` is `0` unless `α` is a transversal of `σ`, and otherwise it is the determinant of the map that sends each `a ∈ α` to the point of `α` in the block of `β a`, which the docstring reads as the sign of a permutation or `0`. The theorem holds over any commutative ring; a typeclass, `DecidablePartitions`, makes the sum over partitions finite.

## Telling noncrossing partitions apart

The nodes are now `Fin n`, read in their natural order around a circle. A partition is *noncrossing* if whenever `a < b < c < d`, `a` is joined to `c` and `b` to `d`, then all four lie in one block (`AllMinors.Noncrossing`). Each minor of the previous section is a combination of many grove sums, and the question answered by [`NoncrossingMinors`](../quantum-observable-universe/lean/ElectricalNetworks/NoncrossingMinors.lean) is whether suitable combinations of minors isolate one grove sum at a time.

The module answers it by choosing a minor adapted to each noncrossing partition `σ`: `α` is the set of least elements of the blocks (`mins σ`), and `β` sends each node to the greatest element of its block (`blockMax σ`). With these choices the partition `σ` itself enters with sign `1` (`sgn_self`). A noncrossing partition is determined by its block minima and block maxima (`ext_of_min_max`), and any other noncrossing partition that enters this minor with nonzero sign has strictly larger total width, the sum over blocks of maximum minus minimum (`width_lt`). The sign matrix is therefore unitriangular for the order by width, and inverting it over the integers gives the following.

> **Theorem (separation over the integers).** For a noncrossing partition `σ` of `Fin n` there is an integer combination `k` of pairs `(α, β)` such that, for every noncrossing `τ`, `∑_p k p · sgn τ p.1 p.2` is `1` when `τ = σ` and `0` otherwise. Only pairs with `#α` equal to the number of blocks of `σ` occur.
> Lean: `AllMinors.exists_separating`.

The combination `k` is built by well-founded induction on width, and it depends only on `σ` and `n`, never on a network. That independence is what allows the polynomials of the next section to be universal.

## Grove ratios are integer polynomials

The geometric hypothesis of Kenyon and Wilson is that the network is drawn in a disc with its nodes in order on the boundary. The library keeps only the consequence it uses, a condition on paths that the docstring says such a network satisfies.

> **Definition (nodes in planar position).** `NodesPlanar N ν` holds when, for all `a < b < c < d`, every walk from `ν a` to `ν c` and every walk from `ν b` to `ν d` in the graph of edges of nonzero conductance share a vertex.
> Lean: [`AllMinors.NodesPlanar`](../quantum-observable-universe/lean/ElectricalNetworks/KenyonWilson.lean).

Under this hypothesis a grove of nonzero weight with a crossing node partition would contain two disjoint paths between interlaced nodes, so crossing partitions have grove sum `0` (`grove_eq_zero`). Combining this with the separating combination of the previous section, each noncrossing grove sum is an integer combination of minors (`grove_eq_sum_minor`). It remains to write each minor in terms of boundary data. With `h i` a potential that is `1` at node `i`, `0` at the other nodes and harmonic in the interior, and `L i j = −(Δ h i)(ν j)` for `i ≠ j`, every minor is the grove sum of the all-singletons partition times a determinant in the `L i j` (`minor_response`). Similarly, with `u i j` a potential driving a unit current from `ν i` to `ν j` and `r i j` half its voltage drop, every minor with at least one removed row is the spanning-tree sum times a determinant in the `r i j` (`minor_resistance`), provided `2` is not a zero divisor. The two general theorems follow.

> **Theorem (Kenyon–Wilson, Theorem 1.1, over a commutative ring).** Let `σ` be a noncrossing partition of `Fin n`. There is a homogeneous polynomial `P` with integer coefficients, of degree `n − #blocks(σ)`, such that for every network over a commutative ring with `NodesPlanar` and every family `h`, `L` as above, `grove σ = grove (1|2|⋯|n) · P(L)`. If moreover `0 < n`, there is a homogeneous integer polynomial `Q` of degree `#blocks(σ) − 1` such that, whenever `2x = 0` forces `x = 0` in the ring and `u`, `r` are as above, `grove σ = grove (12⋯n) · Q(r)`.
> Lean: `AllMinors.grove_response`, `AllMinors.grove_resistance`.

The partition `1|2|⋯|n` is the bottom element of the lattice of partitions, written `⊥` in Lean, and `12⋯n` is the top element `⊤`, whose groves are the spanning trees. The theorems assume the potentials `h` and `u` exist rather than constructing them, which is why they need no order. The docstring states that the proof is not the one of the source: it passes through minors and the separating combination instead.

The classical reading needs the two normalising sums to be nonzero, so that the products become quotients. Over an ordered field this holds for a connected network: some map leads every vertex to any given nonempty set along edges of positive conductance (`exists_leads_pos`), and so the grove sums of `⊥` and `⊤` are positive when `0 < n` (`grove_pos`). The boundary data are then the ones built in Chapter 5 and Chapter 1.

> **Theorem (Kenyon–Wilson, Theorem 1.1, for connected networks).** Let `0 < n` and `σ` noncrossing. There are homogeneous integer polynomials `P` of degree `n − #blocks(σ)` and `Q` of degree `#blocks(σ) − 1`, depending only on `σ`, such that for every connected network over an ordered field with `NodesPlanar`, `grove σ / grove ⊥` is `P` evaluated at the Kron-reduced conductances between the nodes, and `grove σ / grove ⊤` is `Q` evaluated at half the effective resistances between the nodes.
> Lean: `AllMinors.kenyon_wilson_response`, `AllMinors.kenyon_wilson_resistance`.

The response half also takes the hypothesis that the set of nodes is nonempty, which the Kron reduction of [`Kron`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean) requires. Over an ordered field every grove has nonnegative weight (`weight_nonneg`), and the module docstring reads the quotient of grove sums there as a quotient of probabilities; the Lean statements themselves are identities between quotients of sums.

## Partitions as vectors in an exterior algebra

The second line of the chapter changes representation. The state space of a network on `V` pairs a voltage and a current at every vertex, and the modules placed in Part IV, [`ElectricalLevels`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLevels.lean) and [`ElectricalBigCell`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalBigCell.lean) among them, work in its exterior algebra. The module [`ForestVectors`](../quantum-observable-universe/lean/ElectricalNetworks/ForestVectors.lean) attaches an operator to each pair of vertices.

> **Definition (the operator of an edge).** For vertices `a` and `b`, `D a b` is the operator `x ↦ c_{ab} ∧ ((v_a − v_b) ⌋ x)` on the exterior algebra of the state space, where `c_{ab}` is the unit current from `a` to `b` and `v_a − v_b` is the voltage-difference form. The module docstring reads an edge of conductance `t` between `a` and `b` as acting by `1 + t D a b`, which is how `ForestExpansion` later builds the edge product.
> Lean: [`Response.D`](../quantum-observable-universe/lean/ElectricalNetworks/ForestVectors.lean).

These operators commute (`D_commute`) and `D a b = D b a` (`D_symm`). Each `z` defines an equivalence relation `Kill z`, relating `a` and `b` when `z` is killed both by contraction with `v_a − v_b` and by multiplication with the current from `a` to `b`; the vector `D a b z` relates `a` and `b` (`kill_D`) and depends only on their `Kill z` classes (`Kill.D_congr`). An idempotent map `f` of the vertices, read as a choice of representative for each class of a partition, gives the operator `can f l`, the product over `x` in a list `l` of `D x (f x)` when `f x ≠ x`.

> **Theorem (joining two classes).** If `f b = b`, `f c = c`, `b ≠ c`, and `l` is a list without repetition containing `b`, then `D b c * can f l = can (join f b c) l`, where `join f b c` sends the class of `b` to `c`.
> Lean: `Response.can_join`.

In the module's reading, applied to the product of the unit voltages of all vertices, `can f` produces the vector of the partition with representatives `f`. The theorem says that an edge between two classes merges them, while an edge inside one class gives `0` (`kill_can`, `Kill.D_eq_zero`).

## Noncrossing partitions lie in the cone of the orbit

On the boundary `Fin (n + 1)` there is a distinguished vector, `base`, the product of the unit voltages, which represents the empty network. The positivity notion of [`NoncrossingVectors`](../quantum-observable-universe/lean/ElectricalNetworks/NoncrossingVectors.lean) is defined from it and from the operations `vᵢ(t)` of the electrical group, the transvections `trans (av i) (Yf i) t` for `i < 2n + 1`.

> **Definition (good vector).** `Good x` holds when every linear functional that is nonnegative on all vectors `g(base)`, for `g` a product of operations `vᵢ(t)` with `t ≥ 0`, is also nonnegative on `x`.
> Lean: [`Response.Good`](../quantum-observable-universe/lean/ElectricalNetworks/NoncrossingVectors.lean).

Good vectors are closed under addition and nonnegative scaling (`Good.add`, `Good.smul`), and `base` is good. The derivations of the odd-indexed operations are the edge operators between consecutive boundary vertices (`der_edge`), and those of the even-indexed ones are spikes at single vertices (`der_spike`). If positive elements of the ordered ring are units, applying the derivation of any `vᵢ` to a good vector gives a good vector (`Good.der`): the functional applied to `vᵢ(t)x = x + t·(der x)` is nonnegative for every `t > 0`, and an affine function of `t` that stays nonnegative must have nonnegative slope (`nonneg_of_affine`).

> **Theorem (noncrossing partition vectors are good).** Over an ordered commutative ring in which positive elements are units, for an idempotent map `f` of `Fin (n + 1)` whose partition is noncrossing, and `l` a list of all boundary vertices without repetition, `can f l (base)` is good.
> Lean: `Response.good_can`.

As the module docstring sketches it, the proof is an induction on the total spread of the blocks. Take the least element `a` of a block and its nearest partner `b`: if `b = a + 1` the vector arises by one edge from the partition with `a` isolated (`exists_detach`), and otherwise `a + 1` is a singleton and the vector arises by an edge and a spike (`spike_edge`). Both moves preserve noncrossing and reduce the spread (`spread_lt`).

## The forest expansion and the vector of a network

The last two modules apply this to a whole network. They use the networks `Net` of [`ElectricalResponse`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalResponse.lean), with boundary `Fin (n + 1)`, edges with two ends, weights, and a response matrix described by its graph. The module [`ForestExpansion`](../quantum-observable-universe/lean/ElectricalNetworks/ForestExpansion.lean) expands the product of the operators `1 + w(e) D e` over the edges (`edges`) into a sum over sets of edges, each contributing the vector of the partition it induces. The interior vertices are then eliminated by contraction, with the current of each vertex joined to the boundary and the voltage of each vertex that is not (`IsElim`, `red`). A partition that joins every such vertex to the boundary is eliminated to its boundary partition vector (`red_can`); one with a class away from the boundary is eliminated to zero (`red_can_eq_zero`).

> **Theorem (the forest expansion is good, and the empty network has a positive coefficient).** Suppose positive elements are units, the elimination data are valid, and no set of edges joins interlaced pairs of boundary vertices (`IsNoncrossing`). For a list of edges attached to the boundary with nonnegative weights and for the vector of any partition of a set of edges, the product of the edge operators applied to that vector, then eliminated, is good. With positive weights, a partition that fixes the boundary vertices, and the bookkeeping conditions of the statement, it is a positive multiple of `base` plus a good vector.
> Lean: `Response.good_red`, `Response.big_red`.

The second property is called `Big`. Following the strategy stated in its docstring, the proof adds the edges one at a time, skipping those that would join two classes that both contain boundary vertices, so that one term ends with every attached vertex joined to exactly one boundary vertex and eliminates to `base` itself.

The module [`NetworkVector`](../quantum-observable-universe/lean/ElectricalNetworks/NetworkVector.lean) assembles these into one vector. Starting from the product of the unit voltages of all vertices, it applies the edges attached to the boundary and eliminates the interior. It also shows that the vector represents the response matrix in the exterior algebra, in the sense of `Rep` from [`ElectricalPeel`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalPeel.lean): it lies in the `(n + 1)`-st power of the graph of `L` and is annihilated by every element of that graph. Annihilation is tracked edge by edge (`ι_mul_edges`, `flow_eq_kirchhoff`), and the degree comes from `exists_eq_wedge_mul`.

> **Theorem (the vector of a network).** Let `N` be a network with finitely many vertices and edges over an ordered commutative ring in which positive elements are units, with all weights positive, `IsNoncrossing N`, and response matrix `L`. There is a vector `x` that represents the graph of `L` in degree `n + 1` and is a positive multiple of `base` plus a good vector.
> Lean: `Response.exists_vector_of_network`.

The module closes with `isLevel_graph`: over any commutative ring, the graph of a response matrix is isotropic for the form `p.1 · q.2 − p.2 · q.1` and contains the constant voltages. The module [`OrbitDensity`](../quantum-observable-universe/lean/ElectricalNetworks/OrbitDensity.lean), placed in Part IV, imports this one and uses both `exists_vector_of_network` and `isLevel_graph`.

## The modules of this chapter

[`Groves`](../quantum-observable-universe/lean/ElectricalNetworks/Groves.lean) defines groves and their node partitions, identifies forests rooted in a set with the maps of the all-minors theorem, and writes every minor of the Laplacian as a signed sum of grove sums over a commutative ring. [`NoncrossingMinors`](../quantum-observable-universe/lean/ElectricalNetworks/NoncrossingMinors.lean) shows that the sign matrix is unitriangular on noncrossing partitions, ordered by width, and so isolates each noncrossing grove sum by an integer combination of minors. [`KenyonWilson`](../quantum-observable-universe/lean/ElectricalNetworks/KenyonWilson.lean) proves Theorem 1.1 of Kenyon–Wilson in both halves, first over a commutative ring with the boundary data as hypotheses and then for connected networks over an ordered field. [`ForestVectors`](../quantum-observable-universe/lean/ElectricalNetworks/ForestVectors.lean) encodes partitions of the vertices as vectors in the exterior algebra of voltages and currents, [`NoncrossingVectors`](../quantum-observable-universe/lean/ElectricalNetworks/NoncrossingVectors.lean) proves that noncrossing boundary partitions give good vectors, [`ForestExpansion`](../quantum-observable-universe/lean/ElectricalNetworks/ForestExpansion.lean) expands a network's edge product into partition vectors and eliminates its interior, and [`NetworkVector`](../quantum-observable-universe/lean/ElectricalNetworks/NetworkVector.lean) combines them into a single vector that represents the response matrix and is a positive multiple of the empty network plus a good vector.
