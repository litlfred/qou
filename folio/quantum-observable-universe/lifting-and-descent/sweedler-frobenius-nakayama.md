Let $k$ be a commutative ring and $H_4$ [Sweedler's algebra](#prop:sweedler-hopf-algebra). There is a $k$-linear form $\lambda \colon H_4 \to k$ with
$$
  \lambda(a + bG + cX + dGX) = d \qquad \text{for all } a, b, c, d \in k,
$$
the coefficient of $GX$. It has the following properties.

1. For $x = a + bG + cX + dGX$ and $y = a' + b'G + c'X + d'GX$,
$$
  \lambda(xy) = ad' + bc' - cb' + da'.
$$
2. The pairing $(x, y) \mapsto \lambda(xy)$ is nondegenerate on both sides: if $\lambda(xy) = 0$ for every $y$, then $x = 0$, and if $\lambda(xy) = 0$ for every $x$, then $y = 0$. So $(H_4, \lambda)$ is a Frobenius algebra over $k$.
3. The algebra map $\nu$ with $\nu(G) = -G$ and $\nu(X) = -X$ is an involution, and $\lambda(xy) = \lambda(y\,\nu(x))$ for all $x, y$. So $\nu$ is the Nakayama automorphism of $(H_4, \lambda)$.
4. $\lambda$ itself is not symmetric: $\lambda(GX) = 1$ and $\lambda(XG) = -1$.
5. If $k$ is nontrivial and $2$ is a unit in $k$, no symmetric form is nondegenerate: for every $k$-linear $\mu \colon H_4 \to k$ with $\mu(xy) = \mu(yx)$ for all $x, y$, one has $\mu(yX) = 0$ for every $y$, while $X \neq 0$.

So the noncommutative first jet of $k[\mathbb{Z}/2]$ ([Sweedler's algebra as a jet](#prop:sweedler-noncommutative-jet)) carries a nondegenerate Frobenius pairing, but one that is symmetric only up to the twist $\nu$, and when $2$ is invertible no choice of form removes the twist.
