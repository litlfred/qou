# Chapter 1. Kirchhoff's laws and the Dirichlet problem

*Pilot chapter, draft for review. Part I of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

A resistor network is the simplest place where linear algebra, positivity and topology meet. Pour current into one vertex and draw it out at another, and the network settles into a potential: a number at every vertex, determined by two local rules that Kirchhoff stated in 1847. This chapter builds those two rules, shows that they always have a solution, and extracts from the solution the one number a person with an ohmmeter can measure, the effective resistance between two vertices. Doyle and Snell [doyle-snell1984, §1.3] and Lyons and Peres [lyons-peres2016, §2.1–2.4] tell the same story; the Lean library tells it over an ordered commutative ring rather than over the real numbers, and the chapter says, at each step, why that is possible.

## The network and its two laws

The first decision is what a network *is*. The library takes the barest possible answer, so that later chapters can glue, shrink and refine networks without converting between representations.

> **Definition (network).** A *network* on a finite vertex set `V` is a function `c : V → V → K`, symmetric and nonnegative, where `K` is an ordered commutative ring. The value `c x y` is the conductance between `x` and `y`; the value `0` means there is no edge.
> Lean: [`MathlibExt.Electrical.Network`](../quantum-observable-universe/lean/ElectricalNetworks/Kirchhoff.lean).

Nothing in the definition asks for real numbers. The ring may be `ℤ`, `ℚ`, or `ℚ(h)` ordered so that `h` is infinitesimal, which is the case the QOU paper needs when a conductance depends on a deformation parameter. A potential `φ` on the vertices drives the current `I x y = c x y · (φ x − φ y)` along each edge (Ohm's law), and the Laplacian `(Δφ) x = Σ_y c x y (φ x − φ y)` adds up the current leaving each vertex.

With those two objects in hand, Kirchhoff's laws become one line each. The current law says that what leaves a vertex is what is fed in there, and the voltage law says that a potential drop cannot circulate.

> **Theorem (Kirchhoff's current and voltage laws).** The divergence of the current of `φ` is `Δφ`. The voltage drops of `φ` sum to zero around every closed walk.
> Lean: `kcl`, `kvl_closed_walk`.

The current law is true by definition in Lean (`rfl`): the library has chosen its definitions so that the law is the definition of the Laplacian read aloud. The voltage law is a telescoping sum. Their converse is less obvious, and it is the content of the next module: on a connected network, an antisymmetric voltage whose drops sum to zero around every closed walk along edges is, on every edge, the drop of a potential (`exists_potential_of_kvl`, in [`VoltageLaw`](../quantum-observable-universe/lean/ElectricalNetworks/VoltageLaw.lean)). Read together, the two directions say that a voltage is the drop of a potential exactly when it vanishes on every cycle, the reading Weyl gave Kirchhoff's laws in 1923.

## Energy, and the one thing that forces uniqueness

The quantity that makes everything work is energy. Multiplying the current law by a second potential and summing gives a discrete integration by parts, and that identity is the source of every positivity statement in Part I.

> **Theorem (Green's identity).** For potentials `ψ` and `φ`, `2 Σ_x ψ x (Δφ) x = Σ_{x,y} c x y (ψ x − ψ y)(φ x − φ y)` over any ordered ring; over an ordered field this is `Σ_x ψ x (Δφ) x = ½ Σ_{x,y} c x y (ψ x − ψ y)(φ x − φ y)`.
> Lean: `two_mul_green` (doubled form), `green` (field form).

Taking `ψ = φ` turns the right-hand side into a sum of nonnegative terms, so the energy `Σ_x φ x (Δφ) x` is never negative (`green_self_nonneg`), and it vanishes only when `φ` is constant along every edge. On a connected network that is the same as being constant everywhere, which is the discrete Liouville theorem.

> **Theorem (Liouville).** On a connected network, `Δφ = 0` forces `φ` to be constant.
> Lean: `liouville_of_connected`.

The proof never divides. It only uses that a sum of terms `c (φ x − φ y)²` with `c ≥ 0` can vanish only term by term, which holds in any ordered ring. This is the point at which the library's choice of base ring pays off: uniqueness is a statement about order, not about the size of numbers.

## Solving the Dirichlet problem

Uniqueness is half of a well-posed problem; existence is the other half. A source `J` that feeds current in at some vertices and draws it out at others can only be balanced if what goes in equals what comes out. The theorem is that this obvious necessary condition is also sufficient.

> **Theorem (existence of potentials).** On a nonempty network with the Liouville property (for example a connected one, by `liouville_of_connected`) over an ordered *field*, `Δφ = J` has a solution exactly when `Σ_x J x = 0`.
> Lean: `exists_potential` (with `sum_lap` for necessity).

From here on (existence, positivity of resistance, Thomson's principle and Foster's theorem) the ring must be an ordered field. Over `ℤ`, one edge of conductance `2` has no integer potential carrying a unit current, so the hypothesis is not an artefact of the proof. The proof itself is rank–nullity: the kernel of `Δ` is the line of constants by Liouville, the range lies in the hyperplane `Σ = 0`, and it has the same dimension as that hyperplane, so it is the whole hyperplane. Over a general commutative ring the library keeps the affine half of the statement, that two solutions differ by a harmonic function (`solutions_affine`, in [`RingFoster`](../quantum-observable-universe/lean/ElectricalNetworks/RingFoster.lean)), and works with a grounded vertex whenever it needs an inverse.

## Effective resistance and Thomson's principle

Once a unit current from `a` to `b` has a potential, the drop `φ a − φ b` does not depend on which potential was chosen, because two choices differ by a constant. That drop is what an ohmmeter reads.

> **Definition (effective resistance).** `R(a, b) = φ a − φ b` for any `φ` with `Δφ = 1_a − 1_b`. It is well defined, equals the energy of `φ`, is symmetric, is zero on the diagonal (all of this needs only the Liouville property), and over an ordered field it is positive for `a ≠ b`.
> Lean: `effRes`, with `effRes_eq`, `effRes_eq_energy`, `effRes_symm`, `effRes_self`, `effRes_pos`.

The equality of resistance and energy has a variational strengthening, and it is the most useful single fact about networks: the current is lazy. Among all ways of routing a unit flow from `a` to `b`, the electrical current spends the least energy, and no other flow ties with it.

> **Theorem (Thomson's principle).** Among all antisymmetric flows supported on the edges with the same divergence as the current of `φ`, the current has the least energy `½ Σ θ²/c`, and it is the only flow that attains it. In particular `R(a, b)` is at most the energy of any unit flow from `a` to `b`.
> Lean: `thomson`, `effRes_le_flowEnergy`.

Thomson's principle is what makes resistance computable by hand: exhibit any flow, and its energy is an upper bound. Chapter 2 turns it into Rayleigh's monotonicity law (adding conductance can only lower resistance) and into the series and parallel laws. The module [`VacuumPrinciples`](../quantum-observable-universe/lean/ElectricalNetworks/VacuumPrinciples.lean) shows how far the principle survives without an order at all: Tellegen's theorem, the energy split behind Thomson's principle and the mean-value property are identities over any commutative ring (the last needs the degree at the vertex to be invertible); Thomson's principle and the maximum principle are their positivity readings in a cone, a subsemiring of the ring.

## Foster's theorem

The chapter closes with a global identity that looks numerical and is in fact topological. Weight the resistance across each edge by its conductance and add up; the answer does not depend on the conductances at all.

> **Theorem (Foster).** On a nonempty network with the Liouville property, over an ordered field, `Σ_{x,y} c x y · R(x, y) = 2(|V| − 1)`; equivalently, the sum over edges of `c_e R_e` is `|V| − 1`.
> Lean: `foster`. Over a commutative ring, with a grounded vertex whose reduced Laplacian has unit determinant and the resistance written through the grounded Green function: `foster_of_unit`.

The number `|V| − 1` is the number of edges of a spanning tree, and that is no coincidence: `c_e R_e` is the probability that a random spanning tree, chosen with weight the product of its conductances, uses the edge `e` (Kirchhoff), so Foster's sum counts the edges of a tree. That reading needs the matrix-tree theorem, which is Chapter 9, and the forward link is announced here rather than used.

## The modules of this chapter

[`Kirchhoff`](../quantum-observable-universe/lean/ElectricalNetworks/Kirchhoff.lean) carries the definitions and every result above except three: `solutions_affine` and `foster_of_unit`, which are in `RingFoster`, and the converse of the voltage law, which [`VoltageLaw`](../quantum-observable-universe/lean/ElectricalNetworks/VoltageLaw.lean) adds on top of it. [`RingKirchhoff`](../quantum-observable-universe/lean/ElectricalNetworks/RingKirchhoff.lean) restates the current law and Green's identity for conductances in an arbitrary commutative ring, such as `ℤ[q^{±1}]` or a power-series ring, so that the deformation parameter of the QOU paper can enter a conductance. [`RingFoster`](../quantum-observable-universe/lean/ElectricalNetworks/RingFoster.lean) then proves Foster's theorem in that generality, replacing division by a grounded vertex, and [`VacuumPrinciples`](../quantum-observable-universe/lean/ElectricalNetworks/VacuumPrinciples.lean) finishes the chapter by stating Tellegen's theorem, Thomson's energy split and the mean-value property as ring identities, with Thomson's principle and the maximum principle as their readings in a cone.
