The family gives a contracting homotopy, as in \cite[§9.2]{weibel1994}. Write $b = \sum_j (-1)^j d_j$ on $C_n(A)$: $d_j$ multiplies the entries in places $j$ and $j+1$, and $d_n$ multiplies the last entry into the first from the left. Define
$$
  s(m \otimes x_1 \otimes \cdots \otimes x_n) = \sum_i m a_i \otimes b_i \otimes x_1 \otimes \cdots \otimes x_n .
$$
We claim $bs + sb = \mathrm{id}$ on $C_n(A)$ for $n \ge 1$. Let $c = m \otimes x_1 \otimes \cdots \otimes x_n$.

* $d_0 s(c) = \sum_i m a_i b_i \otimes x_1 \otimes \cdots = c$, since $\sum_i a_i b_i = 1$.
* $d_1 s(c) = s(d_0 c)$: the two sides are $\sum_i m a_i \otimes b_i x_1 \otimes \cdots$ and $\sum_i m x_1 a_i \otimes b_i \otimes \cdots$, which agree by applying $(p, q) \mapsto m p \otimes q \otimes x_2 \otimes \cdots$ to the identity in $A \otimes_R A$.
* $d_{j+1} s = s\, d_j$ for $j \ge 1$, since $s$ only inserts entries in front of $x_1$; for the last face, $x_n$ is multiplied into $m a_i$ from the left on both sides.

In $bs(c) + sb(c)$ the terms $(-1)^{j+1} d_{j+1} s(c)$ and $(-1)^j s(d_j c)$ cancel for $j \ge 0$, leaving $d_0 s(c) = c$. So a cycle $z$ of positive degree is the boundary $z = b(sz)$, and $HH_n(A) = 0$ for $n \ge 1$. Only $R$-linearity is used.

For $\operatorname{End}_R(R^m)$, $m \ge 1$, fix $j_0$ and take $a_j = e_{j j_0}$, $b_j = e_{j_0 j}$ in matrix units: $\sum_j e_{jj} = 1$ and $\sum_j x e_{j j_0} \otimes e_{j_0 j} = \sum_{j,k} x_{kj}\, e_{k j_0} \otimes e_{j_0 j} = \sum_k e_{k j_0} \otimes e_{j_0 k} x$. For $m = 0$ the algebra is zero. For a finite product, place the family of each factor in its own coordinate.
