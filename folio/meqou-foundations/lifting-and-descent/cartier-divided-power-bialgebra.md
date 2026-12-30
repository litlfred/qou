Let $R$ be a commutative ring, let $\iota$ be a finite set and let $U$ be an $R$-bialgebra with a basis $(\delta^J)$ indexed by multi-indices $J \in \mathbb{N}^{\iota}$, such that $\delta^0 = 1$ and
$$
  \Delta(\delta^J) = \sum_{A + B = J} \delta^A \otimes \delta^B .
$$
Write $\delta^A\delta^B = \sum_M c(A, B, M)\,\delta^M$ and, for $j \in \iota$ with unit multi-index $e_j$, put
$$
  F_j(X, Y) = \sum_{A, B} c(A, B, e_j)\, X^A Y^B .
$$
Then $F = (F_j)$ is a formal group law over $R$ in the coordinates $\iota$. The $R$-linear isomorphism $U \cong \mathrm{Dist}(F)$ that sends $\delta^J$ to the point distribution $\delta_J$ carries the product of $U$ to the convolution of the [distribution algebra](#prop:distribution-algebra) and $1$ to its unit.

For $R$ a field this is the Cartier step of Cartier duality (Leitner, thesis, Prop. 4.2.7). No hypothesis on $R$ is needed.
