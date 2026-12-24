*A Seifert surface of a [polygonal link](#def:polygonal-link-type) $L \subset \mathbb{R}^3$ is an embedded, oriented, triangulated surface with oriented boundary $L$. The genus of a connected Seifert surface $S$ of a link with $\mu$ components is the number $g$ with $\chi(S) = 2 - 2g - \mu$, and the genus $g(L)$ of a link type is the least genus of a connected Seifert surface of a link of this type.*

1. *Let $L$ have at least one component and bound a connected Seifert surface $S$. Then $L$ has exactly one Conway polynomial $\nabla_L \in \mathbb{Z}[z]$, and*
$$
  \deg \nabla_L \;\le\; 1 - \chi(S).
$$

2. *Let $w$ be a word with $\ell$ letters in the generators $\sigma_1, \dots, \sigma_{n-1}$ of $B_n$, without inverses, in which every generator occurs, and let its [closure](#prop:alexander-theorem) have $\mu$ components. The surface of $n$ discs, one for each strand, and $\ell$ bands, one for each letter, is connected and has $\chi = n - \ell$. No connected Seifert surface of a link of this type has a larger Euler characteristic, and*
$$
  2\,g(\widehat{w}) \;=\; \ell - n - \mu + 2.
$$

3. *For $p, q \ge 1$ the torus link $T(p,q)$, the closure of $(\sigma_1 \cdots \sigma_{p-1})^q \in B_p$, has $\gcd(p,q)$ components, and*
$$
  2\,g\bigl(T(p,q)\bigr) \;=\; (p-1)(q-1) + 1 - \gcd(p,q).
$$
*In particular a torus knot $T(p,q)$, with $\gcd(p,q) = 1$, has genus $(p-1)(q-1)/2$.*

Here the Conway polynomial is given by the skein relation $\nabla(L_+) - \nabla(L_-) = z\,\nabla(L_0)$, the value $1$ on the unknot, and the value $0$ on a closed braid with an additional strand that is not braided. A polynomial $P \in \mathbb{Z}[z]$ is a Conway polynomial of $L$ if $P(s - s^{-1})$ is the value at $L$ of every invariant with these three rules for $z = s - s^{-1}$, over every commutative ring and for every unit $s$ of it.
