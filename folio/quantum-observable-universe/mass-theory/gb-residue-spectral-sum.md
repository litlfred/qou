*Let $\mathcal{K}$ be a knot with braid representative $\beta_\mathcal{K} \in B_n$, let $T_w := \rho(\beta_\mathcal{K}) \in H_n(q)$ be its image in the Hecke algebra, written in :refterm[Hecke normal form]{#hecke-normal-form}, and let $u = q^{1/2}$ and*

$$
  f_w(u) \;:=\; \mathrm{tr}_M(T_w)\big|_{q = u^{2}} \;\in\; \mathbb{Q}(u)
$$

*be its Markov trace at $z = q^3/(q^2+1)$. For a root of unity $\zeta$, let the **residue term** $r_\zeta(T_w; u) := \mathrm{PP}_\zeta f_w(u)$ be the :refterm[cyclotomic principal part]{#cyclotomic-principal-part} of $f_w$ at $\zeta$, and let $f_w^{\mathrm{reg}}$ be the cyclotomic-regular part. Then:*

1. *$r_\zeta(T_w; u) \neq 0$ only for the four primitive eighth roots of unity, $\zeta^4 = -1$, each a pole of order at most $n-1$, and $f_w^{\mathrm{reg}}$ is a Laurent polynomial in $u$ with rational coefficients.*

2. *For every $q_0 > 0$, with $u_0 = q_0^{1/2}$, the categorical mass is*

$$
  \mathfrak{m}_{q_0, \mathcal{K}}
  \;=\;
  \Bigl|\, f_w^{\mathrm{reg}}(u_0)
  \;+\;
  \sum_{\zeta^4 = -1} r_\zeta(T_w; u_0) \Bigr|,
  \qquad
  r_\zeta(T_w; u_0)
    \;=\;
    \sum_{j=1}^{n-1}
    \frac{\mathrm{Res}_{u = \zeta}\bigl[(u - \zeta)^{j-1} f_w(u)\bigr]}
    {(u_0 - \zeta)^{j}},
$$

   *and the sum of the four residue terms is a real number.*

3. *For $n = 2$ every cyclotomic pole is simple, and $r_\zeta(T_w; u_0) = \mathrm{Res}_{u=\zeta} f_w \,/\, (u_0 - \zeta)$.*

The residue terms sit inside the modulus. The trace itself is $f_w^{\mathrm{reg}}(u_0) + \sum_\zeta r_\zeta(T_w; u_0)$, and the [single-level categorical mass](#prop:categorical-mass-markov) is its modulus, so the mass is not the modulus of the trace plus a separate residue sum. The residue terms carry the poles of the trace at $q = \pm i$; the regular part carries everything else.

The Cauchy kernels $(u_0 - \zeta)^{-j}$ are ordinary complex numbers. The primitive roots of unity are dense in $S^1$, which rules out a meromorphic continuation of a general element of the Habiro completion across the circle, but the trace is a rational function with only four cyclotomic poles, none of them on the positive real axis, so no formal reading of the kernel is needed. The same principal parts appear as the cyclotomic-root terms of the Mittag-Leffler side of the [Habiro / residue-sum equivalence](#prop:habiro-residue-sum-equivalence).

In the reading through the :refterm[confinement filtration]{#confinement-level}, which makes $H_n(R, q)$ a filtered algebra, each residue term is expected to be a stratum residue $\mathrm{Res}_{q=\zeta_\ell}\bigl[\Phi_q \cdot \mathrm{tr}_{M,\ell}(T_w)\bigr]$ at a filtration level $\ell$, with $\ell$ running up to the confinement level $\ell(\mathcal{K}, q_0)$, and the stratum residues are expected to feed the cyclotomic coefficients $a_m$ of the Habiro expansion. That identification is not part of this proposition: the residues at each level are the content of [the existence of the cyclotomic residue at each filtration level](#conj:gs-residue-at-root-existence), and the finiteness of the level sum is [the finiteness of the spectral sum](#conj:gs-spectral-sum-finite).

Under the fibre functor $\tau$, the categorical filtration stratum maps to the geometric jet bundle on the elliptic curve. The cyclotomic residues map to Picard-Lefschetz residues at the discriminant locus off $S^1$, forcing convergent evaluation on the archimedean side.
