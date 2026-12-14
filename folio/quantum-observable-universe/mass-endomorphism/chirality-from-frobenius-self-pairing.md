*The Frobenius self-pairing :refterm[chirality factor]{#frobenius-self-pairing-chirality} $a_K(\beta)$ satisfies:*

1. *For a chiral knot $K$ with writhe $w(K) \neq 0$:*

$$
   a_K \;=\; 1 + w(K) \cdot h \;+\; O(h^2).
$$

2. *For an amphichiral knot $K$:*

$$
   a_K \;=\; 1 - c_K \cdot h^2 \;+\; O(h^4).
$$

3. *For a Borromean-type link (multiple amphichiral sublinks):*

$$
   a_K \;=\; \prod_i (1 - c_{K_i} h^2).
$$

*For the figure-eight knot, $c_{4_1} = 1$, so that $a_{4_1} = 1 - h^2$.*

**Evidence.** In the standard $(2,1)$ representation of $H_3(R, q)$ the figure-eight character is expected, from the Fricke trace relation, to be $2 - [3]_q$. With $h = q - q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$ one has $h^2 = q^2 - 2 + q^{-2}$, so $2 - [3]_q = -1 - h^2$ and $1 - h^2 = 4 - [3]_q$. These two identities hold over any commutative ring in which $q$ is a unit, because each is a multiple of the relation $q q^{-1} = 1$. They are what makes the value $1 - h^2$ of item 2 the natural candidate for the figure-eight. They do not show that the self-pairing $\tau(\beta\beta^{*})/\tau(1)$ takes that value. That evaluation, and items 1 and 3, are open.
