The argument runs through one bottleneck: a self-dual candidate whose simples are all of real or
quaternionic type cannot pass the gate in odd dimension. So the work is to show that the
symmetric square is self-dual, and then to apply the parity bound once.

*The symmetric square is self-dual.* By (a), $V^{*} \cong V$. Applying $\mathrm{Sym}^2$, which
respects isomorphism by (b), gives $\mathrm{Sym}^2(V^{*}) \cong \mathrm{Sym}^2 V$, and (b) also
identifies $\mathrm{Sym}^2(V^{*})$ with $(\mathrm{Sym}^2 V)^{*}$; composing,
$(\mathrm{Sym}^2 V)^{*} \cong \mathrm{Sym}^2 V$ (`symSquare_selfDual_of_selfDual`). No property of
the knot enters, and self-duality of $\mathrm{Sym}^2 V$ is derived here, not assumed: the
self-duality hypothesis (a) speaks only about $V$.

*The gate in odd dimension.* Since $\mathrm{Sym}^2 V$ is self-dual, (c) says every simple
occurring in it has real or quaternionic type. A real simple carries a symmetric invariant form, so
even one copy puts a singlet in the symmetric square of the candidate; a passing candidate has
none. A quaternionic simple contributes a singlet as soon as it occurs twice, so it occurs at most
once, and by (d) it has even dimension. A passing candidate is therefore a sum of distinct
even-dimensional simples, of even dimension, and not of dimension $3$
(`selfDual_candidate_not_three`, from `Sym2GateFSTrichotomy.even_dimOf_of_selfDual`).

The Lean theorem `KnotHolonomySelfDualRoutes.knot_holonomy_self_dual_routes` states exactly this.
A predicate `src` marks the representations through $\mathrm{SL}(2)$, and (a), (b), (c), (d) are
the named hypotheses `hsrc`, `SymSquareDualCompatible`, `hread` and `QuaternionicEvenDim`, each
asked only of `src` representations and their symmetric squares. Reading (c) is kept separate from
self-duality because $\rho \cong \rho^{*}$ and a Frobenius--Schur label are different assertions.
