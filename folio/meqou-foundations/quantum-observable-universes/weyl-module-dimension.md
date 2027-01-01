*(i) Let $q \in \mathbb{C}^{\times}$ not be a root of unity, and let $V_\lambda^{\mathfrak{gl}_N}$ be the irreducible $\mathcal{U}_q(\mathfrak{gl}_N)$-module that a partition $\lambda$ of $n \ge 1$ labels in $V^{\otimes n}$, $V = \mathbb{C}^N$, by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality). Its dimension is the number of semistandard :refterm[Young tableaux]{#meqou-annexes:young-tableau} of shape $\lambda$ with entries in $\{1, \dots, N\}$, and*

$$
  \dim V_\lambda^{\mathfrak{gl}_N} = \prod_{\square \in \lambda} \frac{N + c(\square)}{h(\square)} ,
$$

*where $c(\square)$, the column index minus the row index, is the content of the box $\square$ and $h(\square)$ is its hook length. In particular the dimension does not depend on $q$. A partition with more than $N$ rows labels no module; with $V_\lambda^{\mathfrak{gl}_N} = 0$ for it, both statements still hold, and the dimension is $0$.*

*(ii) Let $R$ be a commutative ring, $q \in R^{\times}$ and $n \ge 1$ such that $1 + q^2 + \cdots + q^{2(k-1)}$ is a unit for $2 \le k \le n$; for $q = 1$ this says that $n!$ is a unit. Let $V = R^N$, let $b$ be a standard tableau of shape $\lambda$, and let $E^\lambda_{bb} \in H_n(q)$ be the idempotent that [the seminormal splitting](#prop:hecke-semisimple-criterion) sends to the projection onto the basis vector of $b$. Then $E^\lambda_{bb} V^{\otimes n}$ is a free $R$-module. Its rank is the same number of semistandard tableaux, and so the same product.*
