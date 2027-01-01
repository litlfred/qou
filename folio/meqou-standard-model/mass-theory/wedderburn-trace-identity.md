> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:hecke-wedderburn-trace-normalisation](#meqou-foundations:prop:hecke-wedderburn-trace-normalisation); here we record its Standard Model reading.

*Let $R$ be a commutative ring, $q \in R^\times$, and $H_n = H_n(R, q)$.*

1. *Suppose $H_n$ splits, that is, $H_n \cong \prod_\lambda \mathrm{End}(R^{d_\lambda})$, and let $\chi^\lambda$ be the character of block $\lambda$. Then every linear map $\tau : H_n \to R$ with $\tau(xy) = \tau(yx)$ and $\tau(\mathbf{1}) = 1$ has the form $\tau = \sum_\lambda y_\lambda\, \chi^\lambda$, and*

$$
  \sum_{\lambda} d_\lambda\, y_\lambda = 1 .
$$

2. *Let $\tau = \mathrm{tr}_M$ be the Markov trace with parameter $z = q^3/(q^2+1)$, and let $[2]_q = q + q^{-1}$ and the sums $1 + q^2 + \cdots + q^{2(k-1)}$ with $2 \le k \le n$ be units of $R$. Then $H_n$ splits, $\lambda$ runs over the partitions of $n$, the dimension $d_\lambda = f^\lambda$ is the number of standard Young tableaux of shape $\lambda$, and the weights are $y_\lambda(q) = s_\lambda(q, q^{-1})/[2]_q^{\,n}$, where $s_\lambda$ is the Schur polynomial.*
3. *These numbers satisfy $\sum_{\lambda \vdash n} f^\lambda\, y_\lambda(q) = 1$ for every $q$ with $[2]_q$ invertible, roots of unity included.*

The splitting in (2) is [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion) (ii).
The weights $y_\lambda$ partition the total Markov weight $\mathrm{tr}_M(\mathbf{1}) = 1$ among the
blocks.

The normalization's role in the descent decomposition of mass, the
scale-versus-weight distinction, and the :refterm[classical limit]{#meqou-foundations:classical-limit-functor} are collected in
[the Wedderburn trace-identity context](#rem:wedderburn-trace-identity-context).
