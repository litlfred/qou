*Let $\tau$ be a Markov trace on the Hecke algebras $H_n$ over a commutative ring, normalised by $\tau(1) = 1$, with $\sigma_i^2 = 1 + h\sigma_i$ and Markov parameter $z = \tau(\sigma_i)$. Write $\langle\beta\rangle = \tau(\beta\beta^*)$ for the self-pairing of a braid.*

1. *(Inverse.) If $\beta^* = \beta^{-1}$, then $\langle\beta\rangle = 1$ for every braid $\beta$.*
2. *(Mirror.) If $\beta^*$ inverts every letter and keeps the order, then $\langle\sigma_1^3\rangle = 1$, while*

$$
  \langle\sigma_1^3\sigma_2\rangle
  \;=\; \langle(\sigma_1\sigma_2^{-1})^2\rangle
  \;=\; z^2 - z\,h\,(1+h^2)^2 - (1-z^2)\,h^2\,(2+h^2).
$$

   *Both $\sigma_1^3$ and $\sigma_1^3\sigma_2$ close to the trefoil, so this pairing is not a function of the knot, and on these two braids it does not separate the trefoil from the figure-eight.*
3. *(Reversal.) If $\beta^*$ reverses the order and keeps the letters, then*

$$
  \langle\sigma_1^3\rangle = 1 + 3zh + 3h^2 + 4zh^3 + h^4 + zh^5,
  \qquad
  \langle(\sigma_1\sigma_2^{-1})^2\rangle = 1 + (1 + zh - z^2)\,h^2\,(1+h^2)^2 .
$$

   *The second value differs from $1 - h^2$ by $h^2\bigl(1 + (1 + zh - z^2)(1+h^2)^2\bigr)$, whose second factor is $2 - z^2$ at $h = 0$.*

So the self-pairing separates a knot from its mirror under none of the three readings of $\beta^*$ in the way that was expected: the figure-eight gives $1$ for the inverse, and for the reversal it differs from $1 - h^2$ already in the term $h^2$ unless $z^2 = 2$ at $h = 0$; the mirror pairing depends on the braid and not only on the knot, and the first-order term of the trefoil is $0$, $0$ or $3z$, which is the writhe $3$ only when $z = 1$.
