Let $(Z, N)$ be a neutral atom with nuclear-core Hecke word $\mathcal{B}_K \in H_{n}(q)$, where $n = 3A$ (three quark strands per nucleon, no :refterm[electron]{#electron-knot} strands) and $A = Z + N$. This is the electron-free core of the [atomic braid](#def:atomic-braid) $\mathcal{A} \in H_{A+Z}(q)$, not $\mathcal{A}$ itself. Let $\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K) \in H_n(R, q_0)$ denote the Gröbner–Shirshov normal form of $\mathcal{B}_K$ in the Iwahori–Hecke algebra under the PBW Gröbner–Shirshov basis ([PBW corollary](unital-groebner-bases:cor:pbw)), and let $\mathrm{tr}_M$ be the canonical Jones–Markov trace ([categorical mass = Markov](#prop:categorical-mass-markov)).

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

**Archimedean specialisation.** What follows operates on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs: real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluations at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$. Any generic categorical or $q$-deformation identities it employs hold over an abstract coefficient ring; only their archimedean realisation is specialised here.
