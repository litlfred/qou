Let $R$ be a :refterm[commutative ring]{#meqou-annexes:commutative-ring}, let $a, b \in R$, and let $M$ be an $R$-module with operators $\beta_1, \dots, \beta_{n-1}$ that satisfy the braid relations
$$
  \beta_i \beta_{i+1} \beta_i = \beta_{i+1} \beta_i \beta_{i+1}, \qquad \beta_i \beta_j = \beta_j \beta_i \quad (|i - j| > 1), \qquad (\beta_i - a)(\beta_i + b) = 0 .
$$
The example to keep in mind is $M = \tau(Y)^{\otimes n}$, for a strand $Y$ whose crossing has [two eigenvalues](#prop:two-eigenvalue-strand) $a$ and $-b$ and a braided :refterm[monoidal functor]{#meqou-annexes:monoidal-functor} $\tau$ to $R$-modules. Then $\beta_i$ is the crossing of the strands $i$ and $i + 1$. For a [Hecke strand](#def:hecke-strand), $a = rq$ and $b = rq^{-1}$.

For $p + j \le n$ let $K^{p,j}$ be the quotient of $M$ by the relations
$$
  \beta_i = a \quad (1 \le i < p), \qquad \beta_i = -b \quad (p < i < p + j) .
$$
So the first $p$ strands are on the *symmetric side*, and the next $j$ strands are on the *exterior side*. When $p + j = n$ and $M = \tau(Y)^{\otimes n}$, this is $S^p Y \otimes \Lambda^j Y$, where $S^p Y$ is the quotient of $\tau(Y)^{\otimes p}$ on which every crossing is $a$ and $\Lambda^j Y$ is the quotient of $\tau(Y)^{\otimes j}$ on which every crossing is $-b$.

The **:defterm[Koszul pair]{#koszul-pair}** consists of the two families of maps
$$
  d \colon K^{p,j} \to K^{p+1,j-1} \quad (j \ge 1), \qquad \partial \colon K^{p,j} \to K^{p-1,j+1} \quad (p \ge 1)
$$
that are induced by the operators
$$
  d = \sum_{i=0}^{j-1} (-1)^i\, a^{j-1-i}\, \beta_{p+1} \beta_{p+2} \cdots \beta_{p+i}, \qquad
  \partial = \sum_{i=0}^{p-1} b^{p-1-i}\, \beta_{p-1} \beta_{p-2} \cdots \beta_{p-i} .
$$
The map $d$ carries each strand of the exterior side in turn to the front of that side, and then counts it as symmetric. The map $\partial$ carries each strand of the symmetric side in turn to the end of that side, and then counts it as exterior.
