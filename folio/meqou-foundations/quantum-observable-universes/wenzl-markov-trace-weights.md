Let $K$ be any commutative ring and let $q \in K^\times$ be a unit such that $1 - q^m \in K^\times$ for every $m \neq 0$. Set $Q = q^2$, let $\mathrm{tr}$ be the normalised [Jones--Markov trace](#thm:markov-trace-ring-level) on $H_n(K, q)$ with parameter $z \in K$, and let $X \in K$ satisfy $X(1 - Q + q z) = q z$ \cite{wenzl1988,orellana1998,chlouveraki2016}.

Then a family of coefficients $\{y_\lambda\}_{\lambda \vdash n}$ satisfies $\mathrm{tr}(x) = \sum_{\lambda \vdash n} y_\lambda\, \chi^\lambda(x)$ for all $x \in H_n(K, q)$ if and only if every $y_\lambda$ equals the normalised hook-content product

$$
  y_\lambda \;=\; \frac{s_{\lambda, X}(Q)}{\sum_{\mu \vdash n} d_\mu\, s_{\mu, X}(Q)},
  \qquad
  s_{\lambda, X}(Q) \;=\; Q^{n(\lambda)} \prod_{x \in \lambda} \frac{1 - X\, Q^{c(x)}}{1 - Q^{h(x)}},
$$

where $d_\mu$ is the number of standard Young tableaux of shape $\mu$, $c(x)$ and $h(x)$ are the content and hook length of the box $x$, and $n(\lambda) = \sum_i (i - 1)\lambda_i$. At integer levels $X = Q^r$ ($r \ge 1$), corresponding to $q z = Q^r(1 - Q)/(1 - Q^r)$, $s_{\lambda, Q^r}(Q)$ is the principal specialisation $s_\lambda(1, Q, \dots, Q^{r-1})$.
