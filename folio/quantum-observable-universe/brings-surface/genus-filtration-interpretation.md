The non-nilpotence $d_q^2 \alpha = q^{-1}(1-q^{-1}) \omega_V \wedge_q [\xi, \alpha]$ provides the differential-geometric mechanism.

Associate to $T_{2,p}$ the form $\alpha_p = a_p(u) \cdot \omega_T \in \Omega^1(A)$, where $\omega_T$ is the Hecke $1$-form. The :refterm[weight decomposition]{#weight-decomposition} assigns degree $k$ in $u$ to the $k$-th Seifert cycle.

1. **At genus level $k \leq g$:** The component $c_k u^k \omega_T$ maps to $H^1(\Sigma_g)$. The obstruction vanishes on the horizontal subcomplex, absorbed by $H^2(\Sigma_g)$ pairing.
2. **At genus level $k = g + 1$:** The component $c_{g+1} u^{g+1} \omega_T$ lacks a target in $H^1(\Sigma_g)$. The obstruction
   $$
     d_q^2(c_{g+1} u^{g+1} \omega_T)
     = q^{-1}(1-q^{-1})(g+1) c_{g+1} u^{g+1} \omega_V \wedge_q \omega_T
   $$
   is a nonzero class in $\Omega^2(A)$ that does not pair to zero against $H_2(\Sigma_g)$.
3. **The obstruction class.** The $d_q^2$-obstruction descends to the obstruction class:
   $$
     \kappa(T_{2,p})
     = (g+1) \cdot q^{-1}(1-q^{-1}) \cdot [\omega_V \wedge_q \omega_T] \in H^2(\Sigma_g, \mathbb{Z})
   $$
   which is nonzero for $q \neq 1$. At $q = 1$, all obstructions vanish.
