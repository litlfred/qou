Every identity is a polynomial identity in $\zeta$ that holds modulo $\Phi_7(\zeta) = 1 + \zeta + \dots + \zeta^6$. The Lean proof computes each product entrywise and closes it with an explicit multiple of $\Phi_7(\zeta)$. It finds $\tilde S^2 = -7$, $T^7 = 1$, $(\tilde S T)^3 = \delta^3$ and $(\tilde S T^4)^4 = 49$ (`opSS_eq`, `opT7_eq`, `opA3_eq`, `opB4_eq`). Since $\delta^2 = -7$ and $\delta\varepsilon = 1$, the scalars $\varepsilon^2 \cdot (-7)$, $\varepsilon^3 \delta^3$ and $\varepsilon^4 \cdot 49$ all equal $1$, which gives part 1 (`psl27_relations`).

For part 2, in any monoid $S^2 = 1$ and $(ST)^3 = 1$ imply $T(STS)T = (STS)T(STS)$ (`braid_of_modular`).

For part 3, the square of the trace difference is $-7$ modulo $\Phi_7(\zeta)$. If the traces were equal the square would be $0$, so $7 = 0$.

For part 4, $\zeta \ne 1, \zeta^2 \ne 1, \zeta^3 \ne 1$ when $7 \ne 0$, so the eigenvalues $\zeta^2, \zeta, \zeta^4$ of $T$ are distinct. In a domain, a map commuting with $T$ is then diagonal. The entries $\zeta^6 - \zeta$ and $\zeta^4 - \zeta^3$ of $\tilde S$ are nonzero, and commuting with $\tilde S$ forces the three diagonal entries to be equal (`commutant_scalar`). $\square$
