The geometric series $\sum_{k \geq 0} \hbar_q^{2k}$
converges with sum $(1 - \hbar_q^{2})^{-1}$ because
$\hbar_q^2 \in (0, 1)$ for $q > 1/2$, $q \neq 1$.  Absolute convergence follows from the
comparison
$\sum_{n \geq 1} \hbar_q^{2n} |\Delta^{(n)}|
\leq \Delta_{\max} \sum_{n \geq 1} \hbar_q^{2n}
= \Delta_{\max} \cdot \hbar_q^2 / (1 - \hbar_q^2)$.  The tail
bound factors the first skipped term:

$$
  \bigl\lvert \sum_{n > N} \hbar_q^{2n}\,\Delta^{(n)} \bigr\rvert
  \leq \Delta_{\max} \cdot \hbar_q^{2(N+1)}
   \sum_{k \geq 0} \hbar_q^{2k}
  = \Delta_{\max} \cdot \frac{\hbar_q^{2(N+1)}}{1 - \hbar_q^{2}}.
$$

For the precision claim, clear the denominator in the tail bound: the truncation error $e$ satisfies $\lvert e\rvert\,(1 - \hbar_q^2) \le \Delta_{\max}\,\hbar_q^{2(N+1)}$. Multiplying by $E_0 \ge 0$ and using the depth condition gives

$$
  E_0\,\lvert e\rvert\,(1 - \hbar_q^2) \;\le\; E_0\,\Delta_{\max}\,\hbar_q^{2(N+1)} \;\le\; \varepsilon_B\,(1 - \hbar_q^2),
$$

and since $1 - \hbar_q^2 > 0$ it can be cancelled, leaving $E_0 \lvert e\rvert \le \varepsilon_B$. The condition on $N$ is checked by multiplying powers of $\hbar_q^2$, with no logarithm: because $\hbar_q^{2(N+1)}$ decreases to $0$, it holds for all large $N$. $\square$
