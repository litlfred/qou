*Let the three generations of $Q$ and of $u^c$ (or $d^c$) each span the irreducible three-dimensional representation of $A_4$, in the basis where the Klein subgroup acts by $s_1 = \mathrm{diag}(1,-1,-1)$, $s_2 = \mathrm{diag}(-1,1,-1)$ and the $3$-cycle permutes the basis cyclically. Over a commutative ring in which $2x = 0$ implies $x = 0$, let a Yukawa form $Y$ have its Higgs in a one-dimensional character $\chi$, with $\chi$ trivial on the Klein subgroup and $\chi(T) = \lambda$; so $s_1Ys_1 = Y$, $s_2Ys_2 = Y$ and $Y_{i+1,j+1} = \lambda\,Y_{ij}$. Then*

1. *$Y$ is diagonal, with $Y_{11} = \lambda Y_{00}$, $Y_{22} = \lambda^2 Y_{00}$ and $\lambda^3Y_{00} = Y_{00}$;*
2. *if $\lambda^3 = 1$, all three diagonal entries have the same cube; reading equal cubes as one common mass (over $\mathbb{C}$, by absolute values) is a step outside the Lean;*
3. *two sectors with constant mass columns have every $2\times 2$ minor zero, so by the rank-two criterion (`OrderingFlipNeedsRankTwo.ordering_uniform_of_rankOne`, in the repository, not yet a paper block) no ordering flip between them is possible.*

On Bring's curve (not formalised here; computed in the charm–strange round-3 audit), the hypothesis that the generations span the three-dimensional representation is derived (holomorphic Lefschetz: $3$-cycles of $A_4$ act freely, involutions have two fixed points), and $H^0(2K)$ gives one Higgs direction per character of $A_4$. So a single Higgs in a character of $A_4$ gives degenerate Yukawa couplings, and up-type and down-type sectors with such Higgses cannot separate charm from strange.

> **Scope.** Only the cancellability of $2$ is assumed. Breaking the degeneracy needs more than one Higgs direction, which is a premise, not derived here.
