Let $K$ be a commutative ring, $s \in K$ a unit and $q = s^2$. Let $H_n$ be the [Hecke algebra](#prop:murphy-basis) with $(T_i - q)(T_i + 1) = 0$, and put $g_i = s^{-1}T_i$, so that $g_i^2 = (s - s^{-1})\,g_i + 1$.

Let $\lambda$ be a partition of $n$, with its cells numbered along the rows. The content of the cell in row $i$ and column $j$ is $c = j - i$. Put
$$
  x_\lambda = \sum_{u \in \mathfrak S_\lambda} T_u , \qquad
  y_\lambda = \sum_{v \in \mathfrak S_{\lambda'}} (-q)^{-\ell(v)}\,T_v , \qquad
  e_\lambda = x_\lambda\, T_w\, y_\lambda\, T_w^{-1} .
$$
Here $\mathfrak S_\lambda$ preserves the rows of $\lambda$, and $\lambda'$ is the transpose. The permutation $w$ sends the number of a cell of $\lambda'$ to the number of the same cell in $\lambda$. Let $L_1 = 1$ and $L_{k+1} = g_k L_k g_k$ be the multiplicative Jucys–Murphy elements. Their product $L_1 L_2 \cdots L_n$ is the full twist.

1. *$e_\lambda e_\mu = 0$ for $\lambda \ne \mu$, and $e_\lambda^2 = \alpha_\lambda e_\lambda$ for some $\alpha_\lambda \in K$.*
2. *The coefficient of $1$ in $e_\lambda$ is $1$.* So $e_\lambda \ne 0$ in every ring $K \ne 0$, also when $q$ is a root of unity.
3. *The full twist acts on $e_\lambda$ by a power of $q$, and the sums of the $L_k$ and of their inverses act by sums over the cells:*
$$
  L_1 \cdots L_n\, e_\lambda = q^{\,\sum_c c}\, e_\lambda , \qquad
  \sum_k L_k^{\pm1}\, e_\lambda = \Bigl(\sum_c q^{\pm c}\Bigr)\, e_\lambda .
$$
4. *If $1 - s^k$ is a unit for every $k \ne 0$, then $\alpha_\lambda$ is a unit. Then $\alpha_\lambda^{-1}e_\lambda$ is an idempotent, and it is equivalent to the idempotent of the first standard tableau of shape $\lambda$.*

This is the work of Aiston and Morton \cite{aiston-morton-1997}, who adapt a construction of Gyoja \cite{gyoja1986} and take rational functions of $s$ and two more variables. The proof below does not divide by $1 + q$, so parts 1 to 3 hold over every commutative ring in which $s$ is a unit.

*Example.* For $\lambda = (2, 1)$ the contents are $0, 1, -1$. The full twist acts by $1$, and $\alpha_\lambda = q^{-1}(1 + q + q^2)$. At a primitive third root of unity $e_\lambda$ is not zero and its square is zero.
