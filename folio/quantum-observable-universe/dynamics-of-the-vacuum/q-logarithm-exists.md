Let $R$ be a commutative ring in which every Jackson integer $[n]_q$ is invertible, and let $\exp_q(x) = \sum_{n \geq 0} x^n/[n]_q!$ in $R[[x]]$, as in the hypotheses securing $\exp_q$ ([existence of $\exp_q$](#prop:q-exponential-exists)). There is a unique power series $\log_q(1 + y) \in y\,R[[y]]$ with

$$
  \exp_q\bigl(\log_q(1 + y)\bigr) \;=\; 1 + y,
$$

and it also satisfies $\log_q\bigl(\exp_q(x)\bigr) = x$ in $R[[x]]$. Its first coefficients are

$$
  \log_q(1 + y) \;=\; y \;-\; \frac{y^2}{[2]_q} \;+\; \frac{q^2\,(2q^4 - q^3 + 2q^2 - q + 2)}{(q^2+1)^2\,(q^4 + q^2 + 1)}\, y^3 \;+\; O(y^4),
$$

which reduce to $y - y^2/2 + y^3/3$ at $q = 1$. The cubic coefficient exceeds the coefficient $1/[3]_q$ of the series $\sum_{n \geq 1} (-1)^{n-1} y^n/[n]_q$ by $([2]_q - 2)([2]_q + 1)/([2]_q^2\,[3]_q)$, so $\log_q(1+y)$ differs from that series at order $3$ exactly when $([2]_q - 2)([2]_q + 1) \neq 0$; at $q = 1$, where $[2]_q = 2$, the two agree.
