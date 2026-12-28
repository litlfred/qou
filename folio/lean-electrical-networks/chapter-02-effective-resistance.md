# Chapter 2. Effective resistance and its monotonicity

*Draft for review. Part I of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Chapter 1 ended with a single number attached to two vertices of a network: the effective resistance `R(a, b)`, the voltage needed to push a unit current from `a` to `b`. It also ended with the tool that makes this number tractable, Thomson's principle, which says that the electrical current is the cheapest unit flow and so turns every flow anyone can write down into an upper bound. This chapter puts that tool to work. It first derives the two rules every student of circuits learns, that resistances in series add and that conductances in parallel add, and then proves one monotonicity theorem general enough to contain Rayleigh's law, the effect of embedding a network in a larger one, and the effect of shorting vertices together. It closes with a short algebraic module on transmissions in series, where the same arithmetic of reciprocals appears with one extra term and a warning about what Kron reduction does and does not prove. Doyle and Snell [doyle-snell1984, §1.4] and Lyons and Peres [lyons-peres2016, §2.4] are the textbook sources. In the network modules conductances lie in an ordered field, because each law there is a statement about reciprocals; the transmission module needs only an ordered commutative ring.

## The series law, read off a cut vertex

The series law is usually stated for a chain of resistors, but the library states it in the form that explains why it holds. Suppose a vertex `b` separates `a` from `d`: there is a set `A` of vertices containing `a` but neither `b` nor `d`, and every edge leaving `A` lands on `b`. Then every unit of current from `a` to `d` must pass through `b`, and the voltage drop from `a` to `d` is the drop to `b` plus the drop beyond it.

> **Theorem (series law at a cut vertex).** On a network with the Liouville property, if `b` separates `a` from `d` in the sense above, then `R(a, d) = R(a, b) + R(b, d)`.
> Lean: [`Network.effRes_series`](../quantum-observable-universe/lean/ElectricalNetworks/SeriesParallel.lean).

The textbook rule is then a corollary rather than a separate fact. The chain network has vertices `0, 1, …, n`, with a resistor of resistance `r i` between `i` and `i + 1` and nothing else, so each intermediate vertex cuts the chain in two.

> **Theorem (resistors in series).** For the chain built from a sequence `r` of resistances that are positive everywhere (only `r 0, …, r (n − 1)` enter), the effective resistance between its two ends is `Σ_{i<n} r i`.
> Lean: `Network.chain`, `Network.effRes_chain`.

Behind both statements sits a small lemma worth knowing on its own, because it is how a resistance is actually computed from a potential. On a network with the Liouville property, for `a ≠ b`, if `φ` equals `1` at `a` and `0` at `b` and is harmonic everywhere else, then the current that `φ` sends out of `a` is the reciprocal of `R(a, b)`, written `(R(a, b))⁻¹ = (Δφ)(a)` (`Network.one_div_effRes`). In words, a unit voltage drives a current equal to the conductance between the two vertices, which is Ohm's law for the whole network at once.

## The parallel law, by gluing

Where the series law cuts a network at a vertex, the parallel law glues networks at two. Take a finite family of networks `N i`, each with two marked terminals and an interior of its own, and identify all the first terminals with one another and all the second terminals with one another. Interior vertices of different branches stay apart, and between the two terminals the conductances of the branches add.

> **Definition (networks in parallel).** For a finite family of networks `N i` on `Bool ⊕ W i`, whose two `Bool` vertices are the terminals, `parallel N` is the network on `Bool ⊕ (Σ i, W i)` that shares the terminals, keeps each interior separate, and sums the direct terminal-to-terminal conductances.
> Lean: `Network.parallel`, with `Network.branch` placing each branch inside it.

The definition is chosen so that the Laplacian of the glued network can be read branch by branch: at a terminal the currents of the branches add (`parallel_lap_terminal`), and at an interior vertex only that vertex's own branch contributes (`parallel_lap_interior`). Gluing a nonempty family of connected branches gives a connected network (`parallel_connected`), so the uniqueness of Chapter 1 applies to the result. With these three facts the parallel law follows by putting a unit voltage across each branch and adding the currents.

> **Theorem (parallel law).** If every branch is connected and the family is nonempty, the reciprocal of the effective resistance between the two terminals of `parallel N` is the sum of the reciprocals of the branch resistances.
> Lean: `Network.effRes_parallel`.

The familiar rule for single resistors is the case where each branch is one resistor. A resistor of resistance `r` is the two-vertex network with conductance `r⁻¹` across it (`Network.resistor`), its resistance is indeed `r` when `r > 0` (`effRes_resistor`), and the parallel law then gives the reciprocal-sum rule (`effRes_bundle`). Applied repeatedly, the series and parallel laws compute the resistance of every network built from resistors by series and parallel composition.

## One monotonicity theorem for three moves

Rayleigh's monotonicity law says that raising any conductance can only lower any effective resistance. The library proves it directly from the unit current as `Network.rayleigh`, in the [`Kron`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean) module of Chapter 5. This chapter's module proves a more general statement, one that also covers two other operations used for exhausting infinite networks in Chapter 3: placing a network inside a larger one, and identifying vertices.

The general statement concerns a map of vertex sets `π : V → W`, a network `N` on `V`, and a network `N'` on `W`. The condition is that `N'` does not lose conductance along `π`: for distinct `u` and `v` in `W`, the total conductance of `N` between the fibres over `u` and over `v` is at most the conductance of `N'` between `u` and `v`.

> **Theorem (resistance decreases along maps of networks).** If both networks have the Liouville property, `V` is nonempty, and `π` does not lose conductance between fibres, then `R_{N'}(π a, π b) ≤ R_N(a, b)` for all `a` and `b`.
> Lean: [`Network.effRes_map_le`](../quantum-observable-universe/lean/ElectricalNetworks/Pushforward.lean).

The proof is a short story about flows. Take the unit current of `N` from `a` to `b`, push it forward along `π` by adding up what flows between each pair of fibres, and check that the result is an antisymmetric unit flow from `π a` to `π b`, supported on the edges of `N'`; support is where the no-loss hypothesis is used a second time. Current inside a single fibre cancels, because a flow is antisymmetric (`sum_sum_antisymm_eq_zero`). Thomson's principle in `N'` bounds `R_{N'}` by the energy of the pushed flow, and the energy of the pushed flow is at most the energy of the original by the Cauchy–Schwarz inequality in Sedrakyan's form, `(Σ θ_i)² / Σ c_i ≤ Σ θ_i² / c_i`, applied to each pair of fibres. The original energy is `R_N(a, b)`, which closes the chain of inequalities.

Three choices of `π` give three classical moves. With `π` the identity, the condition says that `N'` has at least the conductances of `N`, and the theorem recovers Rayleigh's law. With `π` injective, `N` sits inside the larger network `N'`, which is the embedding case the library states separately (`Network.effRes_embed_le`) and which drives the free exhaustion of an infinite network in Chapter 3. With `π` surjective and the inequality an equality, vertices with the same image are shorted together, which is the wired exhaustion step of the same chapter and the shorting move of Nash-Williams [nash-williams1959]. That one theorem serves all three is the reason the module exists: shorting and cutting, usually presented as separate consequences of Rayleigh's law [lyons-peres2016, §2.4], are here one inequality about pushing flows forward.

## Transmissions in series

The last module of the chapter, [`IncoherentTransmission`](../quantum-observable-universe/lean/ElectricalNetworks/IncoherentTransmission.lean), changes language from resistances to transmissions, numbers `T` between `0` and `1` that measure what fraction of an incoming wave gets through a scatterer, in the Landauer–Büttiker reading of a conductor [datta1995, ch. 2]. It is pure algebra over an ordered commutative ring, division-free: every quotient appears as the equation that clears it, and no physical constant enters.

The central object is the incoherent composite of two transmissions, the rule for two scatterers in series when phases are lost between them.

> **Definition (incoherent composite).** `T₁₂` is the incoherent series composite of `T₁` and `T₂` when `T₁₂ (T₁ + T₂ − T₁ T₂) = T₁ T₂`.
> Lean: `Transmission.IsIncoh`.

Clearing denominators hides the content, which is a reciprocal rule with a correction: for invertible transmissions the definition reads `1/T₁₂ = 1/T₁ + 1/T₂ − 1`. The library proves that for transmissions in `(0, 1]` (each lemma needs slightly less) the composite is positive and no larger than either factor (`incoh_pos`, `incoh_le_left`, `incoh_le_right`), the analogue of Rayleigh's law, and that the reflection ratios `ρ` defined by `ρ T = 1 − T` add exactly (`refl_add`). It also proves the negative statement that explains the correction term: the whole resistances `1/T` do **not** add (`whole_resistances_not_additive`), because the unit contact resistance would be counted twice.

That negative result is the reason the module is careful about what it claims. Kron series reduction, the subject of Chapter 5, adds whole resistances, so the additivity of reflection ratios cannot be read off a bare series network. The library shows what can be read off: if one places a single Sharvin contact of resistance `1` in series with each scatterer's four-terminal resistance `(1 − T_i)/T_i`, then Kron elimination of the internal nodes, which carry no current, does give the incoherent composite (`incoh_of_series_network`). A fully coupled voltage probe between two scatterers, also eliminated by Kron reduction (`kron_three`, `probe_kron`), gives the series conductance `T₁ T₂ / (T₁ + T₂)` instead, which is the incoherent composite with an extra scatterer of transmission `1/2` (`probe_eq_incoh_half`) and lies strictly below the composite of `T₁` and `T₂` (`probe_lt_incoh`). The premise that incoherent scatterers combine by adding reflection ratios is physics, and the module states it as such rather than deriving it.

Two consequences round the module off. A chain of `M` identical stages, each with reflection ratio `ρ ≥ 0`, has transmission `T_M` with `(1 + M ρ) T_M = 1`; this transmission is positive, at most `1`, decreases with each stage, and adding a stage is one more incoherent composite (`chain_pos`, `chain_le_one`, `chain_antitone`, `chain_succ_incoh`). On `N` parallel channels with transmissions in `[0, 1]`, the total lies in `[0, N]` (`channel_sum_bounds`). The six items of the paper's proposition on incoherent composition are collected as one conjunction, `incoherent_transmission_composition`, so that the paper can cite a single declaration.

## The modules of this chapter

[`SeriesParallel`](../quantum-observable-universe/lean/ElectricalNetworks/SeriesParallel.lean) proves the series law at a cut vertex, the chain and single-resistor cases, the gluing construction and the parallel law, all over an ordered field. [`Pushforward`](../quantum-observable-universe/lean/ElectricalNetworks/Pushforward.lean) proves the one monotonicity theorem for maps of networks and its embedding case, with Rayleigh's law (proved separately as `Network.rayleigh`) and shorting recovered as further readings of the same inequality. [`IncoherentTransmission`](../quantum-observable-universe/lean/ElectricalNetworks/IncoherentTransmission.lean) supplies the division-free algebra of transmissions in series and separates what Kron reduction proves from what physics assumes. Chapter 3 takes the monotonicity theorem to infinite networks, where it orders the wired resistances below the free ones.
