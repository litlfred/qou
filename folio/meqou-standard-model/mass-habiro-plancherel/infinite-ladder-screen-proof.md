The bound for finite ladders does not depend on the number of factors, so it survives the limit. What has to be added is that the
products converge and that $P$ does not become $0$ in the limit.

*Item 1.* A product $\prod_k (1 + b_k)$ with $\sum_k \lvert b_k \rvert < \infty$ converges unconditionally. Use this for $b_k = a_k$ and for
$b_k = 2 \lvert a_k \rvert$. All factors $1 + a_k$ are at least $\tfrac12$, so $P \geq 0$. That $P \neq 0$ follows from item 2.

*Item 2.* Write $y = \lvert a_k \rvert \leq \tfrac12$. Then
$$
  (1 + 2y)(1 + a_k) \geq (1 + 2y)(1 - y) = 1 + y(1 - 2y) \geq 1, \qquad 0 < 1 + a_k \leq 1 + 2y \leq e^{2y} .
$$
Multiply these inequalities over a finite set of $k$ and pass to the limit. The first gives $\Lambda P \geq 1$, so $P \neq 0$ and
$P \geq \Lambda^{-1}$. The second gives $P \leq \Lambda \leq \exp(2 \sum_k \lvert a_k \rvert)$. As $P > 0$, the inequalities $1 \leq \Lambda P$ and
$P \leq \Lambda$ are the definition of $\mathrm{Scr}_\Lambda(1, P)$.

*Item 3.* $\lvert c_k u^k \rvert \leq M (r \lvert u \rvert)^k$, and the geometric series converges. $\square$
