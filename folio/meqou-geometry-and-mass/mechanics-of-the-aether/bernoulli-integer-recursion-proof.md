Set $T_{\mathrm{Todd}}(t) = \frac{t}{1 - e^{-t}} = \sum_{n \ge 0} B'_n \frac{t^n}{n!}$ and $E = e^{-2t}$ in $\mathbb{Q}[[t]]$. Then $e^{-4t} = E^2$ and
$$
  D(t) \;=\; T_{\mathrm{Todd}}(4t) - T_{\mathrm{Todd}}(2t) \;=\; \frac{4t}{1 - E^2} - \frac{2t}{1 - E} \;=\; \frac{2t}{1 + E},
$$
so $D(t) = \sum_{n \ge 0} \delta_n \frac{t^n}{n!}$ with $\delta_n = (4^n - 2^n)B'_n = 2^n(2^n - 1)B'_n$ satisfies $D(t)(1 + e^{-2t}) = 2t$. Extracting the coefficient of $t^{n+1}/(n+1)!$ and dividing by $2$ shows that $\delta_n$ satisfies the exact integer recursion defining $d_n$ with $\delta_0 = 0 = d_0$; by induction $\delta_n = d_n \in \mathbb{Z}$ for all $n \ge 0$. Since $\cos(x)$ has constant term $1$, $T = \cos^{-1}\sin$ is the unique tangent series in $\mathbb{Q}[[x]]$, and comparing exponential generating functions identifies $d_{2k+1} = 0$ and $d_{2k}$ with $(-1)^{k-1}(2k)$ times the $k$-th tangent number. $\square$
