*Let $A$ be a ring that is an algebra over a commutative ring $S$ with $q^{-1}q = 1$, and let $U_0, U_1 \in A$ satisfy $U_i^2 = (q + q^{-1})U_i$ and $U_0U_1U_0 = U_0$. Put $s_i = q - U_i$.*

1. *(Hecke.) $s_i^2 = 1 + (q - q^{-1})s_i$.*
2. *(Vacuum.) $(s_1 + s_1s_0s_1)U_0 = qU_0$, $s_1s_0^2s_1U_0 = q^2U_0$ and $(s_1s_0^2s_1 - 1)U_0 = q(q - q^{-1})U_0$.*

*On quaternions $\mathbb H[R]$ over a commutative ring, write $D_{L,r}(\Phi) = L\Phi - \Phi r$.*

3. *(Axial masses.) $|D_{L,r}(\varphi \cdot 1)|^2 = \varphi^2|L - r|^2$; in particular $D_{P,P}(\varphi \cdot 1) = 0$ for every $P$.*
4. *(Not the electroweak word.) Over $\mathbb Z$, at $g = W_1 = 1$ and $g' = W_2 = W_3 = B = 0$, the electroweak word is nonzero on the vacuum $1$, while every diagonal word $D_{P,P}$ vanishes there.*
5. *(Side strand.) A full right letter $g_R(X_1i + X_2j + X_3k)$ together with the left letter $g(W_1i + W_2j + W_3k)$ gives $\varphi^2\sum_a (gW_a - g_RX_a)^2$, which mixes $W$ with $W_R$; restricting to $X_1 = X_2 = 0$ with $g_RX_3 = g'B$ gives the hypercharge letter.*

With $U_0$ the vacuum point and copoint of the [bidoublet vacuum](#def:higgs-bidoublet-vacuum) on strands $0, 1$, part 2 says the corpus covariant derivative $D = s_1s_0^2s_1 - 1$ acts on the vacuum by a fixed scalar, the framing of strand $2$ round the pair, with no field direction that could be a $W$ or a $B$. Under the single-probe reading of its classical shadow (a hypothesis class in the Lean file, not a derivation) the shadow is a diagonal (custodial) word, and part 3 shows such a word gives no gauge mass. So under that reading the covariant word cannot be the chiral gauge word, at any $q$; the premise that it is stays an open premise.
