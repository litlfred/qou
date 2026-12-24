Let $R$ be a commutative ring with $1 \neq 0$, let $k_1, \dots, k_r \in \{1, \dots, n\}$, and let $w \in S_n$. Let $B_w$, $x^T$ and $\pi_w$ be as for
[standard column sequences](#prop:demazure-standard-columns).

*The module.* The $R$-module $M = \Lambda^{k_1}(R^n) \otimes \dots \otimes \Lambda^{k_r}(R^n)$ has the basis
$e_T = e_{C_1} \otimes \dots \otimes e_{C_r}$, where $T = (C_1, \dots, C_r)$ runs over the sequences of subsets of $\{1, \dots, n\}$ with
$\lvert C_j \rvert = k_j$. Give $e_T$ the weight $x^T$. Let
$$
  e_w = \bigotimes_{j=1}^{r} \bigl( e_{w(1)} \wedge \dots \wedge e_{w(k_j)} \bigr) ,
$$
and let $b$ be the upper triangular $n \times n$ matrix whose entries $b_{il}$, $i \leq l$, are independent variables. The vector $b \cdot e_w$ has
coordinates in $R[b_{il}]$. The *Demazure module* $V_w \subseteq M$ is the $R$-span of its coefficients: one vector of $M$ for each monomial in the
$b_{il}$. If the $k_j$ are the column lengths of a partition $\lambda$, write $V_w(\lambda)$ for $V_w$.

1. *The coordinates at the $e_T$ with $T \in B_w$ give an isomorphism $V_w \to R^{B_w}$. So $V_w$ is free of rank $\lvert B_w \rvert$.*
2. *$V_w$ is the direct sum of its weight parts. The part of weight $x^\nu$ is free, and its rank is the coefficient of $x^\nu$ in
   $\pi_w\bigl(\prod_j x_1 \cdots x_{k_j}\bigr)$. So the character of $V_w(\lambda)$ is $D_w(\lambda)$.*
3. *If $R$ is an infinite domain, then a linear form on $M$ is zero on $V_w$ exactly when it is zero on $b \cdot e_w$ for every upper triangular $b$ over $R$
   without zeros on the diagonal. So if $R$ is an infinite field, $V_w$ is the span of the orbit of $e_w$ under the upper triangular group.*
