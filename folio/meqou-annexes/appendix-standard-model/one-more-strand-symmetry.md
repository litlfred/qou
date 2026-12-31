Let $R$ be a commutative ring. A *charge vector* is a $y \in R^5$ with $\sum_i y_i = 0$. Its coordinates $0, 1, 2$ belong to the colour strands and $3, 4$ to the isospin strands. A permutation $g$ of the strands acts by $g \cdot y = y \circ g^{-1}$. An extra sign of $g$, as in [the lengths of the charges](#prop:weak-charge-lengths), would cancel in $B$. Let $B$ be a symmetric bilinear form on the charge vectors, and write $\ell_{ij} = B(e_i - e_j, e_i - e_j)$.

Suppose that $B$ does not change under the permutations that keep colour strands colour and isospin strands isospin. These are the permutations that gauge symmetry supplies: the Weyl group $S_3 \times S_2$ of colour and weak isospin.

1. **Three numbers.** $\ell_{ij}$ has one value $a$ on all pairs of colour strands, one value $b$ on the pair of isospin strands, and one value $m$ on all mixed pairs. They determine $2B$, by $2B(x, y) = -\sum_{i,j} x_i y_j\, \ell_{ij}$. With $C = \tfrac12(e_0 - e_1)$, $T_3 = \tfrac12(e_3 - e_4)$ and hypercharge $Y = (-\tfrac13, -\tfrac13, -\tfrac13, \tfrac12, \tfrac12)$, read free of fractions for $2C$, $2T_3$ and $6Y$,
   $$
     B(2C, 2C) = a, \qquad B(2T_3, 2T_3) = b, \qquad 2B(6Y, 6Y) = 2\,(36m - 12a - 9b).
   $$
2. **All three are free.** For all $a, b, m \in R$ there is such a form with the values $2a$, $2b$ and $2m$.
3. **One more symmetry leaves one number.** Suppose that $B$ also does not change under one permutation that takes some colour strand to an isospin strand. Then $a = b = m$, so $B(2C, 2C) = B(2T_3, 2T_3)$. If $2$ is not a zero divisor, then also $B(6Y, 6Y) = 15\,B(2T_3, 2T_3)$. In a ring where $36$ is a unit this says $B(C, C) = B(T_3, T_3)$ and $3\,B(Y, Y) = 5\,B(T_3, T_3)$.
4. **Sums over a surface.** Let $B = \sum_c F_c$ be a finite sum of forms, one for each cell $c$ of a surface. Let $g$ permute the strands, and let a bijection $e$ of the cells satisfy $F_{e(c)}(g \cdot x, g \cdot y) = F_c(x, y)$ for all $c, x, y$. Then $B$ does not change under $g$. The single $F_c$ may weigh the strands unequally.

Now let the norms be positive real numbers, and read the squared couplings as one over the norms of the charges in $B$. $T_3$ and $Y$ are orthogonal, because the swap of the two isospin strands changes the sign of $T_3$ and fixes $Y$. Three free norms are equivalent to three free couplings, so items 1 and 2 say that gauge symmetry leaves the couplings free. Item 3 says that a single further symmetry leaves one coupling, with $g'^2/g^2 = \tfrac35$ and so $\sin^2\theta_W = \tfrac38$.

*Volume 0 core:* Standard Model specialization of Volume 0 [one cross-block permutation fixes a single bilinear norm and the $3/8$ split norm ratio](#meqou-foundations:prop:split-bundle-cross-symmetry-single-norm) (identifying the trace-zero norms with inverse gauge couplings and the $3/8$ ratio with $\sin^2\theta_W$).
