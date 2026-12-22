**Proof.** The idea is the familiar one from numbers: $1/(D + m) = (D - m)/(D^2 - m^2)$. In a ring this works as soon as the factors that are moved past one another commute.

For item 1, commuting $D$ and $m$ gives $(D + m)(D - m) = D^2 - m^2 = (D - m)(D + m)$, since the cross terms $-Dm + mD$ cancel. Multiplying the first identity on the right by $G$ shows $(D + m)S = 1$. For the other side, note that $D$ and $m$ both commute with $D^2 - m^2$, so they commute with its inverse $G$; hence $S(D + m) = (D - m)(D + m)G = 1$.

For item 2 the mass is placed on the odd part. Expanding $(D + m\gamma)^2$ gives $D^2$, the square $m\gamma\, m\gamma = m^2\gamma^2 = m^2$, and the two cross terms $D m \gamma + m\gamma D = m(D\gamma + \gamma D)$, which vanish because $D$ is odd. So $D + m\gamma$ squares to $D^2 + m^2$. Then $(D + m\gamma)S = (D + m\gamma)^2 G = 1$. Also $D + m\gamma$ commutes with its own square, so with $G$, and $S(D + m\gamma) = 1$ as well.

Item 3 is item 2 in the endomorphism ring of the biproduct. The [square theorem](#thm:odd-dirac-square-laplacian) supplies both $D\gamma + \gamma D = 0$ and $D^2 = \Delta_0 \oplus \Delta_1$, and $\gamma^2 = 1$ because the two idempotents $p_0 i_0$ and $p_1 i_1$ sum to the identity on a biproduct. $\square$
