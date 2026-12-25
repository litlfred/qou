Let $k$ be a commutative ring and let $H_4$ be the $k$-algebra presented by generators $G, X$ and the relations
$$
  G^2 = 1, \qquad X^2 = 0, \qquad XG = -GX.
$$

1. Every element of $H_4$ is a $k$-linear combination of $1, G, X, GX$.
2. The algebra maps given on generators by
$$
  \Delta G = G \otimes G, \qquad \Delta X = X \otimes 1 + G \otimes X, \qquad \varepsilon(G) = 1, \qquad \varepsilon(X) = 0
$$
are well defined and make $H_4$ a bialgebra over $k$. The $k$-linear map $S$ with $S(1) = 1$, $S(G) = G$, $S(X) = -GX$, $S(GX) = X$ reverses products and is an antipode, so $H_4$ is a Hopf algebra over $k$.
3. Let $A$ be a $k$-algebra, $M$ an $A$-bimodule compatible with the $k$-module structure, and $A \ltimes M$ the square-zero extension, in which $(a, m)(a', m') = (aa', a m' + m a')$. For every $g \in A$ with $g^2 = 1$ and every $m \in M$ with $m g = -g m$ there is exactly one algebra map $H_4 \to A \ltimes M$ with $G \mapsto (g, 0)$ and $X \mapsto (0, m)$. Its composite with the projection $A \ltimes M \to A$ sends $X$ to $0$.

So $X$ is a nonzero square-zero element that is skew-primitive rather than primitive. In a commutative Hopf algebra over a field of characteristic zero a primitive element with square zero vanishes, and part 3 shows where $X$ lives instead: in the differential part of a square-zero extension, which the projection to the base forgets.
