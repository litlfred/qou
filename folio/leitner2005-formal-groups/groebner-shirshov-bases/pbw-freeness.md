**Remark** (this edition). In [Corollary 3.2.2](#cor:pbw) the hypothesis that $\mathfrak{g}$ is free over $k$ cannot be dropped. Over a general commutative ring the map $\mathfrak{g}\to U\mathfrak{g}$ need not even be injective, whereas $\mathfrak{g}\to S\mathfrak{g}$ always is.

Take $k = \mathbb{F}_2[y_1,y_2,y_3]/(y_1^2,y_2^2,y_3^2)$, and let $\mathfrak{g}$ be the $k$-Lie algebra with generators $x_1,x_2,x_3$, in which all brackets $[x_i,x_j]$ are central, and one further relation $y_1x_1+y_2x_2+y_3x_3 = 0$. Put

$$
z = y_1y_2[x_1,x_2] + y_1y_3[x_1,x_3] + y_2y_3[x_2,x_3].
$$

In $U\mathfrak{g}$ the square of $y_1x_1+y_2x_2+y_3x_3$ is zero. Since $y_i^2 = 0$, only the mixed terms $y_iy_j(x_ix_j+x_jx_i)$ remain, and in characteristic $2$ these are $y_iy_j[x_i,x_j]$. So $z = 0$ in $U\mathfrak{g}$.

But $z\ne 0$ in $\mathfrak{g}$. Before the extra relation is imposed, $x_1,x_2,x_3$ and the three brackets $[x_i,x_j]$, $i<j$, are a $k$-basis. The bracket of the extra relation with $x_1$, $x_2$, $x_3$ gives, up to sign, the relations

$$
y_2[x_1,x_2]+y_3[x_1,x_3],\qquad y_1[x_1,x_2]-y_3[x_2,x_3],\qquad y_1[x_1,x_3]+y_2[x_2,x_3]
$$

among the brackets. Every element of the ideal that is divided out is $c\,(y_1x_1+y_2x_2+y_3x_3)$ plus a $k$-combination of these three. If it has no $x_i$ term, the first part is zero, so it is a combination of the three. In an element $c_{12}[x_1,x_2]+c_{13}[x_1,x_3]+c_{23}[x_2,x_3]$ add up the coefficient of $y_1y_2$ in $c_{12}$, of $y_1y_3$ in $c_{13}$ and of $y_2y_3$ in $c_{23}$. Every $k$-multiple of one of the three relations contributes the same coefficient twice, so the sum is $0$ on all combinations of them. On $z$ it is $3 = 1$.

This is a nilpotent version, for $p = 2$, of the examples of Cohn \cite{cohn1963}, who works in characteristic $p$.
