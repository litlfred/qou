Let $R$ be a commutative ring in which $2$ is not a zero divisor, and let $e_0, \dots, e_4$ be the standard basis of the $(3, 2)$ split bundle $R^5$ (rank-$3$ block $\{0, 1, 2\}$, rank-$2$ block $\{3, 4\}$). Define the cleared coordinate vectors in $R^5$:
$$
  C_2 = e_0 - e_1,
  \quad
  T_2^{-} = e_3 - e_4,
  \quad
  T_2^{+} = e_3 + e_4,
  \quad
  X_3 = -(e_0 + e_1 + e_2),
  \quad
  Y_6 = 3 T_2^{+} + 2 X_3.
$$
Let $\rho \in \mathrm{GL}_5(R)$ be the reflection fixing $e_0, e_1, e_2$ and sending $e_3 \mapsto -e_4$, $e_4 \mapsto -e_3$; then $\rho(T_2^{+}) = -T_2^{+}$ while $\rho$ fixes $C_2$, $T_2^{-}$, and $X_3$. Let $B$ be a symmetric bilinear form on all of $R^5$ invariant under both $S_3 \times S_2$ and $\rho$.

1. *(Four free invariants.)* Putting $p = B(e_0, e_0)$, $r = B(e_0, e_1)$, $s = B(e_3, e_3)$, and $t = B(e_3, e_4)$, one has $B(T_2^{+}, X_3) = 0$ and
$$
  \begin{aligned}
    B(C_2, C_2) &= 2(p - r), & B(T_2^{-}, T_2^{-}) &= 2(s - t), \\
    B(T_2^{+}, T_2^{+}) &= 2(s + t), & B(X_3, X_3) &= 3(p + 2r).
  \end{aligned}
$$
Conversely, every quadruple $(p, r, s, t) \in R^4$ arises from such a form.
2. *(One cross-block permutation collapses $B$ to the diagonal Euclidean form.)* If $B$ is additionally invariant under at least one permutation $g \in S_5$ mapping some $c \in \{0, 1, 2\}$ into $\{3, 4\}$, then $B(x, y) = p \sum_{i=0}^4 x_i y_i$ for all $x, y \in R^5$. Consequently,
$$
  B(C_2, C_2) = B(T_2^{-}, T_2^{-}) = B(T_2^{+}, T_2^{+}),
  \qquad
  2 B(X_3, X_3) = 3 B(T_2^{+}, T_2^{+}),
  \qquad
  B(Y_6, Y_6) = 15 B(T_2^{+}, T_2^{+}).
$$
3. *(Permutations alone do not suffice without $\rho$.)* For any $a, b \in R$, the $S_5$-invariant form $B_{a,b}(x, y) = a \sum_i x_i y_i + b (\sum_i x_i)(\sum_i y_i)$ satisfies $B_{a,b}(T_2^{-}, T_2^{-}) = 2a$, $B_{a,b}(T_2^{+}, T_2^{+}) = 2a + 4b$, and $B_{a,b}(Y_6, Y_6) = 30a$, so $B(T_2^{-}, T_2^{-})$ and $B(T_2^{+}, T_2^{+})$ remain independent unless $b = 0$.
