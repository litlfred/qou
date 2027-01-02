The quadratic relation says that a crossing has two possible values, $q$ and $-q^{-1}$. Both satisfy $c^2 = hc + 1$, and for such a $c$ the sum $S_c$ over the six braids is built so that $\sigma_0 S_c = \sigma_1 S_c = c\,S_c$: multiplying by a crossing permutes the six terms in pairs and the relation restores the coefficients.

Item 1 follows at once. The turn $T$ is a product of six crossings, so it multiplies $S_c$ by $c^6$, which is $q^6$ for $c = q$ and $q^{-6}$ for $c = -q^{-1}$.

For item 2, reduce $T$ to the six braids:

$$
  T = 1 + h\,\sigma_0 + h\,\sigma_1 + h^2 \sigma_0\sigma_1 + h^2 \sigma_1\sigma_0 + h(h^2 + 1)\,\sigma_0\sigma_1\sigma_0 .
$$

Multiplying $T - 1$ by $T - q^{-6}$ and reducing again gives coefficients in the proportion $1 : q : q : q^2 : q^2 : q^3$, which is $S_+$, with common factor $\kappa$. The sign $q^{+6}$ gives $S_-$ with the same factor. What happens is an interpolation. The turn has the three values $q^6$, $1$ and $q^{-6}$, as in [the twist constraints](#prop:twist-block-constraints), and a polynomial that vanishes at two of them keeps only the third channel. Here the factor stays on the right and nothing is divided.

For item 3, put $\gamma$ in front of $S_c$. The two crossings give $c\,(\varphi_0 + \varphi_1)$. In $\sigma_0\sigma_1^{-1}$ the second factor gives $c^{-1}$ and the first gives $c$, so the vertex counts like no crossing.

For item 4, only $\tau(k\,\sigma_1) = \tau(k\,\sigma_0)$ is needed. The braid relation says that $\sigma_0\sigma_1$ carries $\sigma_0$ to $\sigma_1$ by conjugation, $k$ commutes with it, and a trace does not see a conjugation. Expanding $\gamma$ gives the formula.
