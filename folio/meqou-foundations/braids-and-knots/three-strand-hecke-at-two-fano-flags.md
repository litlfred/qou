*Let $R$ be a commutative ring, $t \in R$, and let $P(t) = \sum_{w \in S_3} t^{\ell(w)}$, where $\ell(w)$ denotes the number of inversions of $w \in S_3$. Then:*

1. *$P(t) = 1 + 2t + 2t^2 + t^3 = (1 + t)(1 + t + t^2)$, and*
   $$
     t^3 (t - 1)^3\,P(t) \;=\; (t^3 - 1)(t^3 - t)(t^3 - t^2).
   $$
2. *The $2 \times 2$ operators $T_1 = \begin{pmatrix} t & 0 \\ t & -1 \end{pmatrix}$ and $T_2 = \begin{pmatrix} -1 & 1 \\ 0 & t \end{pmatrix}$ over $R$ satisfy $(T_i - t)(T_i + 1) = 0$ ($i = 1, 2$) and $T_1 T_2 T_1 = T_2 T_1 T_2$.*
3. *At $t = 2 \in R$: $1 + t + t^2 = 7$, $P(2) = 21$, $t^3 (t - 1)^3 = 8$, and $(2^3 - 1)(2^3 - 2)(2^3 - 2^2) = 168$.*

When $t$ is a prime power, $(t^3 - 1)(t^3 - t)(t^3 - t^2)$ is the order of $\mathrm{GL}_3(\mathbb{F}_t)$ and $t^3(t - 1)^3$ is the order of its subgroup $B$ of upper-triangular matrices, so $P(t)$ is the number of complete flags in $\mathbb{F}_t^3$. By [Iwahori's complete-flag theorem](#prop:hecke-algebra-of-complete-flags) \cite{iwahori1964}, the Hecke algebra ([Hecke normal form](#def:hecke-normal-form)) with relation $(T_i - t)(T_i + 1) = 0$ is then the algebra of operators on flag functions that commute with $\mathrm{GL}_3(\mathbb{F}_t)$. At $t = 2$ the flags are the $21$ incident pairs of a point and a line in the Fano plane ($7$ points and $7$ lines), and $\mathrm{GL}_3(\mathbb{F}_2) \cong \mathrm{PSL}(2, 7)$ has order $168$.

> **Scope.** Lean proves items 1 and 2 over every commutative ring, and item 3. That $P(t)$ counts the flags, and the statement on the Hecke algebra, are proved [for every dimension](#prop:hecke-algebra-of-complete-flags). The orders of $\mathrm{GL}_3(\mathbb{F}_t)$ and $B$ and the isomorphism with $\mathrm{PSL}(2, 7)$ are classical and are quoted. The Hecke algebra has dimension 6; it records the double cosets of B and not the group of order 168. In the balanced form used in this paper, $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, one has $T_i = q\sigma_i$ and $t = q^2$, so the point $t = 2$ is $q^2 = 2$ and not a value singled out by the model. No passage from it to an internal rank-three symmetry is constructed. The related premise class in the Lean development states only that the parameter is $2$ and that the two counts are $21$ and $168$; it holds for the integer $2$ and constructs no further symmetry.
