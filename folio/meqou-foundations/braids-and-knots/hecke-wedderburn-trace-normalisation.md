*Let $R$ be a commutative ring, $q \in R^\times$, and $H_n = H_n(R, q)$.*

1. *Suppose $H_n$ splits as a product of matrix algebras, $H_n \cong \prod_\lambda \mathrm{End}_R(R^{d_\lambda})$, with block characters $\chi^\lambda$. Then every cyclic $R$-linear map $\tau \colon H_n \to R$ with $\tau(xy) = \tau(yx)$ and $\tau(\mathbf{1}) = 1$ expands as $\tau = \sum_\lambda y_\lambda\,\chi^\lambda$, and its weights satisfy*
   $$\sum_{\lambda} d_\lambda\,y_\lambda = 1.$$
2. *If $[2]_q = q + q^{-1}$ and the sums $1 + q^2 + \cdots + q^{2(k-1)}$ ($2 \le k \le n$) are units in $R$, then $H_n$ splits over partitions $\lambda \vdash n$ with $d_\lambda = f^\lambda$ (the number of standard Young tableaux of shape $\lambda$) by [the semisimplicity criterion](#prop:hecke-semisimple-criterion), and the Markov trace $\mathrm{tr}_M$ with $z = q^3/(q^2+1)$ has weights $y_\lambda(q) = s_\lambda(q, q^{-1}) / [2]_q^n$.*
3. *These weights satisfy $\sum_{\lambda \vdash n} f^\lambda\,y_\lambda(q) = 1$ for every unit $q$ with $[2]_q \in R^\times$, roots of unity included.*

The weights $y_\lambda$ partition the total Markov weight $\mathrm{tr}_M(\mathbf{1}) = 1$ among the Wedderburn blocks.
