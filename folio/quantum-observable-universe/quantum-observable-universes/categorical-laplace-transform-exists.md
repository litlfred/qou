Let $R$ be a commutative ring, let $M$ be an $R$-module on which the grouplike $\exp_q(-s\cdot)$ acts by the endomorphism $E_s \in \mathrm{End}_R(M)$, and let $\mathrm{tr} \colon \mathrm{End}_R(M) \to R$ be the trace (the matrix trace in any basis when $M$ is finite free, and zero otherwise). Then the value of the :refterm[categorical Laplace transform]{#categorical-laplace}
$$
  \mathcal{L}_s[f] \;=\; \mathrm{tr}(E_s \circ f), \qquad f \in \mathrm{End}_R(M),
$$
is a well-defined element of $R$ for every $f$, and $f \mapsto \mathcal{L}_s[f]$ is an $R$-linear functional on $\mathrm{End}_R(M)$: $\mathcal{L}_s[f + g] = \mathcal{L}_s[f] + \mathcal{L}_s[g]$ and $\mathcal{L}_s[c f] = c\,\mathcal{L}_s[f]$ for $c \in R$.
