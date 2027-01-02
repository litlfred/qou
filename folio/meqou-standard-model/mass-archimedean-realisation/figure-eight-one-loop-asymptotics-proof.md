The left side of item 3 is a sum over $N$-th roots of unity, and $\tau$ comes from gluing tetrahedra. They meet in one number, the second derivative at the saddle. On the side of the sum it is the width of a Gaussian. On the side of the triangulation it is a determinant.

**The two-tetrahedron value.** Take $\mathcal{T}_0$ with one edge equation and the meridian equation. With both shapes equal to $w$ the matrix is $2 \times 2$. With the flattening $(-2, -2, 5)$ on each tetrahedron the quotient reduces, by $w^2 = w - 1$ and $w^6 = 1$, to $2\tau = 1 - 2w$. Its square is $1 - 4w + 4w^2 = -3$.

**Every triangulation.** A 2–3 move or a 0–2 move changes the matrix by row and column operations and by pivots that are units, and the flattening monomial changes by the same units. So $\tau$ does not change, up to sign \cite{garoufalidis-yoon-2024}. Another choice of the omitted edge, of the quad types or of the flattening multiplies $\tau$ by an element with square $1$ \cite{dimofte-garoufalidis-2013}. Hence $4\tau^2 = -3$ along the whole chain, which is item 1.

**Item 2.** Absolute values in item 1 give $|\tau|^2 = 3/4$, so $|\tau| = \sqrt3/2$. On the other side, $\sin\theta^\ast = \tfrac12$ and $\cos\theta^\ast = -\sqrt3/2$, so $|\cot\theta^\ast| = \sqrt3$.

**Item 3.** The logarithm of the $k$-th summand is $2\sum_{j \le k} \log(2\sin(j\pi/N))$. By Euler–Maclaurin summation, for $k$ near $5N/6$ the summand is
$$
  N\,(2\sin\theta^\ast)\, e^{N\operatorname{Vol}(4_1)/2\pi}\, e^{-\pi|\cot\theta^\ast|\,(k - 5N/6)^2/N}
$$
up to a factor that tends to $1$. The factor $2\sin\theta^\ast$ is $1$, because this is the condition for the maximum. The Gaussian sums over $k$ to $\sqrt{N/|\cot\theta^\ast|}$ with an exponentially small relative error, by the theta identity. The terms far from the maximum do not contribute to the limit. So
$$
  \langle 4_1\rangle_N \sim |\cot\theta^\ast|^{-1/2}\, N^{3/2}\, e^{N\operatorname{Vol}(4_1)/2\pi},
$$
and by item 2 the constant $|\cot\theta^\ast|^{-1/2} = 3^{-1/4}$ is $(2|\tau|)^{-1/2}$. ∎
