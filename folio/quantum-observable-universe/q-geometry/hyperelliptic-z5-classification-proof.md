Write $K$ for the function field of $X$ and $x$ for the coordinate of $\mathbb{P}^1$ pulled back by $\pi$, so that $K$ has degree $2$ over $k(x)$ and $\iota$ is the nontrivial automorphism of $K$ over $k(x)$.

**The equation.** Take $y_0 \in K$ outside $k(x)$. It satisfies $y_0^2 + b y_0 + c = 0$ with $b, c \in k(x)$, and since $2 \neq 0$ the element $y_1 = y_0 + b/2$ has $y_1^2 \in k(x)$. Write $y_1^2 = r_1/r_2$ with polynomials $r_1, r_2$, and $r_1 r_2 = a^2 f$ with $f$ squarefree. Then $y = r_2 y_1 / a$ satisfies

$$
y^2 = f(x), \qquad K = k(x)(y), \qquad \iota(y) = -y .
$$

The double cover $y^2 = f(x)$ is branched exactly at the roots of $f$, and also at $\infty$ when $\deg f$ is odd, so at $2\lceil \deg f/2 \rceil$ points. The Riemann--Hurwitz formula gives $2g - 2 = 2 \cdot (-2) + 2\lceil \deg f/2 \rceil$, that is, $\deg f$ is $2g+1$ or $2g+2$. So $F(x, z) = z^{2g+2} f(x/z)$ is a binary form of degree $2g+2$ without repeated factors, and $X$ is $y^2 = F(x, z)$.

In general, a morphism between two such curves that respects the double covers is a pair $(M, e)$: a substitution $M \in \mathrm{GL}_2(k)$ of $(x, z)$ and a scaling $y \mapsto ey$. It takes $y^2 = G$ to $y^2 = F$ when $F \circ M = e^2 G$. The pairs $(\lambda I, \lambda^{g+1})$ act as the identity.

**The symmetry is a pair $(M, e)$.** The automorphism $\phi$ commutes with $\iota$, so it maps the field $k(x)$ of $\iota$-invariants to itself. An automorphism of $k(x)$ is a Möbius map $x \mapsto (ax + b)/(cx + d)$ with $ad - bc \neq 0$, because $[k(x) : k(u)]$ is the larger of the degrees of the numerator and denominator of $u$. Since $\phi$ commutes with $\iota$, $\iota(\phi(y)) = -\phi(y)$, so $\phi(y) = w\,y/(cx + d)^{g+1}$ for some $w \in k(x)$. Squaring, $\phi(y)^2 = f(\phi(x))$ gives

$$
w^2 f(x) = F(ax + b, cx + d) .
$$

Write $w = u/v$ in lowest terms. Then $v^2$ divides $u^2 f$, hence $f$, so $v$ is constant because $f$ is squarefree; and $2\deg u + \deg f \le 2g + 2 \le \deg f + 1$ forces $\deg u = 0$. So $w = e$ is a nonzero constant, and $\phi$ is the pair of $M = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ and $e$, with $F \circ M = e^2 F$. Iterating, $\phi^j$ is the pair $(M^j, e^j)$.

**The genus.** Hyperelliptic curves have $g \geq 2$ by definition. The surface $\mathcal{X}_5$ has the form $x^5 z - z^6$. Its $x$-derivative $5x^4z$ and the form itself can share only a power of $z$, and $z^2$ does not divide $x^5z - z^6$, so there is no repeated factor and the genus is $2$. The map $(x,y) \mapsto (\zeta_5 x, y)$ is a faithful $\mathbb{Z}_5$-symmetry commuting with $\iota$. So the minimal genus is $2$, and it remains to show that $\mathcal{X}_5$ is the only curve of genus $2$ with such a symmetry.

**The symmetry moves the line.** Let $g(X) = 2$, and let $\phi = (M, e)$ be the automorphism of $X \colon y^2 = F$. If $M = \lambda I$ then $F \circ M = \lambda^6 F$, so $e = \pm\lambda^3$, and $\phi$ is the identity or $\iota$. Neither has order $5$. So $M$ is not scalar, although $M^5$ is.

**The symmetry is a rotation.** A matrix with a single eigenvalue $s$ has the form $M = sI + N$ with $N^2 = 0$, so $M^5 = s^5 I + 5s^4 N$. This is scalar only when $N = 0$, which was just excluded. So $M$ has two distinct eigenvalues $s \neq t$, with $s^5 = t^5$ because $M^5$ is scalar. In eigenvector coordinates $M$ is $x \mapsto sx$, $z \mapsto tz$, that is, the rotation of $\mathbb{P}^1$ by $\zeta = s/t$, where $\zeta^5 = 1$ and $\zeta \neq 1$.

**Only two exponents survive.** In these coordinates write $F = \sum_{k=0}^{6} c_k x^k z^{6-k}$. The condition $F \circ M = e^2 F$ says $c_k s^k t^{6-k} = e^2 c_k$ for every $k$. If $c_j$ and $c_k$ are both nonzero, then $\zeta^{k-j} = 1$, so $k \equiv j \pmod 5$. The exponents that occur are therefore contained in $\{0,5\}$, $\{1,6\}$, $\{2\}$, $\{3\}$ or $\{4\}$. The form has no repeated factor, so neither $x^2$ nor $z^2$ divides it. This excludes the last three cases, and in the first two it forces both coefficients to be nonzero. Geometrically, the six branch points are one orbit of five points and one of the two fixed points $0$, $\infty$.

**Normalisation.** In the first case $F = c_5 x^5 z + c_0 z^6$, with branch point $\infty$. Choose $u$ with $u^5 = -c_5/c_0$ and $e$ with $e^2 = -1/c_0$. Then

$$
  (ux)^5 z - z^6 = -\frac{1}{c_0}\left(c_5 x^5 z + c_0 z^6\right) = e^2 F,
$$

so $(x, z, y) \mapsto (ux, z, ey)$ is an isomorphism from $X$ to $\mathcal{X}_5$. In the second case $F = c_1 x z^5 + c_6 x^6$, with branch point $0$. Exchanging $x$ and $z$ gives the first case, with $u^5 = -c_1/c_6$ and $e^2 = -1/c_6$.

Hence $X \cong \mathcal{X}_5$.

**In genus $2$ the symmetry need not be assumed to commute with $\iota$.** Let $X$ have genus $2$ and let $\phi$ be any automorphism of order $5$. Since $l(W) = 2 > 0$ for a canonical divisor $W$, one may take $W$ effective, of degree $2$. As $L(W)$ contains the constants, it is spanned by $1$ and a function $h \notin k$. The degree $[K : k(h)]$ is the degree of the divisor of poles of $h$, which is at most $\deg W = 2$, so $h$ is a hyperelliptic coordinate. The automorphism $\phi$ carries $W$ to a canonical divisor, which is $W + (r)$ for a function $r$, so it carries $L(W)$ to $r^{-1}L(W)$. Hence $r = \phi(1)\,r$ and $r\,\phi(h)$ lie in $k + kh$, so $\phi(h)$ lies in $k(h)$, and $\phi$ preserves $k(h)$. By the argument above with $x = h$, $X \cong \mathcal{X}_5$. $\square$
