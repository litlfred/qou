Write $\Phi_n(x; q) = \prod_{k=0}^{n-1} (1 - x q^k)^{-1}$ for the $q$-Pochhammer partial product, and fix $\eta > 0$. Let $q \to 1$ and $n \to \infty$ with $n|1 - q| \to \infty$ \cite{faddeev1994,kashaev1997,zagier1986}.

1. **Below the branch point ($q < 1$, $0 \le x < 1$).** $(1 - q)\log \Phi_n(x; q) \to \mathrm{Li}_2(x)$ uniformly over all $x$ with $1 - x \ge \eta(1 - q)$.
2. **Above the branch point ($q < 1$, fixed $x > 1$).** Along $q$ satisfying $|1 - x q^k| \ge \eta(1 - q)$ for all $k < n$,

$$
  (1 - q)\log\bigl|\Phi_n(x; q)\bigr| \;\longrightarrow\; \operatorname{Re}\mathrm{Li}_2(x) \;=\; \frac{\pi^2}{3} - \frac{\log^2 x}{2} - \mathrm{Li}_2\!\left(\frac{1}{x}\right).
$$

3. **Across the branch point ($q > 1$, fixed $0 < x < 1$).** Setting $R_n(x; q) = -\sum_{k < n} \mathrm{Log}(1 - x q^k) + \sum_{k < n,\, x q^k > 1} (\log(x q^k) + i\pi)$, one has $(1 - q) R_n(x; q) \to \mathrm{Li}_2(x) - \pi^2/3$ along all $q$ with $|1 - x q^k| \ge \eta(q - 1)$ for every $k < n$.
