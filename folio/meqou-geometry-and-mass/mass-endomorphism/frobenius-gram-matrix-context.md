The Markov trace gives $H_3(q)$ the symmetric bilinear pairing $\langle a, b\rangle_F = \mathrm{tr}_M(ab)$, and the **Gram matrix** $G_{ij} = \mathrm{tr}_M(b_i \cdot b_j)$ lists its values on the NF basis. At $z = q^3/(q^2+1)$ the determinant of $G$ is $0$, so $G$ has no inverse there. The radical is the $(1^3)$ block, a two-sided ideal, and the pairing descends to $H_3(q)/\mathrm{rad} \cong \mathrm{TL}_3(q)$, where it is non-degenerate for real $q \neq 0$ ([the Gram spectra remark](#rem:frobenius-gram-matrix-spectra)).

**Markov trace of NF basis elements**

Write $h = q - q^{-1}$ and $z = q^{3}/(q^{2}+1)$.

See [Table 1](#tbl:frobenius-gram-matrix-table1-data).

The trace of $e^-$ follows from the Ocneanu--Wenzl Markov recursion
(cyclicity + Hecke quadratic + Markov axiom restricted to the
sub-algebra):
$\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0)
= \mathrm{tr}_M(\sigma_1\sigma_0^2) \;\text{(cyclicity)}
= \mathrm{tr}_M(\sigma_1(h\sigma_0+1)) \;\text{(Hecke quadratic)}
= h\cdot\mathrm{tr}_M(\sigma_1\sigma_0) + \mathrm{tr}_M(\sigma_1)
= h \cdot z\,\mathrm{tr}_M(\sigma_0) + z
= hz^2 + z$
(the last step uses the Markov axiom on $\sigma_1$ paired with
$\sigma_0 \in H_1$).

At the calibrated $q_0 \approx 1.1099785828$ with $z = q^3/(q^2+1)$,
$hz^2 + z \approx 0.6912$, and the naive $z^3 \approx 0.2300$ is off by a
factor of 3.0.

**Coefficients of braid words, and what a dual reads**

The $b_k$ are a basis of $H_3(q)$, so every braid word on three strands has well-defined coefficients in them, at every $z$.

See [Table 2](#tbl:frobenius-gram-matrix-table2-data).

If $K = \sum_i c_i b_i$ has a [Frobenius dual $K^\vee$](#def:frobenius-dual-h3), then $\langle K^\vee, \sum_j x_j b_j \rangle_F = \sum_j c_j x_j$ by linearity. So when $\det G$ is a unit, pairing with the dual of $b_k$ reads the coefficient at $b_k$. At $z = q^3/(q^2+1)$ no $b_k$ has a dual ([the existence remark](#rem:frobenius-dual-h3-remark)), and the pairing alone cannot read these coefficients: adding a multiple of the $q$-antisymmetriser to an element changes its coefficients but none of its pairings.

The coefficient at $e^-$ is $1$ for the word $\sigma_0\sigma_1\sigma_0$ and $h^2$ for $(\sigma_0\sigma_1)^2\sigma_0$, whose closures are the Hopf link and the torus link $T(2,4)$. It is $0$ for $\sigma_0^3$, the word whose closure in $B_2$ is the trefoil.

**Inverse of $e^-$**

The braid $e^- = \sigma_0\sigma_1\sigma_0$ is invertible, and $e^+ = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ with $\sigma_i^{-1} = \sigma_i - h$ satisfies $e^- \cdot e^+ = 1$ for all $q$.
