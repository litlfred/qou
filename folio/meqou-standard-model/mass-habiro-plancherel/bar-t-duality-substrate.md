The :refterm[bar involution]{#meqou-foundations:bar-involution} $\iota \colon q \mapsto q^{-1}$ on the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} line lifts to an aether-level T-duality between elliptic curves of the Descartes family ([Descartes elliptic curve](#meqou-geometry-and-mass:prop:descartes-elliptic-curve)):

$$
  \iota_*\,\mathcal{E}_q  =  \mathcal{E}_{q^{-1}}.
$$

Here $\iota_*$ is the pull-back of $\iota$ along the :refterm[aether]{#meqou-annexes:aether} parametrization $q \mapsto \mathcal{E}_q$. Under $\iota_*$:

1. **Golden nodes:** The zero of the Weierstrass coefficient $r(q)$ at $q = 1/\varphi^2$, where $j(\mathcal{E}_q) = 1728$, pairs with the zero of $r(q^{-1})$ at $q = \varphi^2$ ([skew-dual golden node](#meqou-foundations:prop:bar-dual-golden-node)).
2. **$j$-invariant:** The rational involution $j \mapsto j^*$, induced by $q \mapsto q^{-1}$ on the Weierstrass coefficients, relates $j(\mathcal{E}_q)$ and $j(\mathcal{E}_{1/q})$.
3. **Confinement band:** The discriminant satisfies $\Delta(\mathcal{E}_q) < 0$ for every $q > 0$, so $\mathcal{E}_q$ is non-degenerate on all of $\mathbb{R}_{>0}$, in particular on the band $\mathcal{B}$ ([bar-self-dual band](#prop:bar-self-dual-confinement-band)). The band $\mathcal{B}$ is the maximal $\iota$-invariant open interval avoiding the golden nodes, and $\iota$ fixes it setwise.

Target-space T-duality ([self-duality of the color curve](#meqou-geometry-and-mass:rem:t-duality-elliptic)) exchanges $X \leftrightarrow z$ on the single curve $\mathcal{E}_{\mathrm{col}}$. Bar T-duality instead acts on the moduli parameter $q$. The two dualities act on different objects. Whether they combine into a $\mathbb{Z}/2 \times \mathbb{Z}/2$-action on one space, such as the moduli stack of Descartes-family curves, is open: the reflection of the parameter does not preserve the defining cubic, so a common space has to be constructed first.
