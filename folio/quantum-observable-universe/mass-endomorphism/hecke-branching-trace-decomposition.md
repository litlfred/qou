*Let $R$ be a commutative ring, $\lambda \vdash n+m$, and let $\rho_\lambda$ be a representation of $H_{n+m}(q)$ over $R$ on a free module $V_\lambda$ that has a* branched basis*: a basis indexed by pairs (block, position), where the blocks $p$ run over triples $(\mu, \nu, k)$ with $\mu \vdash n$, $\nu \vdash m$ and $1 \le k \le c^\lambda_{\mu,\nu}$, the positions in block $p$ run over a basis of $V_\mu \otimes V_\nu$, and in this basis*

- *every $\beta_1 \in H_n(q)$, acting on the first $n$ strands, is block diagonal with block $\rho_\mu(\beta_1) \otimes 1$ at $p$;*
- *every $\beta_2 \in H_m(q)$, acting on the last $m$ strands, is block diagonal with block $1 \otimes \rho_\nu(\beta_2)$ at $p$.*

*For an interface element $I \in H_{n+m}(q)$ let $A_p(I)$ be the diagonal block at $p$ of the matrix of $\rho_\lambda(I)$. Then*

$$
\mathrm{tr}_{V_\lambda}\!\bigl(\rho_\lambda(\beta_1 \cdot I \cdot \beta_2)\bigr)
\;=\;
\sum_{p}
\mathrm{tr}_{V_\mu \otimes V_\nu}\!
\Bigl(A_p(I)\,\cdot\,
\bigl(\rho_\mu(\beta_1) \otimes \rho_\nu(\beta_2)\bigr)\Bigr),
$$

*and in particular, for $\beta_1 = \beta_2 = 1$,*

$$
\chi^\lambda(I) \;=\; \sum_{p} \mathrm{tr}\,A_p(I).
$$

Grouping the $c^\lambda_{\mu,\nu}$ blocks that share the pair $(\mu, \nu)$ gives the operator-valued coefficient $A^\lambda_{\mu,\nu}(I) = \bigl(A_{(\mu,\nu,k)}(I)\bigr)_k \in \mathrm{End}(V_\mu \otimes V_\nu)^{\oplus c^\lambda_{\mu,\nu}}$, and the identity reads $\mathrm{tr}\,\rho_\lambda(\beta_1 I \beta_2) = \sum_{\mu \vdash n,\, \nu \vdash m} \mathrm{tr}\bigl(A^\lambda_{\mu,\nu}(I)\cdot(\rho_\mu(\beta_1)\otimes\rho_\nu(\beta_2))\bigr)$, the trace taken summand by summand. The hypothesis is the branching rule, and it holds for the Hoefsmit seminormal module $V_\lambda$ \cite{hoefsmit1974} for every split $n + m$ with $n, m \ge 1$: over any field and at any $q \ne 0$ that is not a root of unity, $V_\lambda$ has a branched basis, so the identity holds there with no hypothesis. In characteristic $0$ the number of blocks with pair $(\mu, \nu)$ is the Littlewood–Richardson coefficient $c^\lambda_{\mu,\nu}$, which is the branching rule of Halverson and Ram \cite[(2.3), Thm. 2.4]{halverson_ram_1998}, \cite{geckpfeiffer2000}. When the second factor has one strand ($m = 1$, $\nu = (1)$), a branched basis exists for the Hoefsmit module at every generic $q$ over any commutative ring: the blocks are the removable corners $c$ of $\lambda$, each with $\mu = \lambda \setminus c$ and multiplicity one, and the basis is the seminormal basis grouped by the cell that holds the largest entry.
