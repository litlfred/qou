The idea is that the series $\mathcal{E}_q(p) = p + \tfrac{1}{[2]_q!}p^2 + \cdots$ is $p$ plus terms that, in each degree, see only lower-degree parts of $p$. Reading $\mathcal{E}_q(p)$ one degree at a time therefore recovers $p$ one degree at a time. Primitivity is used only through its consequence that $p$ has no degree-$0$ component, and commutativity of the product is not used at all.

Write $p_d$ for the degree-$d$ component of $p \in \widehat{\mathcal{H}}_q$. The product is graded, so $(xy)_d = \sum_{i + j = d} x_i\, y_j$.

**Powers see only lower degrees.** For every $n$, the component $(p^n)_j$ depends only on $p_0, \ldots, p_j$: this holds for $n = 0$, and $(p \cdot p^n)_j = \sum_{i + k = j} p_i\, (p^n)_k$ involves only $p_i$ and $(p^n)_k$ with $i, k \leq j$. If moreover $p_0 = 0$, then $(p^m)_0 = p_0\,(p^{m-1})_0 = 0$ for $m \geq 1$, so a power $p^m$ with $m \geq 1$ has no degree-$0$ part either.

**The key step.** Let $p, p'$ have no degree-$0$ part and agree in all degrees below $d$. For $n \geq 2$,

$$
  (p^n)_d \;=\; \sum_{i + k = d} p_i\, (p^{n-1})_k .
$$

The term with $i = 0$ vanishes because $p_0 = 0$, and the term with $k = 0$ vanishes because $(p^{n-1})_0 = 0$. Every other term has $i < d$ and $k < d$, where $p_i = p'_i$ and, by the previous paragraph, $(p^{n-1})_k = (p'^{\,n-1})_k$. Hence $(p^n)_d = (p'^{\,n})_d$. Only $n \leq d$ contributes to the degree-$d$ part of the series, since $p^n$ starts in degree $n$, which is why the series converges.

**Uniqueness.** Let $\ell_1, \ell_2$ have no degree-$0$ part and $\mathcal{E}_q(\ell_1) = \mathcal{E}_q(\ell_2)$. The equality $(\ell_1)_d = (\ell_2)_d$ follows by induction on $d$. In degree $0$ both vanish. In degree $d \geq 1$, assume agreement below $d$ and compare the degree-$d$ parts of the two series. The terms $n = 0$ agree trivially, and the terms $n \geq 2$ agree by the key step. What remains is the term $n = 1$, whose coefficient is $1/[1]_q! = 1$, so $(\ell_1)_d = (\ell_2)_d$. An element of $\widehat{\mathcal{H}}_q$ is determined by its components, so $\ell_1 = \ell_2$. A primitive has vanishing counit, which is its degree-$0$ component, so the statement about primitives is a special case.
