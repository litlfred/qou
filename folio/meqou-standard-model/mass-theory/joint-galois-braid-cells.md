Let $R$ be a nonzero commutative ring with an involution $\tau$, and let $q$ be a unit of $R$ with $\tau(q) = q^{-1}$. Assume that $q - q^{-1}$ is not a zero divisor and that $1 + q^2 + \cdots + q^{2(k-1)}$ is a unit for $1 \leq k \leq n + 1$. If $R$ is a field, this says that $q^{2k} \neq 1$ for $1 \leq k \leq n + 1$.

Let $H = H_{n+1}(q)$ be the Hecke algebra over $R$, with generators $T_1, \dots, T_n$ and $T_i^2 = (q - q^{-1})T_i + 1$. A braid word $\beta$ acts on $H$ through its image, by multiplication $x \mapsto \beta x$ or by conjugation $x \mapsto \beta x \beta^{-1}$. The bar involution $x \mapsto \bar x$ is the ring automorphism of $H$ that is $\tau$ on scalars and sends $T_i$ to $T_i^{-1}$ \cite{kazhdan-lusztig1979}. Write $\bar\beta$ for the mirror word, in which every crossing is reversed. For a partition $\lambda$ of $n + 1$ let $e_\lambda$ be the central idempotent that acts as $1$ on the representation $V_\lambda$ of $\lambda$ and as $0$ on the others; the cell is the block $e_\lambda H$. When $R$ is a field and $q$ is not a root of unity, a formula for $e_\lambda$ is in [the proposition on central idempotents](#meqou-geometry-and-mass:prop:explicit-central-idempotent).

1. For every braid word $\beta$ and every $x \in H$,
$$
  \overline{\beta x} \;=\; \bar\beta\,\bar x .
$$
2. For every braid word $\beta$ and every $x \in H$,
$$
  \overline{\beta x \beta^{-1}} \;=\; \bar\beta\,\bar x\,\bar\beta^{-1} .
$$
3. *(Multiplication.)* For each $i$, the equality $\overline{T_i x} = T_i \bar x$ holds only for $x = 0$.
4. *(Conjugation.)* For $x \in e_\lambda H$, the equalities $\overline{T_i x T_i^{-1}} = T_i \bar x T_i^{-1}$ for all $i$ hold exactly when $x = c\,e_\lambda$ with $c \in R$.
5. These equalities hold for all $x \in e_\lambda H$ exactly when $\lambda$ is a single row or a single column.
6. *(Coefficients.)* Let $\varphi \colon R \to S$ be a homomorphism of commutative rings. The map $H_{n+1}(q) \to H_{n+1}(\varphi(q))$ that applies $\varphi$ to the coefficients and sends $T_i$ to $T_i$ commutes with both actions of every braid word.
7. *(Central elements.)* Let $x$ be a central element of $H$, and let $g \colon H \to H$ be any map with $g(x)$ central. Then $g(\beta x \beta^{-1}) = \beta\,g(x)\,\beta^{-1}$ for every braid word $\beta$.

Parts 1, 2, 6 and 7 use neither the condition on $q - q^{-1}$ nor the condition on the sums.

By 1 and 2, the bar involution and the braid group act together on the additive group of $H$ through the semidirect product in which the involution acts on braids by the mirror. By 4, bar commutes with conjugation by the generators on a subset of $e_\lambda H$ exactly when the subset consists of multiples of $e_\lambda$. This applies to the strata of a [bi-filtration](#def:hq-bi-filtration) of $H$ itself, with idempotent $e_\lambda$.
