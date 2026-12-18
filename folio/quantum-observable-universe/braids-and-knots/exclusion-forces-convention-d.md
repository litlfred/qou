Take the two-dimensional fibre $V$ of [the Temperley–Lieb XXZ-chain identification](#rem:tl-is-the-xxz-chain) and write its basis elements in :refterm[categorical bra–ket notation]{#categorical-bra-ket} on the site carrier $V$ as a *hole* $|0\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V)$ and a *particle* $|1\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V)$. On the two-site tensor carrier $V \otimes V$, in the product basis $|00\rangle, |01\rangle, |10\rangle, |11\rangle \in \operatorname{Hom}_{\mathbf{C}}(\mathbf{1}, V \otimes V)$, the generator $\sigma$ with $\sigma^2 = (q - q^{-1})\sigma + 1$ acts as $q$ on $|00\rangle$ and on $|11\rangle$. On the one-particle states it acts by
$$
  \sigma\,|01\rangle = (q - q^{-1})\,|01\rangle + q^{-1}\,|10\rangle,
  \qquad
  \sigma\,|10\rangle = q\,|01\rangle .
$$
Every column of $\sigma$ sums to $q$, so $\sigma/q$ is a one-step stochastic update. A particle hops right with probability $1$ and left with probability $q^{-2}$, and stays with probability $1 - q^{-2}$. This is the asymmetric simple exclusion process with hop ratio $q^{2}$.

**The Markov move fixes the weight of a particle.** Weight each site by $\mathrm{diag}(1, t)$, so that a particle carries weight $t$. The partial trace of $\sigma$ over the second site is
$$
  \mathrm{diag}\bigl(q + (q - q^{-1})\,t,\; q\,t\bigr).
$$
It is a scalar, as the Markov move requires, if and only if $t = q^{2}$. A particle's weight is therefore the hop ratio, and is not a choice. At $t = q^2$ the normalised value is
$$
  \frac{q \cdot q^{2}}{1 + q^{2}} = \frac{q^{3}}{q^{2} + 1},
$$
which is the production Markov parameter. That the weight $(1, q^{2})$ gives a Markov trace at every level is the tensor model of the production trace. The converse is new: no other site weight gives one.

Two readings follow.

- **At most one particle per site is the premise.** The production trace is the one forced on a state space with two states per site. In particular, the $q$-antisymmetriser of $H_3$ acts as zero there, so the weight on the sign representation vanishes.
- **The trace is an average over a stationary measure.** Normalised, the site weight is $\mathrm{diag}(1 - \rho, \rho)$ with $\rho = q^{2}/(1 + q^{2})$, which is the Markov parameter divided by $q$. The trace of a braid word is the expected diagonal entry of its matrix under the product measure of density $\rho$. Product measures are stationary for the exclusion process on a ring at every density. The Markov move selects this density.

**Scope**

- The stochastic operator $\sigma/q$ conserves probability by columns only. It is not the doubly stochastic transition operator of the Hecke–Markov proposition, whose stationary law is uniform.
- The ordering of the spectrum is reversed relative to the preceding remark. The stationary state of the exclusion process lies at the top of $-2\sum_i e_i$, not at its ground state.
- With $m$ states per site, the same computation forces the weights $q^{2k}$, $k = 0, \dots, m-1$, and the parameter $q^{m}/[m]_q$; the production trace is the case $m = 2$.
