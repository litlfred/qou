Let $K$ be a linearly ordered commutative ring, let $m$ be a natural number, write $u \cdot v = \sum_{k=1}^{m} u_k v_k$ for $u, v \in K^m$, and let $\iota$ be a finite nonempty set. Fix costs $c_i \in K$ and vectors $x_i \in K^m$ for $i \in \iota$, and define the *dual function*
$$
  g(\mu) = \min_{i \in \iota}\, \bigl( c_i - \mu \cdot x_i \bigr), \qquad \mu \in K^m .
$$
Call $i$ *active* at $\mu$ when $g(\mu) = c_i - \mu \cdot x_i$, and define the *cell* of $i$ as
$$
  \mathcal{C}_i = \{\, \nu \in K^m : c_i - \nu \cdot x_i < c_j - \nu \cdot x_j \text{ for every } j \ne i \,\} .
$$

1. For every $\mu$ and $i$, $g(\mu) \le c_i - \mu \cdot x_i$, and some $i$ is active at $\mu$.
2. *(Concavity.)* If $a, b \in K$ with $a, b \ge 0$ and $a + b = 1$, then $a\, g(\mu) + b\, g(\nu) \le g(a \mu + b \nu)$ for all $\mu, \nu$.
3. *(Supergradient.)* If $i$ is active at $\mu$, then for every $\nu \in K^m$
$$
  g(\nu) \;\le\; g(\mu) + (\nu - \mu) \cdot (-x_i) .
$$
In particular $g(\mu^\star) - g(\mu) \le (\mu^\star - \mu) \cdot (-x_i)$ for every $\mu^\star$, and $(\mu^\star - \mu) \cdot (-x_i) > 0$ whenever $g(\mu) < g(\mu^\star)$.
4. *(A Polyak-type step.)* Let $i$ be active at $\mu$, let $\mu^\star \in K^m$, put $d = -x_i$, and let $s \in K$ with $s > 0$ and
$$
  s\, (d \cdot d) < 2\,\bigl( g(\mu^\star) - g(\mu) \bigr) .
$$
Then $(\mu + s d - \mu^\star) \cdot (\mu + s d - \mu^\star) < (\mu - \mu^\star) \cdot (\mu - \mu^\star)$.
5. If $\nu \in \mathcal{C}_i$, then $i$ is active at $\nu$.

Part 4 says that a step from $\mu$ along the negative of the vector of an active index moves strictly closer, in the squared Euclidean form, to $\mu^\star$ whenever the step length $s$ is small against the gain $g(\mu^\star) - g(\mu)$ in the stated sense; it follows at once that the hypothesis forces $g(\mu^\star) > g(\mu)$, since $s\,(d \cdot d) \ge 0$. On $\mathcal{C}_i$ the index $i$ is the only active one, which follows at once from the definition of the cell together with part 5.
