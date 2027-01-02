The Hecke coefficient also has a differential-geometric reading. The horizontal component of $d_q^2\alpha$ is $q^{-1}(1-q^{-1})\, \omega_V \wedge \iota_\xi d\alpha$ ([the components of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared-curvature)), so it multiplies each term of $\alpha$ by its weight.

Associate to $T_{2,p}$ the form $\alpha_p = \sum_k c_k\,\beta_k$, where $a_p = \sum_k c_k u^k$ and $\beta_k$ is a form of weight $k$. The :refterm[weight decomposition]{#meqou-foundations:weight-decomposition} is read as assigning the weight $k$ to the $k$-th Seifert cycle.

1. **At genus level $k \leq g$:** the $k$-th cycle has a place on $\Sigma_g$.
2. **At genus level $k = g + 1$:** the $(g+1)$-st cycle has no place on $\Sigma_g$. Its term of the curvature is
   $$
     q^{-1}(1-q^{-1})\,(g+1) \binom{\frac{p-1}{2} + g + 1}{2g+2}\, \omega_V \wedge \beta_{g+1}
   $$
   by [the level-by-level curvature](#lem:hecke-genus-curvature). It is nonzero for $p \geq 2g + 3$ when $q \neq 1$, over an integral domain of characteristic zero with $M$ torsion-free and $\omega_V \wedge \beta_{g+1} \neq 0$. At $q = 1$ it vanishes.

The reading of levels as Seifert cycles is an interpretation. No cohomology class on $\Sigma_g$ is constructed from these terms here.
