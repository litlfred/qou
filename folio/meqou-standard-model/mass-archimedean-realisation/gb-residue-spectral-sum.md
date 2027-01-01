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

   *and the cyclotomic term $B(u_0)/(u_0^4+1)^{n-1}$ is a real number. This claim rests on the mass identity $\mathfrak{m}_{q_0,\mathcal{K}} = \int_A \rho(\beta_\mathcal{K})$ of the [single-level categorical mass](#meqou-geometry-and-mass:prop:categorical-mass-markov), taken here as a hypothesis.*

3. *For $n = 2$ the cyclotomic term is $B(u)/(u^4+1)$ with $\deg B < 4$, so every cyclotomic pole is simple. For example $\mathrm{tr}_M(\sigma_1) = z = u^2 - u^2/(u^4+1)$.*

The [single-level categorical mass](#meqou-geometry-and-mass:prop:categorical-mass-markov) is the trace, so the cyclotomic term is one of its two summands and not a separate residue sum added to it. The cyclotomic term carries the poles of the trace at $q = \pm i$; the Laurent part carries everything else.

**Reading through principal parts.** In the language of :refterm[cyclotomic principal parts]{#cyclotomic-principal-part}, $L$ has its only pole at $u = 0$ and $B/(u^4+1)^{n-1}$ vanishes at infinity with poles only at the roots of $u^4+1$, so $r_\zeta(T_w; u) := \mathrm{PP}_\zeta f_w$ vanishes unless $\zeta^4 = -1$, $\sum_{\zeta^4=-1} r_\zeta(T_w; u) = B(u)/(u^4+1)^{n-1}$, and the cyclotomic-regular part is $f_w^{\mathrm{reg}} = L$. Each $r_\zeta(T_w; u_0) = \sum_{j=1}^{n-1} \mathrm{Res}_{u = \zeta}\bigl[(u - \zeta)^{j-1} f_w(u)\bigr] / (u_0 - \zeta)^{j}$, and for $n = 2$, $r_\zeta(T_w; u_0) = \mathrm{Res}_{u=\zeta} f_w/(u_0 - \zeta)$; for $\mathrm{tr}_M(\sigma_1)$ this is $\zeta^{3}/\bigl(4(u_0-\zeta)\bigr)$. This reading uses the uniqueness of partial fractions over $\mathbb{Q}(\zeta_8)$ \cite{lang2002algebra} and is not part of the proposition or of its proof.

In the reading through the :refterm[confinement filtration]{#confinement-level}, which makes $H_n(R, q)$ a filtered algebra, each residue term is expected to be a stratum residue $\mathrm{Res}_{q=\zeta_\ell}\bigl[\Phi_q \cdot \mathrm{tr}_{M,\ell}(T_w)\bigr]$ at a filtration level $\ell$, with $\ell$ running up to the confinement level $\ell(\mathcal{K}, q_0)$, and the stratum residues are expected to feed the cyclotomic coefficients $a_m$ of the Habiro expansion. That identification is not part of this proposition: the residues at each level are the content of [the existence of the cyclotomic residue at each filtration level](#conj:gs-residue-at-root-existence), and the level sum stops at the confinement level because [the graded trace vanishes above it](#meqou-foundations:prop:graded-trace-additive-cutoff).

Under the fibre functor $\tau$, the categorical filtration stratum maps to the geometric jet bundle on the elliptic curve. The cyclotomic residues map to Picard-Lefschetz residues at the discriminant locus off $S^1$, forcing convergent evaluation on the archimedean side.
