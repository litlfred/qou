Let $S$ be a nontrivial commutative ring with a unit $q$, for instance the [categorical-coordinate ring](#prop:categorical-coordinate-ring) $R[i, q^{\pm 1}]$, and let $S[z, z^{-1}]$ be the coordinate ring of the overlap $U_0 \cap U_1$ of the two charts of $\mathbb{P}_q(V)$. For a unit $v \in S$ let $\sigma_v$ be the scaling $z \mapsto v z$, and let $\iota$ be the chart swap $z \mapsto z^{-1}$; both are $S$-algebra automorphisms of $S[z, z^{-1}]$. The chart-transition group is the subgroup $\langle \sigma_q, \iota \rangle$ they generate for $v = q$.

1. *Relations.* $\iota\,\sigma_q\,\iota^{-1} = \sigma_q^{-1}$, $\iota^2 = 1$, $\iota \neq 1$ and $\langle \sigma_q \rangle \cap \langle \iota \rangle = 1$.
2. *Semidirect product.* The map $(n, h) \mapsto n h$ is an isomorphism
$$
  \langle \sigma_q \rangle \rtimes \langle \iota \rangle \;\cong\; \langle \sigma_q, \iota \rangle,
$$
with $\iota$ acting on $\langle \sigma_q \rangle$ by conjugation, that is by inversion.
3. *When it is direct.* $\sigma_q$ and $\iota$ commute if and only if $q^2 = 1$.
4. *Which scalings occur.* A scaling $\sigma_v$ lies in $\langle \sigma_q, \iota \rangle$ only if $v$ is a power of $q$.

By item 4 the scaling $z \mapsto i z$ is not a chart transition whenever $i$ is not a power of $q$, so the chart-transition group is then smaller than the group of all automorphisms of the overlap. In terms of the braiding eigenvalues $\lambda_+ = q$ and $\lambda_- = -q^{-1}$, inversion sends $\lambda_+$ to $-\lambda_-$, in the convention of [the unit-circle convention for the braiding eigenvalue](#rem:braiding-unit-circle-convention). How the chart swap relates to the Galois action $i \mapsto -i$ is discussed in [the imaginary unit $i$ as braiding-orientation datum](#rem:i-as-braiding-orientation).
