Let $K$ be a commutative ring with an involution $a \mapsto \bar a$, and let $q \in K$ be a unit with $\bar q = q^{-1}$ and $q^k \neq 1$ for every $k \geq 1$; for example $K = \mathbb{Z}[q, q^{-1}]$. Let $\overline{(\cdot)}$ be the :refterm[bar-involution]{#meqou-foundations:bar-involution} of the Hecke algebra $H_n(q)$ over $K$, and write $T(\beta) \in H_n(q)$ for the image of a braid $\beta$. Then:

1. For every braid word $\beta$, let $\beta'$ be the same word read backwards. Then $\overline{T(\beta)} = T(\beta')^{-1}$. In particular $\overline{T_w} = (T_{w^{-1}})^{-1}$ for the [standard basis](#meqou-foundations:prop:hecke-standard-basis).
2. If $\overline{T(\beta)} = T(\beta)$, then the exponent sum of $\beta$ is $0$.
3. $\overline{T_w} = T_w$ only for $w = 1$. More generally, a product $\sigma_{i_1} \cdots \sigma_{i_k}$ of generators is fixed only if $k = 0$.
4. For every $x \in H_n(q)$ the sum $x + \overline{x}$ is fixed, and so is $\sigma_i + q^{-1}$ for every $i$.

So bar invariance is a property of sums of standard basis elements, not of the elements themselves. The sum $T_w + \overline{T_w}$ of a normal form and its mirror image is invariant, and each of its two terms is not, unless $w = 1$. The elements $\sigma_i + q^{-1}$ are the first cases of the basis of invariant elements that David Kazhdan and George Lusztig constructed \cite{kazhdan-lusztig1979}.
