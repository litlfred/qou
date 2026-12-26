The Lean proves each group-theoretic step. The spherical bound holds in every group, by a
Knuth--Bendix rewriting certificate for the presentations $\langle x, y \mid x^2, y^3, (xy)^N\rangle$,
$N = 2, \dots, 5$ (`T2.card_le` to `T5.card_le`). The exclusion of $A_6$ is
`a6_not_two_three_generated`, by kernel decision over the $720$ permutations. The element
orders of $\mathrm{PSL}(2,7)$ are `psl27_projective_orders`, decided over $\mathrm{SL}(2, \mathbb{Z}/7)$,
and `level_eq_seven` closes the arithmetic. The monomial witness of the scope note is
`MathlibExt.MonomialBraidWitness`, with its commutant scalar (`imprimitive_commutant_scalar`)
and its eigenvalue asymmetry (`imprimitive_not_self_dual`).
