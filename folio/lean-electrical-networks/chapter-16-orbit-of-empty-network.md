# Chapter 16. Response matrices and the orbit of the empty network

*Draft for review. Part IV of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

The electrical group of Chapter 15 was built from symplectic transvections, and its braid relation looks like a fact about matrices. Lam and Pylyavskyy [lam-pylyavskyy2015] show that it is a fact about networks. The space of boundary voltages and boundary currents carries a symplectic form, the two operations of Curtis, Ingerman and Morrow, adding a spike at a boundary vertex and adding an edge between neighbouring boundary vertices, are transvections for it, and so the nonnegative part of the electrical group acts on the response matrices of circular planar networks (their Theorem 4.3). This chapter proves that action, its infinitesimal version on polynomials in the entries of a symmetric matrix (Proposition 4.9 and Theorem 4.10), and then studies one orbit: the orbit of the response matrix `0` of the network without edges (Theorem 4.5, Lemma 4.8 and Corollary 4.7). Two statements of the source are corrected along the way, and the library says exactly where. Declaration names are relative to `MathlibExt.Electrical`; most of them live in `MathlibExt.Electrical.Response`.

## Boundary data and the response matrix

A network in [`ElectricalResponse`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalResponse.lean) has vertices `V`, edges `E` with two ends and a weight each, and an embedding of a boundary set `B` into `V`; loops and parallel edges are allowed. The Kirchhoff operator gives the current leaving each vertex, a potential is harmonic when no current leaves at interior vertices, and the behaviour is the set of pairs (boundary voltages, boundary currents) of harmonic potentials.

> **Definition (behaviour and response matrix).** For a network `N` with weights in a commutative ring `K`, `N.behaviour` is the set of `(u ∘ bd, (K(N) u) ∘ bd)` over harmonic potentials `u`, and `L` is a response matrix of `N` when `N.behaviour` equals the graph `{(v, Lv)}` of `L`.
> Lean: `Response.Net`, `Response.Net.Harmonic`, `Response.Net.behaviour`, `Response.Net.HasResponse`.

A network has at most one response matrix (`Net.HasResponse.unique`). Given a linear harmonic extension of boundary voltages for which harmonic potentials with zero boundary voltage carry zero boundary current, the response matrix is the boundary restriction of the Kirchhoff operator applied to the extension (`Net.hasResponse_schur`); the docstring identifies it with the Schur complement when the interior block is invertible. Existence needs order and positivity.

> **Theorem (every network with nonnegative weights has a response matrix).** Let `K` be an ordered commutative ring in which every positive element is a unit, and `N` a network with finitely many vertices and edges and nonnegative weights. Then `N` has a response matrix, and its diagonal entries are nonnegative.
> Lean: `Response.Net.exists_hasResponse`, `Response.Net.HasResponse.diag_nonneg`.

The interior block need not be invertible: a potential that at every vertex is zero or has no current leaving has no current at all (`Net.kirchhoff_eq_zero`, proved from the energy identity `Net.sum_mul_kirchhoff`), so by the docstring's reading a component without boundary vertices carries no current. The diagonal entries are nonnegative because each is the energy of a potential.

## The two operations as transvections

The pairs of boundary data form the module `(B → K) × (B → K)` with the alternating form `stateForm`, `(v, c) · (v', c') = v · c' − c · v'` (`stateForm_isAlt`). A boundary spike at `k` of resistance `t` acts as `spikeOp k t`, moving the voltage at `k` by `t` times the current there, and a boundary edge between `k` and `k'` of conductance `t` acts as `edgeOp k k' t`, adding the current that the edge carries. For the boundary `{0, …, n}` the `2n + 1` vectors `(δ₀, 0), (0, δ₀ − δ₁), (δ₁, 0), …, (δₙ, 0)` form a path (`isPath_statePath`).

> **Theorem (the operations are the one-parameter groups of the path).** For the path `statePath` on the boundary `{0, …, n}`, the exponential `uᵢ(t)` of Chapter 15 equals `vOp i t`: a spike at boundary vertex `i/2` for even `i`, and an edge between `i/2` and `i/2 + 1` for odd `i`.
> Lean: `Response.expGen_statePath`.

Indices start at `0`, so even and odd are exchanged with respect to the source. The operations do to a network what they do to its boundary data: adding an edge changes the behaviour by `edgeOp` (`Net.behaviour_edge`), and adding a spike of weight `s` with `st = 1` changes it by `spikeOp k t` (`Net.behaviour_spike`). On response matrices this is formula (1) of the source: the graph of `L` is sent to the graph of `spikeResponse L k t r`, where `r (1 + t L_kk) = 1`, and of `edgeResponse L k k' t` (`graph_spike`, `graph_edge`), with entry formulas `x_ij ↦ x_ij − t x_ik x_kj r` and `x_ij ↦ x_ij + (δ_ik − δ_ik')(δ_jk − δ_jk') t` (`spikeResponse_entry`, `edgeResponse_entry`). Combining these with the comparison of two paths from Chapter 15 gives the algebraic half of Theorem 4.3: if a set `P` of matrices is closed under every `vᵢ(t)` with `t ≥ 0`, the nonnegative part of the group generated by any path of `m ≤ 2n + 1` vectors with a left end acts on `P` with `uᵢ(t)` acting as `vᵢ(t)` (`Response.exists_mulAction`).

## Circular planar networks

The geometric half is in [`ElectricalPlanar`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalPlanar.lean). A network is circular planar when it can be drawn in a disk with the boundary vertices in order on the circle. The library draws in the closed upper half plane `ℝ × ℝ` instead, with boundary vertex `k` at `(k, 0)`, whatever the ring `K` of weights.

> **Definition (drawings and the set P(n + 1)).** A `Drawing` of `N` places vertices injectively, boundary vertex `k` at `(k, 0)` and interior vertices strictly above the axis, and draws each edge as an arc in `ℝ × ℝ` whose interior lies strictly above the axis, misses every vertex, and meets no other arc. `planarResponse K n` is the set of response matrices of finite networks with `n + 1` boundary vertices, positive weights and some drawing.
> Lean: `Response.Drawing`, `Response.planarResponse`.

Adding a spike or an edge between neighbouring boundary vertices keeps a drawing: push the old drawing up by a continuous function of the first coordinate that peaks at the right place, and draw the new edge in the strip that has become free (`Drawing.addSpike`, `Drawing.addEdge`). With the spike formula, which needs `1 + t L_kk` to be invertible and so uses the nonnegative diagonal, this shows that `P(n + 1)` is closed under every `vᵢ(t)`, `t ≥ 0` (`planarResponse_vOp`).

> **Theorem (Lam–Pylyavskyy, Theorem 4.3).** Let `K` be an ordered commutative ring in which positive elements are units, `m ≤ 2n + 1`, and `x` a path of `m` vectors with a left end for an alternating form. The nonnegative part of the group generated by the `uᵢ(a)` acts on `planarResponse K n`, and `uᵢ(t)` acts as `vᵢ(t)`.
> Lean: `Response.theorem_4_3`.

The source has `m = 2n` and the group inside `Sp(2n)`; here any path with a left end may be used, because the proof sends the group to the operators on boundary data through the homomorphism of Chapter 15 (`Cells.exists_unique_hom`), which exists for every path with a left end.

## The infinitesimal action and its stabilizer

The Lie algebra acts too, by derivations on polynomials in the entries `x_pq = x_qp` of a symmetric `N × N` matrix. In [`ElectricalLieAction`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieAction.lean) a vector `v = (u, w)` gives the derivation `x_pq ↦ ℓ_p ℓ_q` with `ℓ_p = u_p + Σ_a w_a x_ap` (`quadDer`), and the brackets of these derivations are governed by the standard symplectic form (`lie_quadDer`). Along a path of vectors `(0, δ₀), (δ₀ − δ₁, 0), (0, δ₁), …` this gives a Lie homomorphism `action` from the electrical Lie algebra `ElectricalLie k m`, `m ≤ 2N`, with explicit formulas for the generators (`action_gen_even`, `action_gen_odd`).

> **Theorem (Lam–Pylyavskyy, Proposition 4.9).** Over any commutative ring `k`, there is exactly one Lie homomorphism from `ElectricalLie k (2n)` to the derivations of the polynomials in the entries of a symmetric matrix of size `n + 1` in which the generator with index `2a` sends `x_pq` to `−x_ap x_aq` and the generator with index `2a + 1` sends it to `(δ_pa − δ_p,a+1)(δ_qa − δ_q,a+1)`.
> Lean: `proposition_4_9`.

The bracket of the two generators with indices `2a + 1` and `2a` sends `x_pq` to `−(u_p x_aq + x_ap u_q)` with `u = δ_a − δ_{a+1}` (`action_lie`). The docstring records that this is formula (6) of the source corrected, where the source prints `x_{i+1,p}` in place of one `x_{ip}`.

The module [`ElectricalLieStabilizer`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieStabilizer.lean) takes the elements whose derivation vanishes at the zero matrix on every variable; they form a Lie subalgebra (`stabilizer`), since such derivations vanish at zero on all polynomials (`constantCoeff_der`). Theorem 4.10 of the source lists generators for it, and the library shows that the list as printed is too small and that the list its proof uses is right.

> **Theorem (Theorem 4.10, corrected).** Let `m ≤ 2N`. If `2` is a unit in `k`, the stabilizer is generated by the generators with even index and the brackets of all pairs of consecutive generators. If `k` is nontrivial and `m ≥ 3`, the generators with even index together with only the brackets of the pairs `2a, 2a + 1` do not generate it.
> Lean: `lieSpan_eq_stabilizer`, `printed_ne_stabilizer`, `lie_one_two_notMem`.

The witness is the bracket of the generators with indices `1` and `2`, written `[e₂, e₃]` in the source's numbering, which lies in the stabilizer but not in the subalgebra generated by the printed elements. The hypothesis on `2` is needed only for the positive half; the counterexample holds over every nontrivial commutative ring.

## The orbit of the empty network

The network on `n + 1` boundary vertices with no edges is drawable and has response matrix `0` (`emptyNet`, `zero_mem_planarResponse`), so it gives a point `L₀ = emptyResponse K n` of `P(n + 1)`. The module [`ElectricalOrbit`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalOrbit.lean) fixes an action in which each `uᵢ(t)` acts as `vᵢ(t)` (`IsElectricalAction`; Theorem 4.3 provides one), puts `Θ(g) = g L₀`, and looks at the images `Θ(E(w))` of the cells `E(w)` of Chapter 15 (`orbitCell`). The graph of `L₀` is the span of the boundary-voltage vectors (`graph_zero`), and on the empty network a spike of resistance `a` at the end of a boundary edge of conductance `b` gives an edge of conductance `b/(1 + ab)` (`graph_zero_series`).

> **Theorem (Lam–Pylyavskyy, Theorem 4.5).** Let `K` be an ordered commutative ring in which positive elements are units, `x` a path of `2n` vectors with a left end, and `act` an action in which `uᵢ(t)` acts as `vᵢ(t)`. Then `Θ` is injective on `E(w)` exactly when `w` is efficient; the images of the cells of two different efficient permutations are disjoint; and if `w` is not efficient, there is exactly one efficient `v` with `Θ(E(w)) = Θ(E(v))`.
> Lean: `Response.theorem_4_5`.

Efficient permutations of `2n + 1` letters are defined in `EfficientPerm` and treated in Chapter 17, which also holds the injectivity results on words that this proof calls (`map_evalWord_injective`, `eq_of_map_evalWord_eq` in `ElectricalEfficient`). The docstring notes a small correction to the source's proof: the step written there as `u_{i±1}(a) uᵢ(b) L₀ = uᵢ(1/a + b) L₀` has parameter `1/(a + 1/b)` on the right (`graph_zero_series`), with the same range, so the argument is unaffected.

The stabilizer of `L₀` is also described. A spike added to the empty network changes nothing, because no current flows at the boundary (`graph_zero_spike`), so the operations with even index fix `L₀`; Lemma 4.8 says that they generate everything that does.

> **Theorem (Lam–Pylyavskyy, Lemma 4.8).** For `m ≤ 2n + 1` and an action in which `uᵢ(t)` acts as `vᵢ(t)`, an element `g` of the nonnegative part fixes `L₀` if and only if `g` lies in the monoid generated by the `uᵢ(a)`, `a ≥ 0`, with `i` even, the ones that adjoin a boundary spike.
> Lean: `Response.lemma_4_8`.

Unlike Theorem 4.5, this statement needs neither the left end nor the invertibility of positive elements; it uses only that the action realises the operations `vᵢ(t)`, and it holds for any number `m ≤ 2n + 1` of generators.

## Density of the orbit

Corollary 4.7 of the source says that every response matrix of a circular planar network is a limit of elements of the orbit of `L₀`. The module [`OrbitDensity`](../quantum-observable-universe/lean/ElectricalNetworks/OrbitDensity.lean) proves it without the theorem of de Verdière, Gitler and Vertigan that the source uses, and without a topology: closeness is `Near ε L M`, every entry of `M − L` smaller than `ε` in absolute value.

> **Theorem (the orbit is dense).** Let `K` be an ordered commutative ring in which positive elements are units, `act` an action of the nonnegative part for a family `x` of `2n` vectors (no path or left-end hypothesis is needed) in which `uᵢ(t)` acts as `vᵢ(t)`, and `N` a network with a drawing, positive weights and response matrix `L`, which moreover satisfies `IsNoncrossing`. Then for every `ε > 0` some `g` has `Near ε L (g L₀)`.
> Lean: `Response.exists_near_orbit`.

The hypothesis `IsNoncrossing N`, from `ForestExpansion` (Chapter 10 in the reading order), says that the edge sets of the network do not join interlaced pairs of boundary vertices, and it is assumed separately from the drawing; the library does not derive it from planarity here. The proof has two parts. The layered word of positive operations takes the graph of `L` to the graph of an element of the orbit (`exists_word_of_network`), because, in the words of the module docstring, the functionals `lev` that recognise the big cell of Chapter 17 have the signs of the big cell on the vector of the network (`NetworkVector`, Chapter 10), since they are nonnegative on good vectors (`nonnegOn_slev`). Each operation with a small enough positive parameter moves a matrix of `P(n + 1)` by less than `ε` in every entry (`exists_near`), so the words with all parameters small stay near `L` (`exists_near_of_words`).

## The modules of this chapter

[`ElectricalResponse`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalResponse.lean) defines networks with a boundary, their behaviour and response matrix, proves existence for nonnegative weights, identifies spikes and edges with the transvections of the boundary path, and gives the algebraic half of Theorem 4.3. [`ElectricalPlanar`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalPlanar.lean) defines drawings in the upper half plane and completes Theorem 4.3 for circular planar networks. [`ElectricalLieAction`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieAction.lean) proves Proposition 4.9 over any commutative ring and corrects formula (6), and [`ElectricalLieStabilizer`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalLieStabilizer.lean) proves the corrected Theorem 4.10 when `2` is a unit and refutes the printed one. [`ElectricalOrbit`](../quantum-observable-universe/lean/ElectricalNetworks/ElectricalOrbit.lean) proves Theorem 4.5 and Lemma 4.8 for the orbit of the empty network, and [`OrbitDensity`](../quantum-observable-universe/lean/ElectricalNetworks/OrbitDensity.lean) proves the density of that orbit for noncrossing networks with a drawing, using the cells and the big cell that Chapter 17 constructs.
