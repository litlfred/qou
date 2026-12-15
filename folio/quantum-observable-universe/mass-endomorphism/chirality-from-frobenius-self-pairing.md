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


**The figure-eight value $1 - h^2$ fails for the Ocneanu trace.** Read $\beta^{*}$ as the mirror of $\beta$: each letter inverted, order kept. For $\beta = \sigma_1\sigma_2^{-1}$, the braid whose square closes to the figure-eight, one has $\beta\beta^{*} = \sigma_1\sigma_2^{-1}\sigma_1^{-1}\sigma_2$. This is conjugate to $\sigma_1^{-1}\sigma_2$, so every Markov trace with parameter $z$ and $\tau(1) = 1$ gives $a(\beta) = z(z - h)$ ([mirror self-pairing](#prop:mirror-self-pairing)). That is not $1 - h^2$ at the Jones values of $z$. What does hold exactly is the character of $\beta\beta^{*}$ on the block $[2,1]$, which is $-1 - h^2 = 2 - [3]_q$ over $\mathbb{Z}[q, q^{-1}]$, and so, by specialisation, over any commutative ring in which $q$ is a unit. At $q = 1$ this is $-1$, the trace of a 3-cycle in the standard representation of $S_3$. With $h^2 = q^2 - 2 + q^{-2}$ one also has $1 - h^2 = 4 - [3]_q$, but no trace on $H_3$ with $\tau(1) = 1$ has been found that takes this value on $\beta\beta^{*}$. Items 1 and 3, and item 2 for knots other than the figure-eight, remain open.
