**Idea.** Nothing about $^4\mathrm{He}$ or its braid word is used. The trace is a weighted sum $\sum_\lambda y_\lambda\,\chi^\lambda_q(\beta)$, and at the canonical Markov parameter every weight $y_\lambda$ with three or more rows is exactly zero, whatever the characters are. The proof only has to say why those weights vanish and why the others do not.

**Step 1: the canonical parameter has level $2$.** Put $Q = q^2$. The [closed form of the weights](#meqou-foundations:prop:wenzl-markov-trace-weights) holds at every Markov parameter $z$ and is written in the variable $X$ with $X(1 - Q + qz) = qz$. For $z = q^3/(q^2+1)$ one has $qz = Q^2/(1+Q)$ and $1 - Q + qz = 1/(1+Q)$, so $X = Q^2$. (The denominator $1 + Q = (1 - Q^2)/(1 - Q)$ is a unit.) Hence $y_\lambda$ is the quotient of

$$
s_{\lambda, Q^2}(Q) = Q^{n(\lambda)}\prod_{x\in\lambda}\frac{1 - Q^{\,2 + c(x)}}{1 - Q^{\,h(x)}}
$$

by the common denominator $\sum_{\mu \vdash 12} d_\mu s_{\mu, Q^2}(Q)$, which the [hook-content telescope](#meqou-foundations:prop:macdonald-hook-content-telescope) evaluates to the unit $(1 + Q)^{12}$. Here $c(x)$ is the content and $h(x) \ge 1$ the hook length of the box $x$.

**Step 2: which weights vanish.** If $\lambda$ has at least three rows, the first box of row $3$ has content $-2$, its factor is $1 - Q^0 = 0$, and $y_\lambda = 0$. If $\lambda$ has at most two rows, every content is at least $-1$, so every factor $1 - Q^{2 + c(x)}$ has a positive exponent and is a unit. Then $y_\lambda$ is a product of units. So $y_\lambda = 0$ for $\lambda \notin \Lambda^2(12)$, and $y_\lambda$ is a unit for $\lambda \in \Lambda^2(12)$. On three strands this is the statement that the canonical trace kills the antisymmetriser $(1^3)$, which [the three-strand computation](#meqou-geometry-and-mass:prop:convention-d-kills-antisymmetriser) derives directly from the Markov conditions.

**Step 3: the trace.** Split the sum by stratum:

$$
\mathrm{tr}_M(\beta) = \sum_{\lambda\in\Lambda^2(12)} y_\lambda\chi^\lambda_q(\beta) + \sum_{\ell(\lambda)\ge3} y_\lambda\chi^\lambda_q(\beta).
$$

By Step 2 every term of the second sum is $0 \cdot \chi^\lambda_q(\beta) = 0$, so the first sum is $\mathrm{tr}_M(\beta)$. The partitions of $12$ with at most two rows are $(12 - k, k)$ for $0 \le k \le 6$, seven of the $77$, so the other $70$ drop out. ∎
