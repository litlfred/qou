*Let $K$ be a field, $q \in K$ with $q \neq 0$, and fix a splitting of the Hecke algebra $H_n(q)$ into matrix blocks $M_{d_\lambda}(K)$. Let $\tau$ be the canonical symmetrizing trace of $H_n(q)$. For every $K$-linear trace $t$ on $H_n(q)$ there is a unique element $\kappa_t \in H_n(q)$, the* knot factor *of $t$, with*

$$
  t(x) \;=\; \tau(x\,\kappa_t) \qquad \text{for all } x \in H_n(q).
$$

*The knot factor is central, and in the block decomposition $\kappa_t = \sum_\lambda y_\lambda\, s_\lambda\, e_\lambda$, where $y_\lambda$ is the weight of block $\lambda$ in $t$, $s_\lambda$ is the Schur element of $\tau$ on that block and $e_\lambda$ is the central idempotent. In particular, for the Markov trace $\mathrm{tr}_M$ of the [Markov trace functional](#prop:markov-trace-hecke-functional) (any $s, h, z \in K$ with $s^2 = q$ and $s h = q - 1$),*

$$
  \mathrm{tr}_M(x) \;=\; \tau(x\,\kappa_M), \qquad \kappa_M = \kappa_{\mathrm{tr}_M}.
$$

So the Markov trace of a braid is its Frobenius self-pairing $\langle x, \kappa_M \rangle = \tau(x\,\kappa_M)$ with one fixed central element.

*Proof.* The idea is that a trace on a split semisimple algebra is determined by one number per block, and so is multiplication by a central element; matching the numbers gives $\kappa_t$.

Through the splitting, every trace on $H_n(q)$ is a weighted sum of the block matrix traces: $t = \sum_\lambda y_\lambda \operatorname{tr}_\lambda$, because the only traces on a full matrix algebra are multiples of the ordinary trace. The same applies to $\tau$: $\tau = \sum_\lambda c_\lambda \operatorname{tr}_\lambda$. Each weight $c_\lambda$ of $\tau$ is non-zero when $q \neq 0$, since $\tau$ is nondegenerate; its inverse $s_\lambda = c_\lambda^{-1}$ is the Schur element. Put $\kappa_t = \sum_\lambda (y_\lambda / c_\lambda)\, e_\lambda$. It is central, being a scalar on each block, and on block $\lambda$ multiplying by it scales the matrix trace by $y_\lambda / c_\lambda$, so $\tau(x\,\kappa_t) = \sum_\lambda c_\lambda (y_\lambda/c_\lambda) \operatorname{tr}_\lambda(x) = t(x)$. If $k$ is another element with $t(x) = \tau(x k)$ for all $x$, then $\tau(x(k - \kappa_t)) = 0$ for all $x$, and nondegeneracy of $\tau$ forces $k = \kappa_t$. The Markov trace is a trace on $H_n(q)$ (it is cyclic, by the Markov trace functional), so it is one instance of $t$. $\square$

## Remark on the binding reading (a measured comparison)

The knot factor suggests reading nuclear binding as a difference of Markov traces. With the single-level :refterm[mass identity]{#mass-identity}, the bulk binding energy of a nucleus with $Z$ protons and $N$ neutrons would be

$$
  B_{\mathrm{bulk}}(Z, N)
  \;=\; E_0 \cdot
  \bigl(
    |\mathrm{tr}_M(W_{\mathrm{free}})|
    \;-\; |\mathrm{tr}_M(W_{\mathrm{atom}})|
  \bigr),
$$

the trace defect between the free-constituent word and the atom word. Here $E_0$ is one archimedean calibration constant, fixed by :refterm[neutron]{#categorical-neutron} :refterm[beta decay]{#beta-decay-skein}, which converts the Markov defect to MeV. This is a definition compared with measured binding energies, not a consequence of the proposition: the proposition says only that both traces are Frobenius pairings with the same central element $\kappa_M$, so the defect is $\tau\bigl((W_{\mathrm{free}} - W_{\mathrm{atom}})\,\kappa_M\bigr)$ before absolute values are taken.
