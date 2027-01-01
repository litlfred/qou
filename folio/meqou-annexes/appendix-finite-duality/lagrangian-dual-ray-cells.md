Let $K$ be a linearly ordered commutative ring.

1. For $s \in K$ with $s \ge 0$ and every natural number $n$,
$$
  2\,(1 + n s) + n (n - 1)\, s^2 \;\le\; 2\,(1 + s)^n .
$$
2. Let $n$ be a natural number and $\gamma, s, \kappa \in K$ with $4 s = \gamma^2$. If $\kappa\,(1 + s)^n \le n + 1$ and $32 < (n - 1)\,\gamma^4$, then $\kappa < 1$.
3. Let $n \ge 1$ be a natural number and $\gamma, s, p_1, p \in K$ with $4 s = \gamma^2$. If $(n + 1)\,\gamma^2 < 4$, $1 - s \le p_1$ and $p_1^{\,n} \le p$, then $1 < (n + 1)\, p$.

For the remaining parts let $c_i$, $x_i$, $g$, "active" and the cells $\mathcal{C}_i$ be as in Proposition \ref{prop:lagrangian-dual-function}, and let $\mu^\star \in K^m$. Parts 4 and 5 hold for any index set $\iota$, with $\mathcal{C}_i$ defined by the same strict inequalities; part 6 uses that $\iota$ is finite and nonempty.

4. *(Below $\mu^\star$.)* Let $a \in \iota$ with $c_a < c_j$ for every $j \ne a$ and $c_a - \mu^\star \cdot x_a \le c_j - \mu^\star \cdot x_j$ for every $j$. Then $t \mu^\star \in \mathcal{C}_a$ for every $t \in K$ with $0 \le t < 1$.
5. *(Beyond $\mu^\star$.)* Let $i \in \iota$ with $c_i - \mu^\star \cdot x_i \le c_j - \mu^\star \cdot x_j$ for every $j$ and $\mu^\star \cdot x_j < \mu^\star \cdot x_i$ for every $j \ne i$. Then $t \mu^\star \in \mathcal{C}_i$ for every $t \in K$ with $t > 1$.
6. *(Monotonicity on the segment.)* If $g(\nu) \le g(\mu^\star)$ for every $\nu \in K^m$, then $t \mapsto g(t \mu^\star)$ is monotone non-decreasing on $\{ t \in K : 0 \le t \le 1 \}$.

Part 1 is the binomial expansion of $(1 + s)^n$ truncated after the quadratic term. Parts 2 and 3 are stated with $s$ in the role of $\gamma^2/4$, written as $4 s = \gamma^2$ so that no division occurs. By Proposition \ref{prop:lagrangian-dual-function} (part 5), the conclusions of parts 4 and 5 say that $a$ is the unique active index at every $t\mu^\star$ with $0 \le t < 1$, and $i$ at every $t\mu^\star$ with $t > 1$ (uniqueness as remarked after Proposition \ref{prop:lagrangian-dual-function}).
