The :refterm[categorical Fourier transform]{#meqou-foundations:categorical-fourier} sorts the $q$-heat equation by the Peter--Weyl isotypic components of $\mathrm{Rep}(\mathrm{SU}_q(2))$, indexed by the irreducible Wedderburn blocks $V_\lambda$ of the Hecke algebra $H_n(q)$, equivalently by partitions $\lambda \vdash n$. On each block a central Jucys--Murphy element, read as the Reeb part of the $q$-Laplacian, has an explicit eigenvalue $\mu_\lambda(q)$; the resulting decomposition of the $q$-heat flow is a separate result.

**Explicit content-Casimir formula.** Let $K$ be a commutative ring and $n \geq 1$. Let $q \in K$ be a unit such that $1 + q^2 + \cdots + q^{2(k-1)}$ is a unit for $1 \leq k \leq n$; if $K$ is a field of characteristic zero, every $q \neq 0$ that is not a root of unity has this property, and so has $q = 1$. For $x \in \mathbb{Z}$ let $[x]_q$ be the [symmetric $q$-integer](#meqou-foundations:def:q-step), with $(q - q^{-1})\,[x]_q = q^x - q^{-x}$. For a partition $\lambda \vdash n$ with cell contents $c(\square) = j - i$ put
$$
  \mu_\lambda(q) = \sum_{\square \in \lambda}  [c(\square)]_q \, [c(\square) + 1]_q .
$$
Let $L_0 = 1$ and $L_{k+1} = \sigma_k L_k \sigma_k$ be the Jucys--Murphy elements of $H_n(q)$.

1. There is exactly one element $\Delta_\xi^{(q)} \in H_n(q)$ that acts on the Wedderburn block $V_\lambda$ by the scalar $\mu_\lambda(q)$, for every $\lambda \vdash n$. It is central.
2. The $L_k$ are invertible, $L_k$ acts on the seminormal basis vector of a tableau by $q^{2c}$, where $c$ is the content of the cell containing $k+1$, and
$$
  (q - q^{-1})^2\, \Delta_\xi^{(q)} = \sum_{k=0}^{n-1} \bigl( q\,L_k + q^{-1} L_k^{-1} - (q + q^{-1}) \bigr).
$$

So $\Delta_\xi^{(q)}$ is given by the sum on the right whenever $q - q^{-1}$ is a unit. Its reading as the Reeb part of the $q$-Laplacian, through full twists and Reeb holonomy, is [the Reeb reading of the content-Casimir eigenvalue](#rem:q-heat-kernel-peter-weyl-reeb-reading).
