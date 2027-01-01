Let $R$ be any commutative ring, let $n \ge 0$, and let $Q, X \in R$ be elements such that $1 - Q^h$ is a unit in $R$ for every $1 \le h \le n$. For each partition $\mu \vdash n$, write $f^\mu$ for the number of standard Young tableaux of shape $\mu$ and $s_{\mu, X}(Q) = Q^{n(\mu)} \prod_{x \in \mu} (1 - X Q^{c(x)})/(1 - Q^{h(x)})$ for the hook-content product \cite{macdonald1995,stanley1999,wenzl1988}. Then:

1. **Hook-content telescope.**

$$
  (1 - Q)^n \sum_{\mu \vdash n} f^\mu\, s_{\mu, X}(Q) \;=\; (1 - X)^n.
$$

2. **Closed-form Markov/Ocneanu weights.** When $Q = q^2$ with $q$ and $1 - Q^h$ ($1 \le h \le n$) invertible and $X(1 - Q + q z) = q z$ (with $1 - Q + q z$ and $1 - X$ invertible), the Markov trace weights take the single-product form

$$
  y_\lambda \;=\; Q^{n(\lambda)} \cdot \frac{(1 - Q)^n}{(1 - X)^n} \cdot \prod_{x \in \lambda} \frac{1 - X Q^{c(x)}}{1 - Q^{h(x)}},
  \qquad
  \sum_{\lambda \vdash n} f^\lambda\, y_\lambda = 1.
$$
