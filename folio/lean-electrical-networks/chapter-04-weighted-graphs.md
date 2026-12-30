# Chapter 4. Weighted graphs, amenability and Cheeger's inequality

*Draft for review. Part I of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

The networks of the first three chapters are measured by one number between two vertices. This chapter asks a coarser question about a whole infinite graph: does it have finite pieces whose edge boundary is small compared with their size? A graph that does is called amenable, after Følner's condition for groups [folner1955], and the question turns out to be the same as a spectral one, whether the Rayleigh quotients of the adjacency operator come arbitrarily close to its positive eigenvalue. That equivalence is Kesten's theorem [kesten1959], and its quantitative half is a discrete form of Cheeger's inequality [cheeger1970]. The five modules of this chapter prove both halves, transfer them to flows and gradients, specialise them to Cayley graphs of groups, and test them on one example, the fusion half-line of `U_q(sl₂)`. Throughout, except for the real-valued means of the Cayley module, the coefficients lie in a linearly ordered commutative ring. No division, square root or limit appears in any statement; where a textbook writes a quotient, the library writes the inequality that clears it. The modules are narrated in import order: `Cheeger` comes first because the other four build on it.

## A weighted graph and its isoperimetric numbers

The basic object generalises both the fusion graph of a self-dual object and the Cayley graph of a group, so it is defined by the one property they share, a positive eigenvector.

> **Definition (weighted graph).** A weighted graph on a set `I` over an ordered commutative ring `K` is a family of finitely supported rows `N a : I →₀ K` that is symmetric and nonnegative, together with a function `d` that is positive everywhere and a number `D` with `Σ_b N_{ab} d_b = D d_a` for every `a`.
> Lean: [`MathlibExt.WeightedGraph`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Cheeger.lean).

Finite support of each row is local finiteness; the set `I` itself may be infinite. Two quantities attach to a finite set `S`: its mass `Σ_{a ∈ S} d_a²` (`WeightedGraph.mass`) and its boundary `Σ_{a ∈ S, b ∉ S} N_{ab} d_a d_b` (`WeightedGraph.boundary`), the weight of the edges that leave it. The boundary is never negative (`boundary_nonneg`), the mass of a nonempty set is positive (`mass_pos`), and on a nonempty vertex set the eigenvalue `D` is nonnegative (`D_nonneg`). The operator `op` applies `N` to finitely supported vectors, and `ip` is the standard bilinear form on them, so that `ip x (op x)` is the quadratic form `⟨x, N x⟩` and `ip x x` is `‖x‖²`.

The first bridge between sets and vectors is the vector `d · 1_S`, which is `d_a` on `S` and `0` elsewhere. Its form records exactly how much weight escapes from `S`.

> **Theorem (the form at an indicator).** For every finite set `S`, the vector `d · 1_S` has `⟨x, x⟩ = mass S` and `⟨x, N x⟩ = D · mass S − boundary S`.
> Lean: `WeightedGraph.ip_indicator`, `WeightedGraph.form_indicator`.

So a set with small boundary gives a vector whose Rayleigh quotient is close to `D`. The converse bound, that the quotient can never exceed `D`, is the Schur test: for every finitely supported `x`, `⟨x, N x⟩ ≤ D ⟨x, x⟩` (`form_le_D`), proved with no hypothesis beyond the definition of a weighted graph. The positive eigenvector does all the work.

## The co-area inequality and Cheeger's bound

Suppose instead that every finite set has a large boundary, at least `δ` times its mass. The co-area inequality turns that statement about sets into one about functions, by slicing a function at its smallest positive value and inducting on the size of its support.

> **Theorem (co-area inequality).** If `δ · mass S ≤ boundary S` for every finite `S`, then for every `f ≥ 0` vanishing outside a finite set `W`, and every finite `V` containing the neighbours of `W`, `2δ Σ_{a ∈ V} f_a d_a² ≤ Σ_{a, b ∈ V} N_{ab} d_a d_b |f_a − f_b|`.
> Lean: `WeightedGraph.coarea`.

The left side is twice `δ` times the weighted mass of `f`, and the right side is its total variation across edges. Squaring the inequality, applying it to `f = y²`, and splitting `|y_a² − y_b²|` as a product with the Cauchy–Schwarz inequality yields the library's form of Cheeger's inequality. The denominator that a textbook would place under `δ²` is cleared, so the statement asks only that `D` be positive.

> **Theorem (Cheeger's inequality, with the denominator cleared).** If `0 ≤ δ`, `0 < D`, and every finite set has boundary at least `δ` times its mass, then `2D ⟨x, N x⟩ ≤ (2D² − δ²) ⟨x, x⟩` for every finitely supported `x`.
> Lean: `WeightedGraph.form_le`.

Read over the real numbers, this says that the quadratic form is at most `D − δ²/(2D)` times `‖x‖²`. To pass from the form to the operator norm, the module proves a general fact about the matrix of any weighted graph: if `s ⟨x, N x⟩ ≤ r ⟨x, x⟩` for every `x`, with `0 ≤ s` and `0 < r`, then `s² ⟨N x, N x⟩ ≤ r² ⟨x, x⟩` (`normSq_op_le`). Its proof replaces `x` by its absolute value, which keeps the norm and can only raise the form (`neg_form_le`), and then evaluates the hypothesis at `r x ± s N x`. Read together, as the module docstring reads them, the two results give `‖N x‖ ≤ (D − δ²/(2D)) ‖x‖` in cleared form; the library does not state that combined bound as one theorem. The module also proves the small algebra of `ip` that these arguments use: symmetry, additivity and homogeneity on the left, the symmetry `⟨x, N y⟩ = ⟨y, N x⟩`, and positivity of `⟨x, x⟩` for `x ≠ 0`.

## Kesten's theorem without the completion

With the indicator computation on one side and Cheeger's bound on the other, amenability can be defined combinatorially and characterised spectrally. Because the ring has no division, "an arbitrarily small part" is written with two positive parameters.

> **Definition (amenable weighted graph).** `G` is amenable when for all `ε, m > 0` there is a nonempty finite set `S` with `m · boundary S ≤ ε · mass S`.
> Lean: [`WeightedGraph.Amenable`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Amenable.lean).

Over a field one could take `m = 1` and divide, as the definition's docstring remarks; over `ℤ`, taking `m = 1` would force `ε ≥ 1`, so the definition keeps both parameters. The spectral side is phrased in the same way, by saying that finitely supported vectors have Rayleigh quotients within `ε / m` of `D`, again with the quotient cleared.

> **Theorem (Kesten's theorem without `ℓ²`).** A weighted graph is amenable if and only if for all `ε, m > 0` there is a nonzero finitely supported `x` with `(m D − ε) ⟨x, x⟩ ≤ m ⟨x, N x⟩`.
> Lean: `WeightedGraph.amenable_iff_form`.

The forward direction takes `x = d · 1_S` for a Følner set `S`. The backward direction is the contrapositive of Cheeger's inequality: if the graph is not amenable, some `δ, m > 0` bound every ratio from below, and applying `form_le` to the graph with every weight multiplied by `m` (`WeightedGraph.scale`, with `scale_op` and `scale_boundary` recording how the operator and boundary change) contradicts the existence of good vectors. Along the way the proof derives `0 < D` from the hypotheses rather than assuming it. Nothing here uses the Hilbert space `ℓ²(I)`: the theorem is stated and proved for finitely supported vectors only, which is what lets it live over an arbitrary ordered commutative ring.

Two further facts in the module serve later arguments. Relabelling the vertices along a bijection gives a weighted graph (`relabel`), and amenability of the relabelled graph implies amenability of the original (`Amenable.of_relabel`). And a bound on the quadratic form controls every finite piece of `N y` for a function `y : I → K` that need not be finitely supported: if `⟨x, N x⟩ ≤ r ⟨x, x⟩` for all `x` with `r > 0`, and every finite partial sum of `y_b²` is at most `C`, then `Σ_{a ∈ F} (Σ_{b ∈ nbhd F} N_{ab} y_b)² ≤ r² C` for every finite `F`, where `nbhd F` is `F` together with its neighbours (`sum_sq_le`; the module docstring states it for `y ≥ 0`, but the Lean statement carries no sign condition on `y`). The module docstring cites Kesten [kesten1959] and Popa [popa1994] for this circle of ideas.

## Flows, gradients and the transpose

The third module, [`Flow`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Flow.lean), rewrites isoperimetry in the language of flows, which is how the amenability of a graph is usually tested against means. A function `φ` on ordered pairs of vertices has the outflow `(outflow φ)_a = Σ_b N_{ab} d_b φ(a, b)`. If `|φ| ≤ C` everywhere and `d f = outflow φ`, then `|f| ≤ D C` (`abs_le_of_outflow`). The key estimate compares a flow with its transpose on a finite set.

> **Theorem (outflow and its transpose on a finite set).** If `|φ(a, b)| ≤ C` for all `a, b`, then for every finite `S`, the sums `Σ_{a ∈ S} d_a (outflow φ)_a` and `Σ_{a ∈ S} d_a (outflow φᵀ)_a` differ by at most `2 C · boundary S`, where `φᵀ(a, b) = φ(b, a)`.
> Lean: `WeightedGraph.abs_sum_outflow_sub_le`.

The proof is a cancellation: inside `S` every pair is counted once in each direction, so only edges leaving `S` survive. A companion lemma bounds the weighted average of a bounded function by the mass, `|Σ_{a ∈ S} d_a² f_a| ≤ C · mass S` when `|f| ≤ C` (`abs_sum_sq_mul_le`), and read together the two bounds say that on a set whose boundary is a small part of its mass the difference of the two outflow sums is small compared with the scale of either sum.

The module then defines the weighted gradient as a `K`-linear map, `(grad f)(a, b) = N_{ab} d_a d_b (f_a − f_b)` (`grad`, evaluated by `grad_apply`), and the `ℓ¹` size `absSum` of a finitely supported vector, which is subadditive and positively homogeneous (`absSum_add`, `absSum_smul`). The co-area inequality then becomes a bound on a linear functional.

> **Theorem (co-area as a functional bound).** If `0 ≤ δ` and every finite set has boundary at least `δ` times its mass, then every finitely supported `f` satisfies `2δ |Σ_a f_a d_a²| ≤ absSum (grad f)`.
> Lean: `WeightedGraph.le_absSum_grad`.

When `δ` is strictly positive, the same argument shows that the gradient has trivial kernel: if every finite set has boundary at least `δ` times its mass, a nonzero finitely supported function cannot have zero gradient (`grad_injective`). The module docstring cites Følner [folner1955] and Day [day1957] for this circle of ideas.

## Cayley graphs and invariant means

The fourth module, [`Cayley`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Cayley.lean), takes `I` to be a group `Γ`. A finitely supported weight `w` that is nonnegative and symmetric under inversion defines a weighted graph with constant eigenvector.

> **Definition (Cayley graph).** For `w : Γ →₀ K` with `w s ≥ 0` and `w s⁻¹ = w s`, the Cayley graph has `N_{g,h} = w(g⁻¹ h)`, `d = 1`, and eigenvalue `D = Σ_s w s`.
> Lean: `WeightedGraph.cayley`.

On this graph the outflow of `φ` at `g` is `Σ_{s ∈ supp w} w s · φ(g, g s)` (`cayley_outflow`). From here the module leaves the general ordered ring, because the means it studies are real-valued: a mean on a set is a positive, normalised, linear functional on bounded real functions, and a group is amenable when it has a left-invariant mean (`Mean` and `GroupAmenable`, from the library module `MathlibExt.Mean`). Composing a mean with inversion turns left-invariance into right-invariance (`groupAmenable_iff_right`). On a weighted graph over `ℝ`, a mean `μ` is called reversible when, for every bounded `φ`, the functions `f` and `g` defined by `d f = outflow φ` and `d g = outflow φᵀ` have the same mean (`Reversible`).

> **Theorem (reversible means are invariant means).** On the Cayley graph of a real weight `w` whose support generates `Γ` as a group, a mean is reversible if and only if it is right-invariant on bounded functions.
> Lean: `WeightedGraph.cayley_reversible_iff`.

One direction feeds a flow concentrated on a single generator `s` into reversibility and reads off invariance under `s⁻¹`; the set of elements under which `μ` is invariant is a subgroup, so the generating hypothesis spreads invariance to all of `Γ`. The other direction expands both outflows over the support of `w` and matches the terms through `s ↦ s⁻¹`. The theorem itself makes no use of the finite-set estimate of `Flow`; what it adds is that reversibility, a property defined for any weighted graph, recovers the group notion on Cayley graphs.

## The fusion half-line

The last module, [`HalfLine`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/HalfLine.lean), works out one example in full. For a unit `q` of a commutative ring, the quantum integers are defined by `qint q 0 = 1` and `qint q (n + 1) = q · qint q n + q^{−(n+1)}`, which is `[n + 1]_q = q^n + q^{n−2} + ⋯ + q^{−n}`. They satisfy the three-term recurrence `[n + 3]_q + [n + 1]_q = (q + q⁻¹)[n + 2]_q` (`qint_add`), reduce to `n + 1` at `q = 1` (`qint_one`), and are positive when `q > 0` in an ordered ring (`qint_pos`). The recurrence is exactly the eigenvector equation of the path `0 − 1 − 2 − ⋯`.

> **Definition (fusion half-line).** For a unit `q > 0` of an ordered commutative ring, `halfLine q` is the weighted graph on `ℕ` with an edge of weight `1` between `n` and `n + 1`, eigenvector `d_n = [n + 1]_q`, and eigenvalue `D = q + q⁻¹`.
> Lean: `WeightedGraph.halfLine`.

The module docstring identifies this as the fusion graph of the two-dimensional representation `V₁` of `U_q(sl₂)`; the Lean proves the weighted-graph axioms for the path with these weights and does not formalise the representation theory behind that reading. The adjacency matrix does not depend on `q`, so the Schur test at `q = 1` gives `⟨x, N x⟩ ≤ 2 ⟨x, x⟩` for every `q` (`halfLine_form_le`). Over an archimedean ordered ring the initial segments `{0, …, n}` are Følner sets for `q = 1`, since three times their mass is at least `(n + 1)³` while their boundary is at most `(n + 1)(n + 2)` (`halfLine_amenable_one`). Kesten's theorem then decides every other `q`.

> **Theorem (the half-line is amenable only at `q = 1`).** Over an archimedean ordered commutative ring, for a unit `q > 0`, `halfLine q` is amenable if and only if `q = 1`.
> Lean: `WeightedGraph.halfLine_amenable_iff`.

The proof is short because the earlier modules carry the weight. If the graph is amenable, `amenable_iff_form` produces vectors with Rayleigh quotient close to `q + q⁻¹`, while `halfLine_form_le` caps every quotient at `2`; hence `q + q⁻¹ ≤ 2`, which forces `(q − 1)² ≤ 0` and so `q = 1`. The module ends with a transfer principle: over an archimedean ordered commutative ring, any weighted graph whose vertices are labelled by `ℕ` so that its matrix is the path, with eigenvalue `2`, is amenable (`amenable_of_halfLine`), whatever its eigenvector. The docstring cites Popa [popa1994] and Banica [banica1998-quantum-subfactors, Corollary 6.2] for this example.

## The modules of this chapter

[`Cheeger`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Cheeger.lean) defines weighted graphs, mass and boundary, proves the co-area inequality, Cheeger's inequality with its denominator cleared, the passage from form to operator, the Schur test and the indicator computation, all over a linearly ordered commutative ring. [`Amenable`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Amenable.lean) builds on it to define amenability without division and to prove Kesten's theorem for finitely supported vectors, together with relabelling and scaling. [`Flow`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Flow.lean) restates isoperimetry through outflows and the weighted gradient, and [`Cayley`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/Cayley.lean) specialises to groups, where it identifies reversible real means with invariant ones. [`HalfLine`](../quantum-observable-universe/lean/ElectricalNetworks/WeightedGraph/HalfLine.lean) closes the chapter with the quantum integers and the theorem that the weighted half-line is amenable exactly at `q = 1`, which is the one place in the chapter where an archimedean hypothesis is needed.
