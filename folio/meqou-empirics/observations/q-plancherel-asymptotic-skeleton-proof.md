Take $0 < q < 1$, and write $p_i = (1-q)q^{i-1}$ and $p = (p_i)_i$. Weak convergence to the point mass at $p$ means that the mean of $f(\lambda_1/n, \lambda_2/n, \dots)$ tends to $f(p)$ for every bounded continuous $f$ on $\mathbb{R}^{\mathbb{N}}$.

**Only finitely many rows matter.** Fix $f$ and $\varepsilon > 0$. In the product topology a neighbourhood of $p$ restricts finitely many coordinates. So there are $N$ and $\delta > 0$ such that $|f(x) - f(p)| < \varepsilon/2$ whenever $|x_i - p_i| < \delta$ for all $i \le N$.

**The exceptional partitions.** If $\lambda$ is not of this kind, then $|\lambda_i - np_i| \ge \delta n$ for some $i \le N$, so $\sum_{i \le N}(\lambda_i - np_i)^2 \ge \delta^2n^2$. For such $\lambda$ the difference $|f - f(p)|$ is at most $2\|f\|$. In both cases
$$|f(\lambda_1/n, \dots) - f(p)| \;\le\; \frac\varepsilon2 + \frac{2\|f\|}{\delta^2n^2}\sum_{i \le N}(\lambda_i - np_i)^2 .$$

**Taking the mean.** [The concentration of the rows](#meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration) bounds the mean of the sum by $4qn/(1-q^2)$, whatever $N$ is. So the mean of the left side is at most $\varepsilon/2$ plus a constant times $1/n$, and it is below $\varepsilon$ for large $n$.

**The case $q > 1$.** Transposing the diagram exchanges $\mathbb{M}_{n,q}$ with $\mathbb{M}_{n,q^{-1}}$ and rows with columns. So the columns satisfy the same mean square bound with $q^{-1}$ in the place of $q$, and the argument above applies to them. $\square$
