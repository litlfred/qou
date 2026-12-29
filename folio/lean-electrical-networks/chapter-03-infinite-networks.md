# Chapter 3. Infinite networks

*Draft for review. Part I of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

Everything so far has lived on a finite vertex set, where the Laplacian is a square matrix and effective resistance is a single number. An infinite network has no such number in hand: there is no finite system to solve, and the only way to speak of the resistance between two vertices is to approximate the network by finite pieces and pass to a limit. There are two natural ways to cut off a network at a finite set, and they give two limits, the free and the wired resistance. This chapter builds both approximations, uses the monotonicity theorem of the previous chapter to show that one sequence decreases, the other increases, and every wired value lies below every free value, and then records both limits without ever choosing a real number. A second module proves the finite form of Royden's decomposition, which is the algebra behind the question of whether the two limits agree, and a third checks that the rational limits are the real ones. Lyons and Peres [lyons-peres2016, §2.5, §9.1–9.3] are the textbook source, with Soardi [soardi1994, ch. III] for potential theory on infinite networks.

## Cutting a network off at a finite set

An infinite network in the library is the same object as a finite one with the finiteness removed. The vertex type `W` is arbitrary, and the conductance is a symmetric, nonnegative function on pairs.

> **Definition (infinite network).** An `InfNetwork W K` is a function `c : W → W → K` that is symmetric and nonnegative, with `K` an ordered commutative ring and `W` any type.
> Lean: [`InfNetwork`](../quantum-observable-universe/lean/ElectricalNetworks/Exhaustion.lean).

No local finiteness is assumed on the network itself. Instead, local finiteness enters through the sequence of finite sets used to approximate it, which must be chosen so that no edge escapes more than one level at a time.

> **Definition (exhaustion).** An exhaustion of `G` is a sequence of finite sets `F n ⊆ W` with `F n ⊆ F (n + 1)`, such that whenever `x ∈ F n` and `c(x, y) ≠ 0`, the vertex `y` lies in `F (n + 1)`.
> Lean: `Exhaustion`, with `Exhaustion.mono_le` extending the inclusion to `F m ⊆ F n` for `m ≤ n`.

The module docstring names balls in a locally finite graph, and the first levels of a graded graph such as a Bratteli diagram, as examples. The definition does not require the sets to cover `W`; it requires only that each level contain every neighbour of the previous one, which is all the comparison theorems below use. From here on the ring of conductances is an ordered field, because effective resistance is defined by division.

Each level `F n` gives two finite networks. The free level forgets everything outside `F n`. The wired level keeps the outside but collapses it to a single new vertex, written `∞` and represented in Lean by `none` in `Option (F n)`.

> **Definition (free and wired levels).** `free n` is the network on `F n` with the conductances of `G` off the diagonal. `wired n` is the network on `F n ∪ {∞}` with the same conductances inside `F n`, and with conductance from `x` to `∞` equal to the sum of `c(x, y)` over the vertices `y` of `F (n + 1)` outside `F n`.
> Lean: `Exhaustion.free`, `Exhaustion.wiredC`, `Exhaustion.wired`.

The sum in the wired conductance runs over `F (n + 1)` only, and the neighbour condition of the exhaustion is what makes that the whole conductance from `x` out of `F n`: no edge from `F n` can land beyond the next level. The free level is the network one sees by ignoring the rest of the world, and the wired level is the network one sees by assuming the rest of the world conducts perfectly.

## The two sequences move towards each other

The previous chapter proved a single inequality about maps of networks, `Network.effRes_map_le`, and its embedding case `Network.effRes_embed_le`. Both exhaustion steps are instances of it, with the map chosen to suit each side.

> **Theorem (free step).** If `free n` and `free (n + 1)` have the Liouville property and `F n` is nonempty, then for `a, b ∈ F n` the effective resistance between `a` and `b` in `free (n + 1)` is at most the one in `free n`.
> Lean: `Exhaustion.free_step`.

The proof applies the embedding inequality to the inclusion `F n → F (n + 1)` (`Exhaustion.incl`): the larger free network contains the smaller one with the same conductances, so it offers more routes for the current. The wired side runs the other way, because passing to the next level replaces a perfect conductor by a real piece of network.

> **Theorem (wired step).** If `wired n` and `wired (n + 1)` have the Liouville property, then for `a, b ∈ F n` the effective resistance between `a` and `b` in `wired n` is at most the one in `wired (n + 1)`.
> Lean: `Exhaustion.wired_step`.

Here the map is `Exhaustion.short`, which sends `∞` to `∞`, keeps each vertex of `F n`, and sends every vertex of `F (n + 1)` outside `F n` to `∞`. The no-loss condition of the pushforward theorem must then be checked fibre by fibre, and two small facts do the bookkeeping: a vertex of `F n` has no conductance to the outside of `F (n + 1)` (`out_zero`, which the proof uses; `wiredC_out_zero` states the same fact for the wired conductance itself), and a sum over `F (n + 1)` picks out the image of a vertex of `F n` (`sum_attach_eq`). The wired step needs no nonemptiness hypothesis, since the vertex `∞` is always present.

The third comparison is between the two networks at a single level. The free level sits inside the wired level along `some : F n → F n ∪ {∞}`, with the same conductances inside `F n` and extra conductance to `∞`.

> **Theorem (wired below free).** If `free n` and `wired n` have the Liouville property and `F n` is nonempty, then for `a, b ∈ F n` the wired resistance between `a` and `b` is at most the free resistance.
> Lean: `Exhaustion.wired_le_free`.

To speak of a single pair of vertices across all levels, the library fixes `a` and `b` in `F 0` and views them in every `F n` (`Exhaustion.pt`). It then names the two sequences, `RF n` for the free resistance and `RW n` for the wired resistance at level `n`. From this point on the Liouville property is a hypothesis for every level, free and wired. The library does not derive it from connectedness of `G`; a disconnected free level, for instance, is excluded by assumption rather than by proof.

> **Theorem (the resistance sequences).** If every free level and every wired level has the Liouville property, then `RF` is antitone, `RW` is monotone, `0 ≤ RW n`, and `RW n ≤ RF m` for all `n` and `m`.
> Lean: `Exhaustion.RF_antitone`, `Exhaustion.RW_monotone`, `Exhaustion.RW_nonneg`, `Exhaustion.RW_le_RF`, `Exhaustion.RW_le_RF_all`.

The last inequality, with independent indices, is the one that carries information to the limit, and its proof is the three steps above composed at level `max n m`. The module docstring lists it under the name `wired_le_free_all`; the declaration in the file is `RW_le_RF_all`.

## Limits as Dedekind cuts

A monotone bounded sequence of rationals need not have a rational limit, and the library does not reach for the real numbers to name one. It records a limit by the set of rationals lying strictly below it, which is a Dedekind cut [dedekind1872].

> **Definition (cut, and the two limits of a sequence).** A set `L ⊆ ℚ` is a cut (`IsCut`) when it is inhabited, misses some rational, is downward closed, and has no largest element. For `r : ℕ → ℚ`, the limit from below is `cutUp r = {q | ∃ n, q < r n}`, and the limit from above is `cutDown r = {q | ∃ q' > q, ∀ n, q' ≤ r n}`.
> Lean: `IsCut`, `cutUp`, `cutDown`.

Both are lower sets: `cutUp r` is everything below the supremum of `r` and `cutDown r` everything below its infimum. The basic facts are that `cutUp r` is a cut when `r` is bounded above (`cutUp_isCut`), that `cutDown r` is a cut when `r` is bounded below (`cutDown_isCut`), and that if every term of `s` is at most every term of `t`, then `cutUp s ⊆ cutDown t` (`cutUp_subset_cutDown`). For a monotone `r`, membership in `cutUp r` is the same as being eventually exceeded by `r` (`mem_cutUp_iff_eventually`). None of these statements mentions a real number; each is a quantifier over `ℕ` and `ℚ`.

Specialising the network to rational conductances, `G : InfNetwork W ℚ`, makes both resistance sequences rational, and the bounds of the previous section are exactly what the two cut lemmas ask for. The two sequences then give two cuts.

> **Theorem (free and wired limits).** With rational conductances, `a, b ∈ F 0`, and the Liouville property at every free and wired level, `wiredLimit = cutUp RW` and `freeLimit = cutDown RF` are Dedekind cuts, and `wiredLimit ⊆ freeLimit`.
> Lean: `Exhaustion.wiredLimit`, `Exhaustion.freeLimit`, `Exhaustion.wiredLimit_isCut`, `Exhaustion.freeLimit_isCut`, `Exhaustion.wiredLimit_le_freeLimit`.

The bounds come straight from the previous section: `RF 0` bounds the wired sequence above, and `0` bounds the free sequence below through `0 ≤ RW n ≤ RF n`. Inclusion of cuts is the order on their limits, so the last statement reads `R^W_∞ ≤ R^F_∞`. Whether equality holds is the free-versus-wired question. The module docstring states that on a network of bounded degree it is equivalent to the absence of non-constant harmonic functions of finite Dirichlet energy [lyons-peres2016, §9.1], and says plainly that this infinite-dimensional statement is not formalised. What the library controls is the finite-level gap `RF n − RW n ≥ 0`.

## The Royden decomposition on a finite network

The harmonic functions that decide the free-versus-wired question come from Royden's decomposition `D = D₀ ⊕ HD` of the finite-energy functions, proved for open Riemann surfaces [royden1952] and treated for infinite networks by Soardi [soardi1994, ch. III]. The module [`Harmonic`](../quantum-observable-universe/lean/ElectricalNetworks/Harmonic.lean) proves its finite form, in which a nonempty set `S` of boundary vertices plays the part of infinity: in a wired level `S` is `{∞}`, and in a Kron tower it is the coarse vertex set. It works on a finite network over an ordered field, uses the harmonic extension `hext` of boundary data from the [`Kron`](../quantum-observable-universe/lean/ElectricalNetworks/Kron.lean) module, and measures functions by the Dirichlet energy `energy φ = Σ_x φ(x) (Δφ)(x)`, which is nonnegative for every `φ` (`energy_nonneg`).

> **Theorem (finite Royden split).** On a network with the Liouville property and a nonempty `S`, every `φ` is `φ₀ + h` with `φ₀ = φ − hext φ` vanishing on `S` and `h = hext φ` harmonic off `S`; and if `φ = φ₀ + h` is any such split, then `h = hext φ`.
> Lean: `Network.royden_split`, `Network.royden_unique`.

Uniqueness is the Dirichlet problem's uniqueness in disguise, since two such splits differ by a function that vanishes on `S` and is harmonic off it. The geometric content is orthogonality, and this part needs neither the Liouville property nor a nonempty `S`.

> **Theorem (orthogonality).** If `φ₀` vanishes on `S` and `h` is harmonic off `S`, then `energy (φ₀ + h) = energy φ₀ + energy h`.
> Lean: `Network.royden_orthogonal`, from `Network.cross_zero`.

The cross term vanishes for a simple reason: at each vertex either `φ₀` is zero or `Δh` is zero, and the symmetry of the Green form (`green_symm`) disposes of the other cross term. Since energies are nonnegative, the decomposition immediately gives the minimality of harmonic extensions.

> **Theorem (Dirichlet principle).** On a network with the Liouville property and a nonempty `S`, for every `φ`, `energy (hext φ) ≤ energy φ`, where `hext φ` is the harmonic extension of the values of `φ` on `S`.
> Lean: `Network.dirichlet_principle`.

Two further statements describe the solution set of a Poisson problem off `S`. If `φ₁` solves `Δφ = J` at every vertex outside `S`, then `φ` solves it there exactly when `φ − φ₁` is harmonic off `S` (`Network.solutions_affine`, which needs no hypothesis on the network); and, under the Liouville property with `S` nonempty, two functions harmonic off `S` that agree on `S` are equal (`Network.harmonic_eq_of_boundary`). The docstring concludes from this that the harmonic part has dimension `|S|`; the Lean proves that it is determined by its boundary values, and the existence of an extension for every boundary datum comes from `hext`, so the dimension count is a reading of these two facts rather than a separate theorem. Nothing in the module passes to a limit, and the docstring is explicit that the space `HD` can be nontrivial only once `S` is replaced by infinity.

## Naming the limit in the real numbers

The last module, [`RealLimits`](../quantum-observable-universe/lean/ElectricalNetworks/RealLimits.lean), is kept separate because it imports the completeness of `ℝ`. It checks that nothing was lost by working with cuts, by comparing each cut with the real supremum or infimum of the same sequence, read through the cast from `ℚ` to `ℝ`.

> **Theorem (cuts are real suprema and infima).** For `r : ℕ → ℚ` whose real image is bounded above, `q ∈ cutUp r` if and only if `q < ⨆ n, r n` in `ℝ`. For `r` whose real image is bounded below, `q ∈ cutDown r` if and only if `q < ⨅ n, r n` in `ℝ`.
> Lean: `mem_cutUp_iff_lt_iSup`, `mem_cutDown_iff_lt_iInf`.

Neither statement needs monotonicity, although the docstring mentions it for the first; boundedness is the only hypothesis. The second direction for infima uses a rational strictly between `q` and the infimum, which is where the archimedean property of `ℝ` enters. Applied to the resistance sequences, the comparison of cuts becomes a comparison of real numbers.

> **Theorem (wired limit below free limit in ℝ).** With rational conductances, `a, b ∈ F 0`, and the Liouville property at every free and wired level, `⨆ n, RW n ≤ ⨅ n, RF n` in `ℝ`.
> Lean: `Exhaustion.wiredLimit_le_freeLimit_real`.

The docstring sums up the division of labour: the real numbers are needed to name the limit, not to prove anything about it. Every inequality was already established over `ℚ`, and this module only translates it.

## The modules of this chapter

[`Exhaustion`](../quantum-observable-universe/lean/ElectricalNetworks/Exhaustion.lean) defines infinite networks, exhaustions and the free and wired levels, proves the free step, the wired step and the comparison at each level from the pushforward theorem of Chapter 2, and records the two limit resistances over `ℚ` as Dedekind cuts with the wired cut inside the free one. [`Harmonic`](../quantum-observable-universe/lean/ElectricalNetworks/Harmonic.lean) proves the finite Royden split, its orthogonality for the Dirichlet energy, the Dirichlet principle and the affine structure of Poisson solutions, all on a finite network with a boundary set standing in for infinity. [`RealLimits`](../quantum-observable-universe/lean/ElectricalNetworks/RealLimits.lean) shows that the rational cuts are exactly the real supremum and infimum and restates the comparison of limits in `ℝ`. The question whether the two limits coincide is stated in the docstrings and left unformalised.
