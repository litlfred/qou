**Small-$\lambda$ table** (symmetric quantum integers, evaluated at the :refterm[aether]{#meqou-annexes:aether} value $q_0 = 1.1099786\ldots$):

See [Table](#tbl:q-heat-kernel-peter-weyl-table-data).

The content-Casimir sum follows explicitly from partition data. No diagonalisation is required to determine the spectrum.

**Convergence.** For $q > 1$ and $t > 0$, the sum over all partitions converges absolutely. Every eigenvalue satisfies $\mu_\lambda(q) \ge \sum_{\square} c(\square)(c(\square)+1) \ge 0$ for real $q > 0$, because each cell contributes $[j]_q[j+1]_q$ with $j \ge 0$ and $[m]_q \ge m$ there. For $q > 1$ they grow fast enough to beat every weight up to $D^{n^2}$, which includes the hook dimensions, although these are not bounded by a polynomial in $n$. The proof sorts the partitions by their longest side $m$: the rate is then at least $q^{m-3}$.

**Relation to the Reeb-invariant $q$-Gaussian.** The trivial partition $\lambda = (1)$ carries $\mu_{(1)}(q) = 0$. Its Peter--Weyl component remains constant in $t$, representing the equilibrium distribution as $t \to \infty$. The column $(1,1)$ also has the rate $0$, so it does not decay either. The slowest decay in size $2$ is that of the row $(2)$. The partitions do not give the $q$-Gaussian back: a finite sum over blocks is a constant plus decaying exponentials in $t$, and the Gaussian falls like a power of $t$. The Gaussian belongs to the spatial modes, which have the separate eigenvalue $q^{-2}|\mathbf{k}|^2$.

**Role in the $q$-heat story.** This constitutes the Fourier-side of the heat flow. On each $H_n(q)$ every solution decomposes into exponentially decaying $H_n(q)$-isotypic modes with closed-form decay rates $\mu_\lambda(q)$. The Laplace transform $\mathcal{L}[u](s) = \sum_\lambda (\mu_\lambda(q) + s)^{-1} \pi_\lambda(u_0)$ acts as the resolvent of $\Delta_q$, with simple poles precisely at $s = -\mu_\lambda(q)$. The $q$-dilogarithm generates $\sum_\lambda \log \mu_\lambda(q)$. This serves as the partition function of the Reeb-heat flow.
