*Let $R$ be a commutative ring, $t \in R$, and let $P(t) = \sum_{w \in S_3} t^{\ell(w)}$, where $\ell$ is the number of inversions.*

1. *$P(t) = 1 + 2t + 2t^2 + t^3 = (1 + t)(1 + t + t^2)$, and*

$$
  t^3(t - 1)^3\,P(t) = (t^3 - 1)(t^3 - t)(t^3 - t^2).
$$

2. *The matrices $T_1 = \begin{pmatrix} t & 0 \\ t & -1 \end{pmatrix}$ and $T_2 = \begin{pmatrix} -1 & 1 \\ 0 & t \end{pmatrix}$ satisfy $(T_i - t)(T_i + 1) = 0$ and $T_1T_2T_1 = T_2T_1T_2$.*
3. *At $t = 2$: $1 + t + t^2 = 7$, $P(t) = 21$, $t^3(t - 1)^3 = 8$, and the right-hand side of item 1 is $168$.*

When $t$ is a prime power, the right-hand side in item 1 is the order of $\mathrm{GL}_3(\mathbb{F}_t)$ and $t^3(t - 1)^3$ is the order of its subgroup $B$ of upper triangular matrices, so $P(t)$ is the number of complete flags in $\mathbb{F}_t^3$. By [Iwahori's theorem](#prop:hecke-algebra-of-flags) \cite{iwahori1964} the Hecke algebra with relation $(T_i - t)(T_i + 1) = 0$ is then the algebra of the operators on the functions on these flags that commute with $\mathrm{GL}_3(\mathbb{F}_t)$. At $t = 2$ the flags are the $21$ incident pairs of a point and a line in the Fano plane, which has $7$ points and $7$ lines, and $\mathrm{GL}_3(\mathbb{F}_2) \cong \mathrm{PSL}(2, 7)$ has order $168$.

> **Scope.** Lean proves item 1 over every commutative ring, item 3, and the matrix relations of item 2 for $t > 1$ with $2t < 3$ in a strictly ordered commutative ring. The general case of item 2 is the direct computation in the proof. That $P(t)$ counts the flags, and the statement on the Hecke algebra, are proved [for every dimension](#prop:hecke-algebra-of-flags). The orders of $\mathrm{GL}_3(\mathbb{F}_t)$ and $B$ and the isomorphism with $\mathrm{PSL}(2, 7)$ are classical and are quoted. The Hecke algebra has dimension $6$; it records the double cosets of $B$ and not the group of order $168$. In the balanced form used in this paper, $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, one has $T_i = q\sigma_i$ and $t = q^2$, so the point $t = 2$ is $q^2 = 2$ and not a value singled out by the model. No passage from it to a colour symmetry is constructed. The related premise class in the Lean development states only that the parameter is $2$ and that the two counts are $21$ and $168$; it holds for the integer $2$ and says nothing about colour.
