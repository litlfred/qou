Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$. Let $q$ denote the :refterm[aether deformation parameter]{#aether-parameter}. Let $\mathcal{A}_\infty$ be its [direct limit algebra](#def:direct-limit-algebra). Let $G_q = \mathrm{Aut}^{\otimes}(\tau)$ be the [quantum gauge group](#def:quantum-gauge-group), acting on $\mathcal{A}_\infty$ by conjugation. Assume (H): the ascent embeddings preserve units and the retractions preserve counits, $\ell_{n+1} \circ \eta_n = \eta_{n+1}$ and $\varepsilon_n \circ r_{n+1} = \varepsilon_{n+1}$, as they do for $A = \mathcal{O}(G)$ ([descent lemma](#lem:descent)). Then there exists a unique $R$-linear functional $\varphi \colon \mathcal{A}_\infty \to R$ whose level $0$ part is
$$
  \varphi_0(\alpha) = \varepsilon_0 \circ \alpha \circ \eta_0
  \quad\text{for all } \alpha \in \mathrm{End}_{\mathbf{C}}(A_0),
$$
and whose level components $\varphi_n$ are compatible with :refterm[descent]{#descent},
$$
  \varphi_n \circ \mathfrak{d}_{n+1} = \varphi_{n+1}
  \quad\text{for all } n \geq 0,
$$
where $\mathfrak{d}_{n+1}$ is the descent homomorphism of the [descent lemma](#lem:descent). It is normalised, $\varphi(\mathrm{id}_{A_0}) = 1$, and $G_q$-invariant:
$$
  \varphi(g \cdot a) = \varphi(a)
  \quad\text{for all } g \in G_q,
  a \in \mathcal{A}_\infty.
$$
