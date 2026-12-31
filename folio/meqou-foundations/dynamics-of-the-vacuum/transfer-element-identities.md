*Let $R$ be a commutative ring, $q \in R^{\times}$, $h = q - q^{-1}$ and $[2]_q = q + q^{-1}$, and let $\sigma$ be an element of an $R$-algebra with $\sigma^2 = h\sigma + 1$, for instance the self-braiding of a strand under the [Hecke relation from the braiding](#prop:hecke-relations-from-braiding). Then*

1. *$\sigma - h$ is a two-sided inverse of $\sigma$: $\sigma(\sigma - h) = (\sigma - h)\sigma = 1$;*
2. *$(2\sigma - h)^2 = h^2 + 4 = [2]_q^2$.*

**Proof.** The scalar $h$ commutes with $\sigma$. For (1), $\sigma(\sigma - h) = \sigma^2 - h\sigma = 1$, and the same computation on the other side gives $(\sigma - h)\sigma = 1$. For (2), $(2\sigma - h)^2 = 4\sigma^2 - 4h\sigma + h^2 = 4 + h^2$ by the relation, and $h^2 + 4 = q^2 - 2 + q^{-2} + 4 = (q + q^{-1})^2$ because $q q^{-1} = 1$. $\square$

The three elements $\sigma$, $\sigma - h = \sigma^{-1}$ and $\sigma - h/2$ are [transfer elements](#prop:transfer-matrix-difference-equation) $c\sigma + d$. On the basis $(\sigma, 1)$ of $R[\sigma]$, left multiplication by them has the matrices $T_+$, $T_-$ and $T_0$ of the [Hecke transfer matrix operator](#def:hecke-transfer-matrix-operator), so (1) and (2) give the [ring-first Hecke transfer-matrix identities](#prop:hecke-transfer-matrix-identities) $T_+ T_- = I$ and $(2T_0)^2 = [2]_q^2 I$ (which specialize in Volume 2 to $T_{pp}$, $T_{nn}$ and $T_{pn}$). Statement (2) is cleared of the denominator $2$, so it needs no inverse of $2$.
