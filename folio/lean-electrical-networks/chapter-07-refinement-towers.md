# Chapter 7. Refinement towers

*Draft for review. Part II of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Chapter 5 showed how to make a network smaller without changing what it measures: Kron reduction eliminates interior vertices and replaces them by new conductances among the vertices that remain, and the effective resistance between any two kept vertices is unchanged. This chapter runs that operation backwards. A refinement adds vertices to a network so that eliminating them again returns the original network exactly, and a tower is an infinite sequence of such refinements. Because each level is the Kron reduction of the next, every effective resistance of the coarsest level survives unchanged at every finer level, and the Dirichlet energies of the levels form an inverse system with Kigami's trace property. No single textbook treats refinement in this form, and this chapter has no one source to follow: the organising principle, that refinement is Kron elimination run in reverse, is a best-practice choice of the library, and the chapter flags it as such. The individual ingredients have sources, which the modules cite: Kennelly's triangle-to-star identity [kennelly1899], the invariance of the response under Y–Δ moves [curtis-ingerman-morrow1998], and Kigami's trace property for energies on a limit of graphs [kigami2001, ch. 2]. Throughout, conductances lie in an ordered field `K`, since every step divides by a vertex degree.

## What it means for a refinement to be exact

The basic statement is about two finite networks, a coarse one `N` on `V` and a finer one `N'` on `W`, together with a nonempty set `S` of vertices of `W` that plays the part of the old vertices. The refinement is exact when Kron reduction of `N'` onto `S` gives back `N`, up to a bijection `e : V ≃ S` that matches conductances.

> **Theorem (a Kron-exact refinement keeps every old resistance).** Let `N'` be connected with the Liouville property, `S` a nonempty set of its vertices, and `e : V ≃ S` a bijection with `(kron N' S)(e x, e y) = c_N(x, y)` for all `x` and `y`. Then `R_{N'}(e a, e b) = R_N(a, b)` for all `a` and `b` in `V`.
> Lean: [`Network.effRes_refine`](../quantum-observable-universe/lean/ElectricalNetworks/RefinementTower.lean).

The proof has two steps, and the first is worth stating on its own. Kron reduction keeps the effective resistance between kept vertices (`kron_effRes`, from Chapter 5), so it remains to compare the reduced network with `N` through the bijection. That comparison is a general fact about relabelling: if a bijection `e` carries the conductances of `N` to those of `M`, then the Laplacian commutes with `e` (`lap_equiv`), `M` inherits the Liouville property from `N` (`liouville_equiv`), and `R_M(e a, e b) = R_N(a, b)` whenever `V` is nonempty and `N` is Liouville (`Network.effRes_equiv`). Neither step mentions how `N'` was built, which is why every refinement in this chapter reduces to checking a single identity of conductances.

A tower packages infinitely many refinements. The structure `KronTower` is a sequence of finite nonempty vertex types `V n` with a network `net n` on each, and the structure `KronTower.Exact` supplies the data that makes the sequence exact: each level is Liouville, level `n + 1` is connected, `S n` is a nonempty set of vertices of level `n + 1`, `e n : V n ≃ S n`, and Kron reduction of level `n + 1` onto `S n` gives level `n` through `e n`. Composing the bijections sends a vertex of level `0` to its image at level `n` (`Exact.ι`).

> **Theorem (effective resistance is constant up a tower).** For a Kron-exact tower and vertices `a`, `b` of level `0`, the effective resistance between `ι n a` and `ι n b` at level `n` equals the effective resistance between `a` and `b` at level `0`, for every `n`.
> Lean: `KronTower.effRes_tower`.

The proof is induction on `n`, applying `effRes_refine` once per level. Everything that follows in the chapter is the construction of particular exact towers, so that this theorem can be applied to them.

## Subdividing every edge

The simplest exact refinement works on any network. Write `Edge` for the ordered pairs `(x, y)` of distinct vertices with `c(x, y) > 0`, so each undirected edge appears twice. The series subdivision `subdiv` lives on `V ⊕ Edge`: for each such pair there is a midpoint joined to `x` and to `y` with conductance `c(x, y)` on each side, and the old edges are removed. Eliminating one midpoint, whose degree is `2c(x, y)` (`subdiv_degree`), contributes `c · c / (2c) = c/2` between `x` and `y`, and the two midpoints of the pair together restore `c(x, y)`.

> **Theorem (series subdivision is Kron-exact).** If `V` is nonempty, `N` is connected and has no self-loops, then the Kron reduction of `subdiv N` onto the old vertices is `N`, and consequently `R_{subdiv N}(a, b) = R_N(a, b)` for all old vertices `a` and `b`.
> Lean: [`Network.subdiv_exact`](../quantum-observable-universe/lean/ElectricalNetworks/SeriesSubdivision.lean), `Network.subdiv_effRes`.

The loop-free hypothesis is needed because Kron reduction puts zero on its diagonal by definition, so a self-loop of `N` could never be recovered. Connectedness passes to the subdivision (`subdiv_connected`), and the subdivision itself never has loops (`subdiv_loop`), so the step can be repeated. The module does exactly that: a `Level` is a finite, nonempty, connected, loop-free network, `Level.next` subdivides it, `Level.iter` repeats, `Level.tower` is the resulting `KronTower`, and `Level.towerExact` supplies its exactness data, with the old vertices at each level as `S n`. Combined with `effRes_tower`, this gives an infinite tower over any connected loop-free network on which no effective resistance between original vertices ever changes. No triangle appears in the hypotheses, so the step applies equally to networks whose faces are not triangles.

## Kennelly's split of one triangle

Series subdivision refines only the edges. To refine the faces of a triangulated network one puts a new vertex inside a triangle, and the tool that makes this exact is Kennelly's transformation of a triangle into a star [kennelly1899]. Given a triangle `abc` with conductances `x` on `ab`, `y` on `bc` and `z` on `ca`, set `s = xy + yz + zx`; the star has conductances `s/y` to `a`, `s/z` to `b` and `s/x` to `c`, each spoke reciprocal to the opposite side.

> **Theorem (Kennelly's identity).** If `x`, `y`, `z` are nonzero, `s = xy + yz + zx` and `s ≠ 0`, then `(s/y)(s/z) / (s/y + s/z + s/x) = x`.
> Lean: [`kennelly`](../quantum-observable-universe/lean/ElectricalNetworks/StellarRefinement.lean).

The left side is exactly what eliminating the centre of the star puts between `a` and `b`, by the star–mesh formula `kron_erase` of Chapter 5. The refinement step therefore reads: lower each old side by its share, add a centre `u` joined to the three corners with the Kennelly conductances, and let Kron reduction return the shares.

> **Theorem (one stellar step is undone by Kron reduction).** Let `N` be connected and Liouville, let `u` be a vertex joined only to three distinct other vertices `a`, `b`, `c`, with `c(u, a) = s/y`, `c(u, b) = s/z`, `c(u, c) = s/x` for positive `x`, `y`, `z`. Then eliminating `u` gives `c'(a, b) = c(a, b) + x`.
> Lean: `Network.stellar_exact`.

The statement is about one side; the other two sides follow by relabelling the triangle. The module's docstring notes that refining every triangle of a level at once needs a form of the elimination that removes many centres together, and leaves that to other work; the next module supplies it.

## Eliminating many vertices at once

A refinement of a whole triangulation adds one centre per triangle, and eliminating them one at a time would raise the question of order. The module [`StellarMany`](../quantum-observable-universe/lean/ElectricalNetworks/StellarMany.lean) avoids that question entirely, because the new centres are never adjacent to one another.

> **Theorem (simultaneous elimination of an independent set).** Let `N` be connected and Liouville, `S` a nonempty set of vertices, and suppose no two vertices off `S` are joined (`c(u, v) = 0` whenever `u, v ∉ S`) and every vertex off `S` has positive degree `d_u`. Then for distinct `a`, `b` in `S`, Kron reduction onto `S` gives `c'(a, b) = c(a, b) + Σ_{u ∉ S} c(a, u) c(u, b) / d_u`.
> Lean: `Network.kron_independent`.

The proof guesses the harmonic extension of a unit vector directly, `1` at `b`, `0` elsewhere on `S`, and `c(u, b)/d_u` at each eliminated `u`, and checks it by uniqueness; the star–mesh terms simply add because nothing couples them. Since the hypothesis `c(u, v) = 0` includes `u = v`, it rules out loops at eliminated vertices, and a variant, `kron_independent_loops`, allows them by asking only distinct eliminated vertices to be unjoined and using the degree that leaves out the loop. Two small lemmas specialise the formula to Kennelly stars: a centre carrying the star of a positive triangle `(x, y, z)` contributes exactly `x` to the side `ab` (`kennelly_share`), and contributes `0` to any pair of which one member is not a corner (`share_zero`).

> **Theorem (a whole stellar refinement is undone exactly).** Under the hypotheses of `kron_independent`, if `share u a b` is, for each new vertex `u` and distinct old `a`, `b`, the star–mesh term of `u` on the pair, then Kron reduction onto `S` gives `c'(a, b) = c(a, b) + Σ_{u ∉ S} share u a b`.
> Lean: `Network.stellar_refine_exact`.

This form leaves the shares abstract: it asks only that each new vertex's star–mesh term on each pair of old vertices be the declared share, which is what lets the next module choose the shares by a rule and apply the theorem to every triangle of a triangulation in one step.

## Every triangle at once

The module [`StellarAll`](../quantum-observable-universe/lean/ElectricalNetworks/StellarAll.lean) fixes a concrete rule, with equal shares on the three sides of each triangle. The data are a finite set `T` of triangles, given as ordered triples with three distinct corners (`Distinct3`), and a weight `w t > 0` for each. The share of a pair is `share(a, b) = Σ_{t ∋ a, b} w t`, summed over the triangles having both as corners, and the hypothesis is that `share(a, b) ≤ c(a, b)` for distinct `a`, `b`. The refined network `stellar` lives on `V ⊕ T`: each old conductance between distinct vertices is lowered to `c(a, b) − share(a, b)`, and each triangle gets a centre joined to its three corners with conductance `3 w t`. That is Kennelly's star of the equilateral triangle with conductance `w t` on each side, since `s/w = 3w`; the centre has degree `9 w t` (`stellar_degree`) and gives back `3w · 3w / 9w = w` on each side.

> **Theorem (one Kron reduction undoes the stellar refinement of every triangle).** If `V` is nonempty, `N` is connected and loop-free, every triangle of `T` has distinct corners, the weights are positive and the shares fit under the conductances, then the Kron reduction of `stellar N T w` onto the old vertices is `N`, and so every effective resistance between old vertices is unchanged.
> Lean: `Network.stellarAll_exact`, `Network.stellarAll_effRes`.

The proof is `kron_independent` with the centres as the eliminated set, after checking that the refined network is connected (`stellar_connected`). Connectedness needs a short argument: if an old side has given its whole conductance away, its two ends are still joined through the centre of a triangle containing that side. The general non-equilateral single-triangle step remains `stellar_exact`; this module trades that generality for a rule that applies to all triangles simultaneously.

## A share rule that can be iterated forever

To build an infinite tower one must refine the refined network again, and the hypothesis `share ≤ c` has to hold afresh at each level. The module [`StellarTower`](../quantum-observable-universe/lean/ElectricalNetworks/StellarTower.lean) chooses the weights so that this never needs to be re-proved. Let `triCount(a, b)` be the number of triangles of `T` on the side `ab`, let `sideW(a, b) = c(a, b) / (2 triCount(a, b))`, and let each triangle take

`wRule t = min` of `sideW` over its three sides,

that is, half the smallest per-triangle portion of its sides. If the sides of every triangle have positive conductance (`SidesPos`), these weights are positive (`wRule_pos`), and each side gives away at most half of what it had.

> **Theorem (each side gives away at most half).** For distinct `a` and `b`, `share(a, b) ≤ c(a, b)/2` under the weights `wRule`.
> Lean: `Network.share_le_half`, with `Network.fit` the weaker bound `share ≤ c` that `stellar` needs.

The refined triangulation `refineT` replaces each triangle `abc` with centre `u` by the three children `abu`, `bcu` and `cau`. Its triangles again have distinct corners (`refineT_distinct`), its sides again have positive conductance (`refine_sidesPos`), because each old side keeps at least half its conductance and each spoke `3 wRule t` is positive, and the refined network has no loops (`stellar_loop`). A `TriLevel` collects exactly these properties: a finite nonempty vertex type, a connected loop-free network, and a set of triangles with distinct corners and positive sides. `TriLevel.next` performs one Kennelly step on every triangle, `TriLevel.iter` repeats it, and `TriLevel.tower` with its exactness data `TriLevel.towerExact` is an infinite Kron-exact tower. By `effRes_tower`, every effective resistance of the original triangulated network is kept at every level of this stellar tower.

## Energy along a tower and its limit

The last part of [`RefinementTower`](../quantum-observable-universe/lean/ElectricalNetworks/RefinementTower.lean) turns from resistances to Dirichlet energies, and this is where a tower acquires a limit. The key identity says what Kron reduction does to energy.

> **Theorem (energy identity).** If `N` is connected and Liouville and `S` is nonempty, then for any function `g` on `S`, the Dirichlet energy of the Kron reduction at `g` equals the energy in `N` of the harmonic extension of `g`.
> Lean: `Network.kron_energy`.

Relabelling preserves energy (`Network.energy_equiv`), so in an exact tower the energy of a restriction `Exact.res n ψ`, the values of a level-`(n + 1)` function on the old vertices read back at level `n`, is the energy of the harmonic extension of those values (`Exact.energy_res_eq_hext`). The Dirichlet principle of Chapter 3 says that harmonic extension minimises energy, which gives the first half of the picture: restriction never raises energy (`Exact.energy_res_le`). The second half is the harmonic lift `Exact.lift`, which extends level-`n` data harmonically to level `n + 1`; it is a right inverse of restriction (`Exact.res_lift`) and keeps energy exactly (`Exact.energy_lift`).

These three facts are the axioms of a Dirichlet inverse system, the abstract structure `DirichletInverseSystem` of the companion module `MathlibExt.DirichletInverseSystem`, and `Exact.toDirichlet` exhibits every Kron-exact tower as one. Its limit then has Kigami's trace property [kigami2001, ch. 2].

> **Theorem (trace property of the limit of a Kron tower).** For level-`m` data `v`, every sequence `u k` of functions on the levels `m + k` with `u 0 = v` and each restricting to the previous has energy at least `E_m(v)` at every level; and the harmonic tower over `v` is such a compatible sequence, with energy exactly `E_m(v)` at every level.
> Lean: `KronTower.Exact.trace_property`.

Read as a statement about the limit, this says the limit energy restricted to level `m`, by minimising over compatible extensions, is the level-`m` energy itself, and the minimum is attained by harmonic lifting. The theorem is algebraic over the ordered field `K`; it makes no claim about a continuum limit space, only about the inverse system of finite levels.

## The modules of this chapter

[`RefinementTower`](../quantum-observable-universe/lean/ElectricalNetworks/RefinementTower.lean) proves that relabelling and Kron-exact refinement keep effective resistance, defines Kron-exact towers and proves that resistance is constant up them, and then shows that such a tower is a Dirichlet inverse system with the trace property. [`SeriesSubdivision`](../quantum-observable-universe/lean/ElectricalNetworks/SeriesSubdivision.lean) gives the edge-midpoint refinement of any connected loop-free network and its infinite tower. [`StellarRefinement`](../quantum-observable-universe/lean/ElectricalNetworks/StellarRefinement.lean) proves Kennelly's identity and the exactness of one stellar step, and [`StellarMany`](../quantum-observable-universe/lean/ElectricalNetworks/StellarMany.lean) eliminates an independent set of vertices at once, so that a whole stellar refinement is undone by one reduction. [`StellarAll`](../quantum-observable-universe/lean/ElectricalNetworks/StellarAll.lean) carries out the equilateral Kennelly step on every triangle simultaneously, and [`StellarTower`](../quantum-observable-universe/lean/ElectricalNetworks/StellarTower.lean) chooses the half-share rule that lets that step be iterated forever, producing the infinite stellar tower on which every original effective resistance is kept.
