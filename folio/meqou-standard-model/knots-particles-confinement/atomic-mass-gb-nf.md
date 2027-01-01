Let $(Z, N)$ be a neutral atom with nuclear-core Hecke word $\mathcal{B}_K \in H_{n}(q)$, where $n = 3A$ (three quark strands per nucleon, no :refterm[electron]{#electron-knot} strands) and $A = Z + N$. This is the electron-free core of the [atomic braid](#def:atomic-braid) $\mathcal{A} \in H_{A+Z}(q)$, not $\mathcal{A}$ itself. Let $\mathrm{NF}_{\mathrm{GS}} \colon H_n(R, q_0) \to H_n(R, q_0)$ denote the idempotent Gröbner–Shirshov retraction of the Iwahori–Hecke algebra ([PBW corollary](unital-groebner-bases:cor:pbw)), and let $\mathrm{tr}_M$ be the canonical Jones–Markov trace ([categorical mass = Markov](#meqou-geometry-and-mass:prop:categorical-mass-markov)), which factors through $\mathrm{NF}_{\mathrm{GS}}$ so that $\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)) = \mathrm{tr}_M(\mathcal{B}_K)$.

For a positive scalar $\rho$, the *Gröbner–Shirshov mass expression* of $K$ is

$$
  M_{\mathrm{GS}}(K; \rho)
  \;:=\;
  m_e \cdot \rho \cdot
  \bigl\lvert\!\mathrm{tr}_M\!\bigl(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)\bigr)\!\bigr\rvert .
$$

When $\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)) \neq 0$, the *categorical density* $\rho_K$ of the atomic braid class is the unique $\rho > 0$ with $M_{\mathrm{GS}}(K; \rho) = \mathfrak{m}(K)$, the atomic mass:

$$
  \mathfrak{m}(K)
  \;=\;
  m_e \cdot \rho_K \cdot
  \bigl\lvert\!\mathrm{tr}_M\!\bigl(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)\bigr)\!\bigr\rvert .
$$

Defined this way, $\rho_K$ carries no predictive content by itself; the relation becomes predictive once $\rho_K$ is specified without reference to $\mathfrak{m}(K)$, through its graded expansion.
