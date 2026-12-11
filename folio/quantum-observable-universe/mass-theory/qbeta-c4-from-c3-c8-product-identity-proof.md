This sketch shows that the [product identity conjecture](#conj:qbeta-c4-from-c3-c8-product-identity) is conditional on two closed forms. It assumes the closed form $c_4 = c_3\,b^4$ of
[the $c_k$ closed-form conjecture](#conj:qbeta-c-k-closed-forms) and the closed form
$c_8 = c_3^2\,b^4$ recorded with
[the silver-ratio values of $c_8, c_9, c_{10}$](#prop:qbeta-c8-c10-silver-rationals).
Granted those two forms, the product identity holds identically in $b$ and $c_3$,
and its silver-ratio evaluation is exact rational arithmetic. Neither closed form is
derived here, so the conclusion "$c_4$ is forced by $c_3$ and $c_8$" is only as firm as
the closed form of $c_8$.

The idea is that both coefficients are monomials in the same two quantities, the
Hopf--Jones seed $c_3$ and the Kashiwara coupling $b$. The coefficient $c_4$ carries
one factor of $c_3$ and the weight $b^4$; $c_8$ carries the same weight $b^4$ and one
more factor of $c_3$. Multiplying $c_4$ by $c_3$ therefore lands exactly on $c_8$: the
twist by $c_3$ raises the $c_3$-degree by one and leaves the $b$-weight unchanged.

*Step 1: the identity as monomials.* With $c_4 = c_3 b^4$ and $c_8 = c_3^2 b^4$,
$$
  c_3 \cdot c_4 \;=\; c_3 \cdot c_3\, b^4 \;=\; c_3^2\, b^4 \;=\; c_8 .
$$
This is an equality of monomials in the polynomial ring $\mathbb{Q}[c_3, b]$, so it
holds for every value of $b$ and of $c_3$, not only at the silver ratio. The companion
identity $c_3 \cdot c_6 = c_9$ has the same shape: with $c_6 = c_3^2 b^2$ and
$c_9 = c_3^3 b^2$, multiplying by $c_3$ again raises the $c_3$-degree by one at fixed
$b$-weight.

*Step 2: solving for $c_4$.* The seed $c_3 = -2$ is nonzero, so Step 1 can be divided
by it: $c_4 = c_8/c_3 = 4b^4/(-2) = -2b^4$. In this sense $c_4$ is determined by $c_3$
and $c_8$.

*Step 3: the silver-ratio evaluation.* At $q = 1 + \sqrt 2$ the Hoefsmit parameter is
$b^2 = 7/8$, so $b^4 = 49/64$. Then
$$
  c_4 = -2 \cdot \tfrac{49}{64} = -\tfrac{49}{32}, \qquad
  c_8 = 4 \cdot \tfrac{49}{64} = \tfrac{49}{16}, \qquad
  (-2)\cdot\bigl(-\tfrac{49}{32}\bigr) = \tfrac{98}{32} = \tfrac{49}{16},
$$
and the quotient $\tfrac{49}{16} / (-2) = -\tfrac{49}{32}$ returns $c_4$. Likewise
$c_6 = 4 \cdot \tfrac78 = \tfrac72$, $c_9 = -8 \cdot \tfrac78 = -7$ and
$(-2)\cdot\tfrac72 = -7$. Each line is a computation in $\mathbb{Q}$ and can be checked
by hand.
