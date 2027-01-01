Let $R$ be a commutative ring and consider the trace-zero grading subspace $V_0 = \{y \in R^5 : \sum_{i=0}^4 y_i = 0\}$ of a $(3, 2)$ split five-strand bundle, where coordinates $0, 1, 2$ belong to the rank-$3$ block and coordinates $3, 4$ belong to the rank-$2$ block. A permutation $g \in S_5$ acts by $(g \cdot y)_i = y_{g^{-1}(i)}$ (any overall sign character on $g$ cancels in a bilinear form). Let $B$ be a symmetric bilinear form on $V_0$, write $\ell_{ij} := B(e_i - e_j, e_i - e_j)$, and define the fraction-free root and Levi-grading vectors in $V_0$:
$$
  C_2 := e_0 - e_1,
  \qquad
  T_2 := e_3 - e_4,
  \qquad
  Y_6 := (-2, -2, -2, 3, 3).
$$

Assume $B$ is invariant under the block-preserving Weyl subgroup $S_3 \times S_2$.

1. *(Three numbers.)* $\ell_{ij}$ takes one value $a$ on all distinct rank-$3$ pairs, one value $b$ on the rank-$2$ pair, and one value $m$ on all mixed pairs. They determine $2B$ via $2 B(x, y) = -\sum_{i,j} x_i y_j\,\ell_{ij}$, and
$$
  B(C_2, C_2) = a,
  \qquad
  B(T_2, T_2) = b,
  \qquad
  2 B(Y_6, Y_6) = 2(36 m - 12 a - 9 b).
$$
2. *(All three are free.)* For all $a, b, m \in R$ there exists an $(S_3 \times S_2)$-invariant symmetric bilinear form on $V_0$ taking edge-length values $2a$, $2b$, and $2m$.
3. *(One more symmetry leaves one number.)* Suppose $B$ is also invariant under at least one permutation $g \in S_5$ sending some rank-$3$ index $c \in \{0, 1, 2\}$ into $\{3, 4\}$. Then $a = b = m$, so $B(C_2, C_2) = B(T_2, T_2)$; if $2$ is not a zero divisor in $R$, then $B(Y_6, Y_6) = 15\,B(T_2, T_2)$. In any ring where $36$ is a unit (writing $C = C_2/2$, $T_3 = T_2/2$, and $Y = Y_6/6$), this says $B(C, C) = B(T_3, T_3)$ and $3 B(Y, Y) = 5 B(T_3, T_3)$.
4. *(Sums over a surface.)* Let $B = \sum_{c \in S} F_c$ be a finite sum of forms indexed by the cells $c$ of a surface, and let a bijection $e : S \xrightarrow{\sim} S$ satisfy $F_{e(c)}(g \cdot x, g \cdot y) = F_c(x, y)$ for all $c, x, y$. Then $B$ is $g$-invariant; a single cell form $F_c$ may weigh the strands unequally.

> **Scope.** When the norms are positive real numbers and squared inverse-norm weights (couplings) are read as $1/B(\cdot, \cdot)$, the vectors $T_3$ and $Y$ are $B$-orthogonal because swapping coordinates $3$ and $4$ negates $T_3$ while fixing $Y$. Items 1 and 2 show that $(S_3 \times S_2)$-invariance alone leaves all three norms (and hence all three couplings) independent; item 3 shows that a single cross-block permutation reduces them to one scale with $B(T_3, T_3)/B(Y, Y) = \tfrac35$ and split norm ratio $B(T_3, T_3)/(B(T_3, T_3) + B(Y, Y)) = \tfrac38$. That such a cross-block symmetry acts on the physical norm form is a conditional hypothesis, not derived from $(S_3 \times S_2)$ invariance alone.
