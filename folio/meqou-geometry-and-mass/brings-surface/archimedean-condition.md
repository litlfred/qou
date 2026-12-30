A quantum observable universe $(\mathbf{C}, A, \tau)$ over $R$ ([quantum observable universe](#meqou-foundations:def:quantum-observable-universe), [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou)) satisfies the **:defterm[Descartes condition]{#archimedean-condition}** if the base curve $M_0$ of its archimedean realisation has genus four,

$$
  g(M_0) = 4, \qquad \text{equivalently} \qquad \chi_{\mathrm{eu}}(M_0) = 2 - 2g(M_0) = -6 .
$$

The two forms agree because [the Euler characteristic of a compact Riemann surface is $2 - 2g$](#meqou-foundations:thm:riemann-surface-euler-characteristic).

This requires $6 \in R^{\times}$ (i.e. $\mathrm{char}(R) \nmid 6$). By the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou)(3--4), when the Reeb bundle is the unit tangent bundle of $M_0$, its $n$-th root obstruction is non-zero exactly for $n \nmid 6$, and a non-constant holomorphic map of degree $d$ from $M_0$ to the Riemann sphere has total ramification $R_{\mathrm{tot}} = 2d + 6$. A quantum observable universe satisfying this condition is called a *Descartes universe*.

The condition is a statement about the base, not about the :refterm[aether]{#meqou-annexes:aether} object. The number $\chi_{\mathrm{eu}}(M_0)$ is the topological Euler characteristic of a curve ([the three Euler characteristics](#rem:three-euler-characteristics)); the categorical trace $\mathrm{tr}(\mathrm{id}_A) = \dim_q(A)$ is a different quantity and does not enter the condition.
