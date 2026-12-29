A non-real embedding is used twice. It gives $F$ a complex place, which makes the $K$-groups non-zero, and it gives an ideal tetrahedron of shape $\sigma(z)$, whose volume makes the limit non-zero.

**Item 1.** The embedding $\sigma$ and its complex conjugate are different, because they differ at $z$. So $F$ has $r_2 \geq 1$ pairs of complex-conjugate embeddings. By [Borel's rank theorem](#thm:borel-rank-theorem), $K_{2n-1}(F) \otimes \mathbb{Q}$ has dimension $r_2$ when $n$ is even and $r_1 + r_2$ when $n$ is odd, which is at least $1$ in both cases. A product of positive degree that lands in the odd degree $2n - 1$ has a factor in some $K_{2m}(F)$ with $m \geq 1$, and these groups are zero rationally by the same theorem. So nothing is decomposable, and the indecomposable part has the full dimension.

**Items 2 and 3.** Item 2 is the limit in the [description of the depth-two dilogarithms](#prop:depth-2-identification-bloch-suslin): a non-real number is neither $0$ nor $1$. If $|\sigma(z)| \geq 1$, the inverse lies in the closed unit disc, where the same limit applies, and $D(1/x) = -D(x)$.

**Item 4.** Let $x = \sigma(z)$ and suppose first that $\operatorname{Im} x > 0$. The triangle with vertices $0, 1, x$ has angles $\alpha, \beta, \gamma > 0$ with $\alpha + \beta + \gamma = \pi$, and [the volume of an ideal tetrahedron](#meqou-geometry-and-mass:thm:ideal-tetrahedron-volume) gives

$$
D(x) = \Lambda(\alpha) + \Lambda(\beta) + \Lambda(\gamma), \qquad \Lambda(\theta) = -\int_0^\theta \log|2 \sin t| \, dt ,
$$

the volume of the ideal tetrahedron with vertices $0, 1, \infty, x$. The sum is never negative on triples of non-negative angles with sum $\pi$. Now fix $\beta$ and change $\alpha$ and $\gamma$ by opposite amounts. Along such a segment the sum is strictly concave: its value at the midpoint is greater than the mean of its values at the ends. Every triple of positive angles is the midpoint of such a segment, and the mean at the ends is at least $0$. So $D(x) > 0$. If $\operatorname{Im} x < 0$, then $D(x) = -D(\bar x) < 0$. $\square$
