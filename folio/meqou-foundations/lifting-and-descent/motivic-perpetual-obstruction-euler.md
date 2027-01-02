Under a trace-growth hypothesis the [motivic perpetual obstruction theorem](#thm:motivic-perpetual-obstruction) makes the [motivic Galois character](#def:motivic-galois-character) $\chi^{\mathrm{mot}}_A$ non-trivial at almost every prime. It is natural to hope that the exceptional primes are the divisors of the Euler number $\chi(A)$. They are not: as the character is defined, whether its component at $p$ is trivial does not depend on $A$.

*The case $p^k = 2$.* The local component at $p$ and level $k$ acts on $\mathbb{Z}[q]/\Phi_{p^k}(q)$. Since $\Phi_2(q) = q + 1$, the ring $\mathbb{Z}[q]/\Phi_2(q)$ is $\mathbb{Z}$, with $q = -1$. Its only ring endomorphism is the identity, so the component is trivial for every $A$, also when $\chi(A)$ is odd.

*The case $p^k > 2$.* The polynomial $\Phi_{p^k}$ is irreducible over $\mathbb{Q}_p$. So the Galois group of $\mathbb{Q}_p$ acts on the ring through all of $(\mathbb{Z}/p^k)^\times$, which has more than one element. The component is non-trivial for every $A$, also when $p$ divides $\chi(A)$.

*Cohomology.* The group $H^1(\mathbb{Q}_p, \mu_n) = \mathbb{Q}_p^\times/(\mathbb{Q}_p^\times)^n$ is non-zero for every $n \ge 2$, because the valuation maps it onto $\mathbb{Z}/n$. That it has a non-zero element is therefore no information about $A$ either.

*What the Euler number does control.* It controls the obstruction class and not the character. When the Reeb bundle is the unit tangent bundle of $M_0$, the reduction of $\kappa_0$ modulo $n$ is $\chi(A) \bmod n$, and it vanishes exactly for the divisors $n$ of $\chi(A)$ ([structural properties of a QOU](#thm:qu-to-qou), item 3). For a prime $p \nmid \chi(A)$ it is then a unit modulo every power $p^k$: a statement at every level of the [Kummer tower](#rem:kummer-tower) at that prime.
