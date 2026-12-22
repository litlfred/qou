A hyperelliptic surface of genus $g$ is a double cover of $\mathbb{P}^1$ branched at $2g+2$ points. In homogeneous coordinates it is $y^2 = F(x,z)$, where $F$ is a binary form of degree $2g+2$ without repeated factors, and $z = 1$ gives the affine equation. A morphism between two such surfaces that respects the double covers is a pair $(M, e)$: a linear substitution $M \in \mathrm{GL}_2(\mathbb{C})$ of $(x,z)$ and a scaling $y \mapsto ey$. It takes $y^2 = G$ to $y^2 = F$ when $F \circ M = e^2 G$. The pairs $(\lambda I, \lambda^{g+1})$ act as the identity.

**The genus.** Hyperelliptic surfaces have $g \geq 2$ by definition. The surface $\mathcal{X}_5$ has the form $x^5 z - z^6$. Its $x$-derivative $5x^4z$ and the form itself can share only a power of $z$, and $z^2$ does not divide $x^5z - z^6$, so there is no repeated factor and the genus is $2$. The map $(x,y) \mapsto (\zeta_5 x, y)$ is a faithful $\mathbb{Z}_5$-symmetry commuting with $\iota$. So the minimal genus is $2$, and it remains to show that $\mathcal{X}_5$ is the only surface of genus $2$ with such a symmetry.

**The symmetry moves the line.** Let $g(X) = 2$, and let $\phi = (M, e)$ be the automorphism of $X \colon y^2 = F$. If $M = \lambda I$ then $F \circ M = \lambda^6 F$, so $e = \pm\lambda^3$, and $\phi$ is the identity or $\iota$. Neither has order $5$. So $M$ is not scalar, although $M^5$ is.

**The symmetry is a rotation.** A matrix with a single eigenvalue $s$ has the form $M = sI + N$ with $N^2 = 0$, so $M^5 = s^5 I + 5s^4 N$. This is scalar only when $N = 0$, which was just excluded. So $M$ has two distinct eigenvalues $s \neq t$, with $s^5 = t^5$ because $M^5$ is scalar. In eigenvector coordinates $M$ is $x \mapsto sx$, $z \mapsto tz$, that is, the rotation of $\mathbb{P}^1$ by $\zeta = s/t$, where $\zeta^5 = 1$ and $\zeta \neq 1$.

**Only two exponents survive.** In these coordinates write $F = \sum_{k=0}^{6} c_k x^k z^{6-k}$. The condition $F \circ M = e^2 F$ says $c_k s^k t^{6-k} = e^2 c_k$ for every $k$. If $c_j$ and $c_k$ are both nonzero, then $\zeta^{k-j} = 1$, so $k \equiv j \pmod 5$. The exponents that occur are therefore contained in $\{0,5\}$, $\{1,6\}$, $\{2\}$, $\{3\}$ or $\{4\}$. The form has no repeated factor, so neither $x^2$ nor $z^2$ divides it. This excludes the last three cases, and in the first two it forces both coefficients to be nonzero. Geometrically, the six branch points are one orbit of five points and one of the two fixed points $0$, $\infty$.

**Normalisation.** In the first case $F = c_5 x^5 z + c_0 z^6$, with branch point $\infty$. Choose $u$ with $u^5 = -c_5/c_0$ and $e$ with $e^2 = -1/c_0$. Then

$$
  (ux)^5 z - z^6 = -\frac{1}{c_0}\left(c_5 x^5 z + c_0 z^6\right) = e^2 F,
$$

so $(x, z, y) \mapsto (ux, z, ey)$ is an isomorphism from $X$ to $\mathcal{X}_5$. In the second case $F = c_1 x z^5 + c_6 x^6$, with branch point $0$. Exchanging $x$ and $z$ gives the first case, with $u^5 = -c_1/c_6$ and $e^2 = -1/c_6$.

Hence $X \cong \mathcal{X}_5$. $\square$
