Let $R$ be a commutative ring, $V$ a finite set, and $c, c' \colon V \times V \to R$ symmetric conductances with Laplacians $\Delta_c, \Delta_{c'}$ as in [the network definition](#def:electrical-network). Write $\operatorname{div}\theta(x) = \sum_y \theta(x,y)$ for an edge function $\theta$, and $I_\varphi(x,y) = c(x,y)\bigl(\varphi(x) - \varphi(y)\bigr)$ for the current of a potential $\varphi$. Each classical principle below is an identity over $R$, followed by a positivity reading. In the reading, positivity means membership in a *cone* $S \subseteq R$, a subset that contains $0$ and $1$ and is closed under sums and products. No order on $R$ is used.

1. *Tellegen's theorem (power balance).* For every antisymmetric $\theta$ and every potential $\varphi$,
   $$
   \sum_{x,y} \theta(x,y)\bigl(\varphi(x) - \varphi(y)\bigr) = 2 \sum_x \varphi(x)\, \operatorname{div}\theta(x).
   $$
   In particular, the total power vanishes when $\theta$ obeys Kirchhoff's current law with no sources.
2. *Thomson's principle.* Let $r \colon V \times V \to R$ be resistances, and let $\eta$ be antisymmetric, divergence free, and carried by edges where $r\,c = 1$. With the doubled energy $E(\theta) = \sum_{x,y} r(x,y)\,\theta(x,y)^2$,
   $$
   E(I_\varphi + \eta) = E(I_\varphi) + E(\eta).
   $$
   *Reading:* if $S$ contains every $r(x,y)$ and every square, then $E(I_\varphi + \eta) - E(I_\varphi) \in S$. So the current has the least energy among the flows with its sources.
3. *Rayleigh's variation formula.* If $\Delta_c \varphi = J$ and $\Delta_{c'} \varphi' = J$, then
   $$
   2\Bigl(\sum_x \varphi'(x) J(x) - \sum_x \varphi(x) J(x)\Bigr) = \sum_{x,y} \bigl(c(x,y) - c'(x,y)\bigr)\bigl(\varphi(x) - \varphi(y)\bigr)\bigl(\varphi'(x) - \varphi'(y)\bigr).
   $$
   For $J = \mathbf 1_a - \mathbf 1_b$ the two sums are the effective resistances of $c'$ and $c$.
4. *Mean-value and maximum principle.* Let $\Delta_c\varphi(v) = 0$, and let $d$ be an inverse of the degree $D_v = \sum_y c(v,y)$. Then $\varphi(v) = \sum_y \bigl(c(v,y)\,d\bigr)\varphi(y)$, with weights summing to $1$. *Reading:* if the weights $c(v,y)\,d$ lie in $S$ and $M - \varphi(y) \in S$ for every $y$, then $M - \varphi(v) \in S$.

The maximum principle needs only the weights in $S$, so $S$ can be the image of the semiring $\mathbb N[q, q^{-1}]$ of subtraction-free Laurent polynomials, which picks no sign. Thomson's reading also needs the squares in $S$. That holds for the squares-and-$\mathbb N[q, q^{-1}]$ cone, again without choosing the sign of $q - q^{-1}$. Item 3 is an identity only; its monotone reading, Rayleigh's monotonicity law, is the cleared order statement in the constructive strata proposition later in this chapter.
