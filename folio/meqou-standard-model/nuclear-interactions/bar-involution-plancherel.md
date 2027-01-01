Let $R$ be a commutative ring and $q \in R$ a unit. Write $[k]_q = q^{k-1} + q^{k-3} + \cdots + q^{1-k} = \sum_{i<k} q^{i}\,q^{-(k-1-i)}$ for the balanced quantum integer, so that $(q - q^{-1})[k]_q = q^k - q^{-k}$. For a partition $\lambda \vdash n$ let $[n]_q! = \prod_{k=1}^{n}[k]_q$ and let $H_\lambda(q) = \prod_{x \in \lambda}[h(x)]_q$ be the hook product, $h(x)$ the hook length of the cell $x$. Then:

1. (**Bar invariance**) $[n]_{q^{-1}}! = [n]_q!$ and $H_\lambda(q^{-1}) = H_\lambda(q)$; that is, both are fixed by the :refterm[bar-involution]{#meqou-foundations:bar-involution} $q \mapsto q^{-1}$.
2. (**Transpose-pair equality**) $|\lambda^T| = |\lambda|$ and $H_{\lambda^T}(q) = H_\lambda(q)$.

Consequently, wherever $H_\lambda(q)$ is invertible, the Plancherel weight
$$
  w_\lambda(q) \;=\; \frac{[n]_q!}{H_\lambda(q)^{2}}
$$
satisfies $w_\lambda(q^{-1}) = w_\lambda(q)$ and $w_{\lambda^T}(q) = w_\lambda(q)$.
