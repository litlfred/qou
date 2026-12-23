*Let $R$ be a commutative ring, $q \in R^\times$, and $H_n = H_n(R, q)$.*

1. *Suppose $H_n$ splits, that is, $H_n \cong \prod_\lambda \mathrm{End}(R^{d_\lambda})$, and let $\chi^\lambda$ be the character of block $\lambda$. Then every linear map $\tau : H_n \to R$ with $\tau(xy) = \tau(yx)$ and $\tau(\mathbf{1}) = 1$ has the form $\tau = \sum_\lambda y_\lambda\, \chi^\lambda$, and*

$$
  \sum_{\lambda} d_\lambda\, y_\lambda = 1 .
$$

2. *Let $\tau = \mathrm{tr}_M$ be the Markov trace with parameter $z = q^3/(q^2+1)$, and let $1 - q^m$ be a unit of $R$ for every $m \ge 1$; over a field this says that $q$ is not a root of unity. Then $\lambda$ runs over the partitions of $n$, the dimension $d_\lambda = f^\lambda$ is the number of standard Young tableaux of shape $\lambda$, and the weights are $y_\lambda(q) = s_\lambda(q, q^{-1})/[2]_q^{\,n}$, where $s_\lambda$ is the Schur polynomial.*
3. *These numbers satisfy $\sum_{\lambda \vdash n} f^\lambda\, y_\lambda(q) = 1$ for every $q$ with $[2]_q$ invertible, roots of unity included.*

Over a field of characteristic $0$ the splitting in (1) holds when
$q^{2k} \neq 1$ for $1 \le k \le n$, by [the semisimplicity criterion](#prop:hecke-semisimple-criterion) (ii), with the blocks
labelled by the partitions of $n$ and $d_\lambda = f^\lambda$. So the weights
$y_\lambda$ partition the total Markov weight $\mathrm{tr}_M(\mathbf{1}) = 1$
among the irreducibles.

The normalization's role in the descent decomposition of mass, the
scale-versus-weight distinction, and the :refterm[classical limit]{#classical-limit-functor} are collected in
[the Wedderburn trace-identity context](#rem:wedderburn-trace-identity-context).
