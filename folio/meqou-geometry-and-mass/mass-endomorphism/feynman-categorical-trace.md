Let $q$ be real and not a root of unity, let $\mathrm{tr}_M$ be the Markov trace on the Hecke tower at $z = q^3/(q^2+1)$, and let $\rho(\beta) \in H_n(R, q)$ be the image of a braid $\beta \in B_n$.

*The Feynman transition amplitude evaluated across the two-row Schur--Weyl sector decomposition equals the Jones--Markov trace of the braid representation in the Hecke algebra:*

$$
  \mathcal{A}_{\mathrm{eig}}\bigl(\rho(\beta)\bigr)
  =
  \sum_{\substack{\lambda \vdash n \\ \ell(\lambda) \leq 2}}
  w_\lambda \cdot \mathrm{tr}_{S_\lambda}\bigl(\rho_n(\beta)\bigr)
  =
  \mathrm{tr}_M\bigl(\rho(\beta)\bigr),
$$

*where $w_\lambda$ is the Ocneanu weight of $\lambda$ at $z$. The trace satisfies $\mathrm{tr}_M(x \sigma_n) = z\,\mathrm{tr}_M(x)$ and $\mathrm{tr}_M(x \sigma_n^{-1}) = (z - h)\,\mathrm{tr}_M(x)$ for $x \in H_n(R, q)$, where $h = q - q^{-1}$.*

*The sum has $\lfloor n/2 \rfloor + 1$ terms.*

The reading of this identity inside a quantum observable universe, and the single-level mass as $\mathrm{tr}_M(\rho(\beta))$, are recorded in [the weight and mass readings](#rem:feynman-weight-and-mass-readings).
