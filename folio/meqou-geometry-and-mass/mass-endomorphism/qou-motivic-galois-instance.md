*This is a reading, not a theorem.* One would like the :refterm[aether]{#meqou-annexes:aether} of the brane tower to carry an instance of the [motivic Galois character](#meqou-foundations:def:motivic-galois-character) in which the Frobenius element at a prime $p$ is the value of the atomic Markov trace at $u = \zeta_{2p}$, $u^2 = q$:

$$
  \mathrm{Frob}_p \;=\; \mathrm{tr}_M(T_w)\big|_{u = \zeta_{2p}}
  \;\in\; \mathbb{Z}[\zeta_{2p}].
$$

**What is proved.** For odd $p$ these values exist and are the images of one element under ring homomorphisms; for $p = 2$ there is no value in $\mathbb{Z}[i]$ ([values at roots of unity](#prop:markov-trace-at-roots-of-unity)). In general the trace itself has no expansion $\sum_m a_m(u)\,(u;u)_m$ in the Habiro ring. Its product with a power of $u^4+1$ has one, and $(u;u)_m$ vanishes at $u = \zeta_{2p}$ for $m \ge 2p$, so that sum is finite there.

**What is missing.** The definition asks for one function from the primes to the completed motivic ring $\widehat{\mathcal{M}}$. No map from the rings $\mathbb{Z}[\zeta_{2p}]$ to $\widehat{\mathcal{M}}$ is constructed, so the instance is not a statement that could be proved or refuted as it stands. The derivation of the perpetual obstruction from the prime-ideal collapse ($C = a_0(-1) + 2 a_1(-1)$) does not use it.

Numerical values for each prime and atom are in [the accompanying example](#ex:qou-motivic-galois-instance-per-cell), and the checks and consumers in [the follow-on remark](#rem:qou-motivic-galois-instance-verification).
