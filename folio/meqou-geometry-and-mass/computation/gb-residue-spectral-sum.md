*Let $\mathcal{K}$ be a knot with braid representative $\beta_\mathcal{K} \in B_n$, let $T_w := \rho(\beta_\mathcal{K}) \in H_n(q)$ be its image in the Hecke algebra, written in :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form}, and let $u$ be a unit satisfying $u^2 = q$ and*

$$
  f_w(u) \;:=\; \mathrm{tr}_M(T_w)\big|_{q = u^{2}} \;\in\; \mathbb{Q}(u)
$$

*be its Markov trace at $z = q^3/(q^2+1)$. Then:*

1. *There are $N \in \mathbb{Z}[u]$ and $e \ge 0$ with $f_w = N(u) / \bigl(u^{e}(u^4+1)^{n-1}\bigr)$, and $f_w$ splits as*

$$
  f_w(u) \;=\; L(u) \;+\; \frac{B(u)}{(u^{4}+1)^{\,n-1}},
  \qquad
  L(u) = P(u) + \frac{A(u)}{u^{e}} \in \mathbb{Z}[u^{\pm 1}],
  \quad B \in \mathbb{Z}[u],\ \deg B < 4(n-1),
$$

   *with $P, A \in \mathbb{Z}[u]$ and $\deg A < e$. So $f_w$ is a Laurent polynomial with integer coefficients plus a cyclotomic term whose only poles are the four primitive eighth roots of unity, $\zeta^4 = -1$, each of order at most $n-1$.*

2. *For every $q_0 > 0$, with $u_0 > 0$ satisfying $u_0^2 = q_0$, the categorical mass is*

$$
  \mathfrak{m}_{q_0, \mathcal{K}}
  \;=\;
  L(u_0) \;+\; \frac{B(u_0)}{(u_0^{4}+1)^{\,n-1}},
$$

   *and the cyclotomic term $B(u_0)/(u_0^4+1)^{n-1}$ is a real number. This claim rests on the mass identity $\mathfrak{m}_{q_0,\mathcal{K}} = \int_A \rho(\beta_\mathcal{K})$ of the [single-level categorical mass](#prop:categorical-mass-markov), taken here as a hypothesis.*

3. *For $n = 2$ the cyclotomic term is $B(u)/(u^4+1)$ with $\deg B < 4$, so every cyclotomic pole is simple. For example $\mathrm{tr}_M(\sigma_1) = z = u^2 - u^2/(u^4+1)$.*

The [single-level categorical mass](#prop:categorical-mass-markov) is the trace, so the cyclotomic term is one of its two summands and not a separate residue sum added to it. The cyclotomic term carries the poles of the trace at $q = \pm i$; the Laurent part carries everything else.
