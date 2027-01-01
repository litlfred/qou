*Volume 0 core:* The ring-theoretic and combinatorial statement below is proved in full particle-free generality in [the $S_5$-invariant bilinear form uniqueness and split $(3, 2)$ norm ratios](#meqou-foundations:prop:s5-twisted-bilinear-form-lengths); this block records its Standard Model specialisation.

Let $R$ be a commutative ring and let $S_5$ act on the charge vectors $y \in R^5$ with $\sum_i y_i = 0$ by $g \cdot y = \operatorname{sgn}(g)\,(y \circ g^{-1})$, as in [the strand charges](#prop:strand-charges-are-holomorphic-differentials). Coordinates $0, 1, 2$ are the colour strands and $3, 4$ the isospin strands. Put
$$
  T = 6\,T_3 = (0, 0, 0, 3, -3), \qquad Y = (-2, -2, -2, 3, 3),
$$
so that $Y$ is six times hypercharge, and let $r = e_3 - e_4$. Let $B$ be a symmetric bilinear form on these vectors that does not change under $S_5$.

1. **One form up to scale.** $2B(x, y) = \bigl(\sum_i x_i y_i\bigr)\,B(r, r)$ for all charge vectors $x, y$.
2. **Lengths.** $2B(T, T) = 18\,B(r, r)$, $2B(Y, Y) = 30\,B(r, r)$ and $2B(T, Y) = 0$.
3. **Ratio.** If $2$ is not a zero divisor, then $5\,B(T, T) = 3\,B(Y, Y)$ and $B(T, Y) = 0$. If also $B(Y, Y)$ is not a zero divisor and $g^2 B(T, T) = g'^2 B(Y, Y)$, then $8\,g'^2 = 3\,(g^2 + g'^2)$.
4. **Such a form exists.** $\sum_i x_i y_i$ is one. It gives $18$ and $30$.
5. **Equal weights are needed.** Suppose $36$ is not a zero divisor. Give the colour strands the weight $w$ and the isospin strands the weight $v$ in this sum. Then $5\,B(T,T) = 3\,B(Y,Y)$ if and only if $w = v$.
6. **Fixed vectors.** If $2$ is not a zero divisor, a charge vector fixed by the swap $(3\,4)$ is a multiple of $r = 2\,T_3$, namely $y = y_3\,r$. A charge vector fixed by $(0\,1)(1\,2)$ and by $(0\,1)(3\,4)$ satisfies $3y = y_3\,Y$.
