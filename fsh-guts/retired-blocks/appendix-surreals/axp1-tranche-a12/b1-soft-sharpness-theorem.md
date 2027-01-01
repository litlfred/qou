*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the depth-two regulator non-vanishing proposition](#meqou-geometry-and-mass:prop:depth-two-regulator-nonvanishing); this annex entry preserves the original cross-reference target and annex context.

Let $F$ be a number field, $\sigma \colon F \to \mathbb{C}$ an embedding, and $z \in F$ such that $\sigma(z)$ is not real. Let $D$ be the Bloch–Wigner function and $\mathrm{Li}_2^q(x) = \sum_{n \geq 1} x^n / (n\,[n]_q)$.

1. For every $n \geq 2$ the indecomposable part of $K_{2n-1}(F) \otimes \mathbb{Q}$ has finite dimension at least $1$.
2. If $|\sigma(z)| \leq 1$, then, for $x = \sigma(z)$,

$$
\lim_{q \to 1} \bigl( \operatorname{Im} \mathrm{Li}_2^q(x) + \log|x| \, \arg(1 - x) \bigr) = D(\sigma(z)) .
$$

3. If $|\sigma(z)| \geq 1$, the same limit for $x = \sigma(z)^{-1}$ is $-D(\sigma(z))$.
4. $D(\sigma(z)) \neq 0$.

The case of interest is the shape $z_K$ of an ideal tetrahedron of positive volume in a hyperbolic knot complement, with $F = \mathbb{Q}(z_K)$. There the $q$-dilogarithm at the shape, or at its inverse if $|z_K| > 1$, corrected by a product of two functions of depth one, has a non-zero limit as $q \to 1$. For real $\sigma(z)$ the function $D$ vanishes, so item 4 fails there.

This does not prove the soft-sharpness half of the [depth correspondence](#meqou-standard-model:conj:gb-depth-period-correspondence), which asks for more even at $n = 2$: that the period obtained in the limit is not a period of depth at most $n - 1$. That is a transcendence statement of the type of the period conjecture, and a non-zero real number does not give it. For $n \geq 3$ the analogue of $D$ is the single-valued polylogarithm $D_n$. For every even $n$ its value at every non-real number is [non-zero](#prop:single-valued-polylog-sign). For odd $n \geq 3$ this holds at the shapes $\zeta_6$ and $i$, but $D_n$ vanishes at some non-real numbers. For every $n \geq 2$ the value $D_n(\sigma(z))$ is the [limit attached to the $q$-polylogarithm of weight $n$](#prop:depth-n-polylog-limit), up to products with powers of $\log|\sigma(z)|$.
