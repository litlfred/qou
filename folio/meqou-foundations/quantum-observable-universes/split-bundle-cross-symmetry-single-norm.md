Let $R$ be a commutative ring and consider the trace-zero subspace $V_0 = \{y \in R^5 : \sum_{i=0}^4 y_i = 0\}$ of a $(3, 2)$ split five-strand bundle, where coordinates $0, 1, 2$ index the rank-$3$ block and coordinates $3, 4$ index the rank-$2$ block. Let $S_5$ act by $(g \cdot y)_i = y_{g^{-1}(i)}$, let $B$ be a symmetric bilinear form on $V_0$, and put $\ell_{ij} := B(e_i - e_j, e_i - e_j)$. Define the cleared root and Levi-grading vectors in $V_0$:
$$
  C_2 := e_0 - e_1,
  \qquad
  T_2 := e_3 - e_4,
  \qquad
  Y_6 := (-2, -2, -2, 3, 3).
$$

Assume $B$ is invariant under the block-preserving subgroup $S_3 \times S_2$.

1. *(Three free invariants.)* The squared edge lengths $\ell_{ij}$ take a single value $a$ on all distinct rank-$3$ pairs, a single value $b$ on the rank-$2$ pair, and a single value $m$ on all mixed pairs. They determine $2B$ via $2 B(x, y) = -\sum_{i,j} x_i y_j\,\ell_{ij}$, and
$$
  B(C_2, C_2) = a,
  \qquad
  B(T_2, T_2) = b,
  \qquad
  2 B(Y_6, Y_6) = 2(36 m - 12 a - 9 b).
$$
2. *(Realizability.)* For every triple $(a, b, m) \in R^3$, there exists an $(S_3 \times S_2)$-invariant symmetric bilinear form on $V_0$ whose edge lengths on the three pair classes equal $2a$, $2b$, and $2m$.
3. *(Single cross-block symmetry collapses all norms.)* Suppose $B$ is also invariant under at least one permutation $g \in S_5$ sending some coordinate $c \in \{0, 1, 2\}$ into $\{3, 4\}$. Then $a = b = m$, so $B(C_2, C_2) = B(T_2, T_2)$; if $2$ is not a zero divisor in $R$, then $B(Y_6, Y_6) = 15\,B(T_2, T_2)$. In any ring where $36$ is a unit (writing $C = C_2/2$, $T = T_2/2$, $Y = Y_6/6$), this yields $B(C, C) = B(T, T)$ and $3 B(Y, Y) = 5 B(T, T)$, giving the scale-free split norm ratio $B(T, T) / (B(T, T) + B(Y, Y)) = \tfrac38$.
4. *(Cell-sum invariance.)* If $B = \sum_{c \in S} F_c$ is a finite sum of forms over a cell set $S$ and a bijection $e : S \xrightarrow{\sim} S$ satisfies $F_{e(c)}(g \cdot x, g \cdot y) = F_c(x, y)$ for all $c \in S$ and $x, y \in V_0$, then $B$ is $g$-invariant.
