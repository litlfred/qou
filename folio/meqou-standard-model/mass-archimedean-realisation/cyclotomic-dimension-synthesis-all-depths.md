*Let $K \geq 3$ be a prime, $n \geq 2$ and $m = (K-1)/2$. Modulo $\mathbb{Q}\pi^n + \mathbb{Q}\zeta(n)$ the following numbers are linearly independent over
$\mathbb{Q}$: the $m$ numbers $\mathrm{Im}\,\mathrm{Li}_n(\zeta_K^j)$, $1 \leq j \leq m$, if $n$ is even, and the $m - 1$ numbers
$\mathrm{Re}\,\mathrm{Li}_n(\zeta_K^j)$, $1 \leq j \leq m-1$, if $n$ is odd.*

By the [criterion for equality](#prop:cyclotomic-dimension-equality) this is the same as saying that the span $\mathcal{V}_{n,K}$ of the values of $\mathrm{Li}_n$ at the
$K$-th roots of unity, modulo $\mathbb{Q}\pi^n + \mathbb{Q}\zeta(n)$, has the largest dimension that the [upper bound](#prop:cyclotomic-dimension-upper-bound) allows:

$$
  \dim_{\mathbb{Q}}\mathcal{V}_{n, K}
  \;=\;
  \begin{cases}
    (K - 3)/2 & \text{$n$ odd}, \\
    (K - 1)/2 & \text{$n$ even}.
  \end{cases}
$$

**The first open case.** For $K = 3$ and $n$ odd there is nothing to prove. For $K = 3$ and $n = 2$ the conjecture says that
$\mathrm{Im}\,\mathrm{Li}_2(\zeta_3)/\pi^2$ is irrational. Since $\mathrm{Im}\,\mathrm{Li}_2(\zeta_3) = \tfrac{\sqrt 3}{2} L(2, \chi_{-3})$, this is the irrationality of
$\sqrt 3\,L(2, \chi_{-3})/\pi^2$. Calegari, Dimitrov and Tang prove that $1$, $\zeta(2)$ and $L(2, \chi_{-3})$ are linearly independent over $\mathbb{Q}$
\cite{calegari-dimitrov-tang2024}. This does not settle the case, because it does not exclude $L(2, \chi_{-3}) = r\sqrt 3\,\pi^2$ with $r$ rational. The
same independence over $\mathbb{Q}(\sqrt 3)$ would.

At weight $n = 3$ a search for integer relations at $K = 5$ and $7$ finds none with coefficients up to $10^8$ ([table](#tbl:cyclotomic-depth3-dimension-synthesis-table1-data)). This agrees with the conjecture and does not prove it.

The period conjecture predicts the independence \cite{kontsevich-zagier2001}. It does not follow from Borel's theorem, which gives the rank of the regulator lattice in $\mathbb{R}^{(K-1)/2}$ and not the independence of the individual coordinates.
