*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Bloch--Suslin depth-two dilogarithm model proposition](#meqou-geometry-and-mass:prop:bloch-suslin-depth-two-models); this annex entry preserves the original cross-reference target and annex context.

Let $F$ be a number field with $r_2$ pairs of complex-conjugate embeddings, and let $K_3^{\mathrm{ind}}(F)$ be the quotient of Quillen's group $K_3(F)$ by the Milnor symbols. All models are [weight-two dilogarithm models](#def:weight-two-dilogarithm-model) over $F$.

1. In every model, the classes of all $\mathrm{Li}_2(z)$ modulo products span a space of infinite dimension. So this space is not isomorphic to $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$.
2. $\dim_{\mathbb{Q}} K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q} = r_2$.
3. In every model that has only the five-term relations, the Bloch map is an isomorphism of $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ onto the primitive part. So the primitive part has dimension $r_2$.
4. There is a model that has only the five-term relations.
5. Let $\mathrm{Li}_2^q(z) = \sum_{n \geq 1} z^n / (n\,[n]_q)$, and let $D$ be the Bloch–Wigner function. For every embedding $\sigma \colon F \to \mathbb{C}$ and every $z \in F$ with $z \neq 0, 1$ and $|\sigma(z)| \leq 1$,

$$
\lim_{q \to 1} \Bigl( \operatorname{Im} \mathrm{Li}_2^q(\sigma(z)) + \log|\sigma(z)| \, \arg(1 - \sigma(z)) \Bigr) = D(\sigma(z)) .
$$

The theorems of Bloch and Suslin \cite{bloch2000, suslin1991} thus describe the depth-two quotient of the [depth correspondence](#meqou-standard-model:conj:gb-depth-period-correspondence) through the combinations $\sum_i n_i \mathrm{Li}_2(z_i)$ with $\sum_i n_i\, z_i \wedge (1 - z_i) = 0$, not through the single values $\mathrm{Li}_2(z)$. A single $\mathrm{Li}_2(z)$ has a class in $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ only if $z \wedge (1 - z)$ is torsion, as for $z = \zeta_6$. Nor is $\mathrm{Li}_2(z)$ modulo products the same as $D(z)$: for the prime number $z = 3$ the class of $\mathrm{Li}_2(z)$ is not zero in any model, while $D(3) = 0$ because $3$ is real.
