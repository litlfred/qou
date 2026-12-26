Every identity is proved by rewriting products of units with $e_{ij} e_{kl} = \delta_{jk} e_{il}$, with no
coordinate array indexed. `UqSl3FundamentalGenerators` proves the generator relations (`K1_E1`,
`E1F1_comm` and the rest). `UqSl3DrinfeldU` proves that the braiding commutes with the coproducts
(`braid0_comm_dE1` and the others), the Hecke relation (`braid0_hecke`), the braid relation
(`braid0_braid_relation`), $\dim_q W = [3]_q$ (`qdim_is_q3`) and the partial traces `ptr2_braid0`. The twist
is `ribbon_twist`, and its inverse is `ribbon_twist_inv`. `twist_consistency` checks the exponent table
`casThirds` against the eigenvalues of $\check R^2$ on $\mathrm{Sym}^2$ and $\Lambda^2$.
