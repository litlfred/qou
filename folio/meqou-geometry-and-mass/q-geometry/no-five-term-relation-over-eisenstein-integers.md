Let $R$ be a nonzero commutative ring, and let $\mathcal P(R)$ be its [pre-Bloch group](#cor:figure-eight-bloch-class). It has a generator $[z]$ for each $z \in R$ such that $z$ and $1 - z$ are units, and a five-term relation for each pair $u, v$ of such elements for which $u - v$ is also a unit:
$$
  [u] - [v] + \Bigl[\frac vu\Bigr] - \Bigl[\frac{1 - u^{-1}}{1 - v^{-1}}\Bigr] + \Bigl[\frac{1 - u}{1 - v}\Bigr] = 0 .
$$

(a) *Suppose that there is a ring homomorphism $R \to \mathbb F_3$. Then there is no such pair $u, v$. So $\mathcal P(R)$ is the free abelian group on its generators $[z]$, and each of them has infinite order.*

(b) *Let $A = \mathbb Z[x]/(x^2 - x + 1)$. For units $z_0, z_1, 1 - z_0, 1 - z_1$ of $R$, the equations*
$$
  z_0z_1(1 - z_0)(1 - z_1) = 1, \qquad z_1(1 - z_0) = 1
$$
*hold if and only if $z_0 = z_1 = \zeta$ with $\zeta^2 - \zeta + 1 = 0$. So the solutions in $R$ correspond to the ring homomorphisms $A \to R$, $x \mapsto \zeta$. The class $[z_0] + [z_1] = 2[\zeta]$ of each solution is the image of the class $2[x] \in \mathcal P(A)$.*

The equations in (b) have the same solutions as the two equations in [the corollary on the figure-eight knot](#cor:figure-eight-bloch-class), because by item 1 there, those also hold exactly when $z_0 = z_1 = \zeta$ with $\zeta^2 - \zeta + 1 = 0$. That page says what the equations mean for the two tetrahedra of the knot complement. So for every root $\zeta$ of $x^2 - x + 1$ in a nonzero ring, the class $2[\zeta]$ is the image of the one class $2[x]$.

*The two parts together.* The ring $A$ is the ring $\mathbb Z[\zeta_6]$ of Eisenstein integers, and $x \mapsto 2$ is a homomorphism $A \to \mathbb F_3$, because $2^2 - 2 + 1 = 3$. So (a) applies to $A$. The only elements $z$ of $A$ such that $z$ and $1 - z$ are units are $x$ and $x^{-1} = 1 - x$. Hence $\mathcal P(A)$ is free with the basis $[x], [x^{-1}]$, and $2[x]$ has infinite order in it. This needs no volume.

*What is needed for a relation.* Two triangulations cannot be compared by a five-term relation over $A$ itself, because there is none. Over $A[\tfrac13]$ there are such relations: $x - x^{-1}$ is a unit, because its square is $-3$, and the pair $u = x$, $v = x^{-1}$ gives
$$
  [x] - [x^{-1}] + 2\,[x^{-2}] - [x^2] = 0 \quad\text{in } \mathcal P\bigl(A[\tfrac13]\bigr) .
$$
