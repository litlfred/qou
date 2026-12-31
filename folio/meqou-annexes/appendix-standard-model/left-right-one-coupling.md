Let $R$ be a commutative ring in which $2$ is not a zero divisor, and let $e_0, \dots, e_4$ be the standard basis of $R^5$. The coordinates $0, 1, 2$ belong to the colour strands and $3, 4$ to the isospin strands. A permutation $g$ of the strands acts by $e_i \mapsto e_{g(i)}$. Take these charges, written free of fractions:
$$
2C = e_0 - e_1, \quad 2T_3^L = e_3 - e_4, \quad 2T_3^R = e_3 + e_4, \quad 3X = -(e_0 + e_1 + e_2), \quad 6Y = 3\,(2T_3^R) + 2\,(3X).
$$
Here $C$ is a colour charge, $T_3^L$ and $T_3^R$ are left and right isospin, and $X = \tfrac12(B - L)$, so that $Y = T_3^R + X$ is hypercharge. A coordinate vector here is a direction in the space of charges. The values of $T_3^R$ and $X$ on the coordinates are not the left--right charges of the $\bar{\mathbf 5}$ of matter, which has the opposite $Y$ and other values of $T_3^R$ and $X$. The coordinates of $T_3^R$ and of $X$ do not add up to zero. So they are not among the charge vectors of [the proposition on one more symmetry](#prop:one-more-strand-symmetry), and the forms here live on all of $R^5$.

Let $\rho$ be the reflection $e_3 \mapsto -e_4$, $e_4 \mapsto -e_3$, which fixes $e_0, e_1, e_2$. It changes the sign of $T_3^R$ and fixes $C$, $T_3^L$ and $X$. Let $B$ be a symmetric bilinear form on $R^5$ that does not change under $\rho$, nor under the permutations that keep colour strands colour and isospin strands isospin. These are the symmetries that the gauge group $\mathrm{SU}(3) \times \mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \times \mathrm{U}(1)_{B-L}$ supplies: its Weyl group.

1. **Four numbers.** Write $p = B(e_0, e_0)$, $r = B(e_0, e_1)$, $s = B(e_3, e_3)$ and $t = B(e_3, e_4)$. Then $B(2T_3^R, 3X) = 0$ and
   $$
   \begin{aligned}
     B(2C, 2C) &= 2(p - r), & B(2T_3^L, 2T_3^L) &= 2(s - t),\\
     B(2T_3^R, 2T_3^R) &= 2(s + t), & B(3X, 3X) &= 3(p + 2r).
   \end{aligned}
   $$
   For all $p, r, s, t \in R$ there is such a form.
2. **One more symmetry leaves one number.** Suppose that $B$ also does not change under one permutation that takes some colour strand to an isospin strand. Then $B(x, y) = p \sum_i x_i y_i$. So $B(2C, 2C) = B(2T_3^L, 2T_3^L) = B(2T_3^R, 2T_3^R)$, and
   $$
     2\,B(3X, 3X) = 3\,B(2T_3^R, 2T_3^R), \qquad B(6Y, 6Y) = 15\,B(2T_3^R, 2T_3^R).
   $$
3. **The permutations alone do not suffice.** For all $a, b \in R$ the form $a \sum_i x_i y_i + b\,\bigl(\sum_i x_i\bigr)\bigl(\sum_i y_i\bigr)$ is unchanged by every permutation of the five strands. It has $B(2T_3^L, 2T_3^L) = 2a$ and $B(2T_3^R, 2T_3^R) = 2a + 4b$, while $B(6Y, 6Y) = 30a$.

Now let the norms be positive real numbers, and read the squared couplings as one over the norms of the charges in $B$. By item 1 gauge symmetry leaves the four couplings $g_3$, $g_L$, $g_R$ and $g_X$ free. By item 2 one further symmetry leaves one. In that case $g_3 = g_L = g_R$, and $B(X, X) = \tfrac23 B(T_3^R, T_3^R)$ gives $g_X^2 = \tfrac32 g_R^2$. Since $Y = T_3^R + X$ with orthogonal parts, $B(Y, Y) = \tfrac53 B(T_3^L, T_3^L)$, which is again $\sin^2\theta_W = \tfrac38$.

Left--right models \cite{pati-salam1974} usually take $g_L = g_R$ from a parity symmetry \cite{senjanovic-mohapatra1975}, \cite{mohapatra-senjanovic1980}, or from a larger gauge group such as $\mathrm{SO}(10)$ \cite{bertolini-diluzio-malinsky2009}. Here it follows from one strand symmetry, assumed on all five coordinates. That is more than the symmetry behind $\tfrac38$, which concerns only the coordinates that add up to zero. It is also as much as $\mathrm{SO}(10)$ asks of the charges. The one extra permutation and those that keep the kinds generate all permutations of the five strands. With $\rho$ they generate every permutation combined with an even number of sign changes. This is the Weyl group of $\mathrm{SO}(10)$.

Item 3 shows that the permutations without $\rho$ do not suffice. Gauge symmetry supplies $\rho$ only where $\mathrm{SU}(2)_R$ is gauged. The proposition does not say that such a stage exists, and it does not fix the energy at which it begins.

*Volume 0 core:* Standard Model specialization of Volume 0 [cross-block permutation with rank-$2$ reflection invariance collapses a full $R^5$ bilinear form](#meqou-foundations:prop:split-bundle-reflection-single-norm) (identifying $C, T_3^L, T_3^R, X$ with the left--right gauge charges).
