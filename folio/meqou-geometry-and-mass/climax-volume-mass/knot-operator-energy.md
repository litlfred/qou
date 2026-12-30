*Let $H_n(R, q)$ be the Hecke algebra at :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. For each Wedderburn block indexed by a partition $\lambda \vdash k$ ($k = 2, \ldots, k_{\max}(K, q)$, where $k_{\max}(K, q)$ is the per-atom truncation determined by the interaction-strand requirement of $K$ — see [confinement level](#meqou-standard-model:def:confinement-level)), the **:defterm[knot operator energy]{#knot-operator-energy}** of $\lambda$ at $q$ is the magnitude of its Kantorovich--Fenchel LP-dual reduced cost (shadow price) relative to the attaining minimum sector of the [categorical Hamiltonian](#meqou-foundations:def:categorical-hamiltonian) in dimensionless per-irrep units:*

$$
  E(\lambda, q)
  \;:=\;
  \bigl| u_\lambda(q) \bigr|
  \;=\;
  \left|
    \frac{w_\lambda(q)}{d_\lambda(q)}
    \;-\;
    \frac{1}{[k]_q!}
  \right|,
$$

*where $w_\lambda(q) = d_\lambda(q)^2 / [k]_q!$ is the Wedderburn weight, $d_\lambda(q) = \dim_q V_\lambda$ is the quantum dimension, and $y_0 = 1/[k]_q! = \min_\lambda\, w_\lambda/d_\lambda$ is the dual threshold across partitions of $k$, attained with zero shadow price ($u_\lambda = 0$) on the $1$-dimensional $(k)$ and $(1^k)$ representations.*

**Values.**
*The energy takes values in:*
- *Archimedean realisation $R = \mathbb{R}$: $E(\lambda, q) \in \mathbb{R}_{\geq 0}$ (totally ordered).*
- *Non-archimedean $\mathbb{Q}_p$: $E(\lambda, q) \in \{p^{-n} : n \in \mathbb{Z}\} \cup \{0\}$ (totally ordered).*
- *Finite field $\mathbb{F}_p$: the only absolute value is the trivial one, so $E \in \{0, 1\}$ records only whether $u_\lambda(q)$ vanishes, and induces no energy ordering beyond that dichotomy. Confinement falls back to ILP feasibility (see [stable atom](#meqou-standard-model:def:stable-atom)), which is base-ring-independent.*
