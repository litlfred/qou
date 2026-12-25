For the symmetric square, `SymSquareHolonomyIsRealType.symSquare_selfDual_of_selfDual` transports
an isomorphism $V \cong V^{*}$ to $\mathrm{Sym}^2 V \cong (\mathrm{Sym}^2 V)^{*}$, `induced_is_selfDual`
applies it to $\mathrm{Sym}^2 \circ \rho_2$, and `realType_induced_fails_gate` combines this with the
statement that a candidate all of whose simples are self-dual cannot have dimension three
(`selfDual_candidate_not_three`). The iterated case is `symSquare_iterated_selfDual_of_selfDual`.

For amphichiral knots, `AmphichiralHolonomyIsSelfDual.selfDual_of_amphichiral` composes the
hypothesis $\bar\rho_K \cong \rho_{\mathrm{mirror}\,K}$ with $\mathrm{mirror}\,K = K$, and
`amphichiral_holonomy_not_flavour_triple` applies the same dimension bound.
`geometric_half_is_all_that_is_derived` records that the mirror relation is the only geometric
input.
