*Volume 0 core:* The ring-theoretic and combinatorial statement below is proved in full particle-free generality in [the $S_3$ commutant and trace-free degeneracy on $R^3$](#meqou-foundations:prop:s3-commutant-trace-free-degeneracy); this block records its Standard Model specialisation.

*Let $R$ be a commutative ring, let $S_3$ act on $R^3$ by permuting coordinates, and let $J$ be the $3\times 3$ matrix with all entries $1$.*

1. *A $3 \times 3$ matrix $M$ over $R$ commutes with $S_3$ if and only if $M = a\cdot 1 + b\,J$ for some $a, b \in R$.*
2. *Such an $M$ satisfies $M u = a\,u$ for every $u$ with $u_1 + u_2 + u_3 = 0$.*
3. *Any two such matrices commute, and each equals its transpose.*

So a mass operator on three generations that keeps the full permutation symmetry has one eigenvalue on the whole plane $u_1 + u_2 + u_3 = 0$. It cannot separate two of the three masses. If the charged-lepton and the neutrino operator both keep the same $S_3$, they are both scalar on that plane and leave the democratic vector $(1,1,1)$ an eigenvector, so they single out no relative rotation. Mixing needs the symmetry to be broken, and broken differently in the two sectors. This is why [the seesaw and PMNS theorem](#thm:bring-a4-seesaw-pmns-weinberg-lock) works with the residual symmetries of $A_4$ and a charged-lepton rotation instead of a common $S_3$.

> **Scope.** The statement is about $S_3$ permuting three generation coordinates. It assumes nothing about where the mass operators come from, and it does not say which breaking occurs.
