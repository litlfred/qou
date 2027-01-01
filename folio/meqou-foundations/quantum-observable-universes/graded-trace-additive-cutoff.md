*Let $R$ be a commutative ring, and let the support level $\ell(K)$ of a closed braid $K$ with normal form $x_K$ be computed over $R$, so that a trace term counts as zero only when it is zero in $R$. Then for every additive map $\mathrm{res} \colon R \to M$ into a commutative additive monoid, and every $\ell > \ell(K)$,*

$$
  \mathrm{res}\bigl(\mathrm{tr}_{M, \ell}(x_K)\bigr) \;=\; 0 .
$$

**Scope and conditional residue application.** The theorem above is unconditional over any commutative ring $R$: every additive map kills $\mathrm{tr}_{M,\ell}(x_K)$ for $\ell > \ell(K)$. The motivating application is conditional on the existence of a root-of-unity residue evaluation on $R$. If $R$ is a ring in which a Habiro-type evaluation $\mathrm{ev}_{\zeta_\ell}$ is defined so that $x \mapsto \mathrm{ev}_{\zeta_\ell}(\Phi_q \cdot x)$ is additive on its domain, taking $\mathrm{res}$ to be that residue gives $\mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q \cdot \mathrm{tr}_{M, \ell}(x_K)\bigr] = \mathrm{ev}_{\zeta_\ell}(\Phi_q \cdot 0) = 0$ for $\ell > \ell(K)$, so the residue spectral sum has the finite cutoff $N = \ell(K)$. The cutoff needs no membership hypothesis: above the level the element whose residue is taken is $0$, which lies in the Habiro ring.
