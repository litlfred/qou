*Let $b$ be a braid, let $I$, $J$, $K$ be three different components of its closure, and let $\ell_{IJ}$ be the signed number of crossings at which $I$ passes under $J$. Then $\ell_{IJ} = \ell_{JI}$. Let $\Delta$ be the greatest common divisor of $\ell_{IJ}$, $\ell_{IK}$, $\ell_{JK}$, and let $R$ be a commutative ring.*

*Colour the strands of $b$ by truncated series $1 + aX + bY + zXY$ over $R$, in which every product of $X$ and $Y$ other than $XY$ is dropped. A strand of colour $x$ that passes under a strand of colour $y$ at a positive crossing gets the colour $y^{-1}xy$. Require that strands of $I$ have colours $1 + X + {*}\,XY$, strands of $J$ have colours $1 + Y + {*}\,XY$, all other strands have colour $1$, and the braid gives the colouring back. The :defterm[longitude]{#milnor-longitude} of $K$ is the product, along $K$ once around the closure, of the colours $y^{\pm 1}$ of the strands it passes under.*

1. *Such a colouring exists exactly when $\ell_{IJ} = 0$ in $R$. The longitude of $K$ is then $1 + \ell_{KI}X + \ell_{KJ}Y + z\,XY$. The coefficient $z$ is the same for all such colourings exactly when $\ell_{KI} = \ell_{KJ} = 0$ in $R$.*
2. *The three linking numbers vanish in $R$ exactly when there is a ring homomorphism $\varphi : \mathbb{Z}/\Delta\mathbb{Z} \to R$. There is one element $\bar\mu(IJK)$ of $\mathbb{Z}/\Delta\mathbb{Z}$, the :defterm[triple linking number]{#milnor-triple-number}, such that for all these $R$, all colourings and all starting strands of $K$ the longitude is $1 + \varphi(\bar\mu(IJK))\,XY$.*
3. *A permutation of the three components multiplies $\bar\mu$ by its sign.*
4. *If two braids are related by conjugations and stabilisations, their components correspond so that all linking numbers and all values $\bar\mu$ agree.*
5. *For the closure of $(\sigma_0\sigma_1^{-1})^3$ one has $\Delta = 0$ and $\bar\mu = \pm 1$.*

By [Markov's theorem](#prop:markov-theorem), item 4 makes $\bar\mu$ an invariant of the [link type](#def:polygonal-link-type) of the closure with its ordered components. The invariant and its indeterminacy are due to Milnor \cite{milnor1954}.
