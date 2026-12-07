The Pauli factor is built from the two one-dimensional blocks of the Hecke algebra, the symmetric block $(n)$ and the alternating block $(1^n)$. On a one-dimensional block a braid acts by a scalar, and that scalar is a product of one factor per crossing; so the ratio of the two blocks depends only on how many crossings there are, counted with sign. This is why $F_{\mathrm{Pauli}}$ sees the writhe and nothing else.

**Block traces.** By [confinement = spectral collapse](#prop:confinement-categorical), the Frobenius integral factors through the centre, $\int_A = \mu \circ \pi_Z$ with $\pi_Z(a) = \sum_\lambda e_\lambda\, a\, e_\lambda$, so it is a sum of contributions from the Wedderburn blocks $A_\lambda \cong \mathrm{End}(V_\lambda)$. A trace on a full matrix algebra is a scalar multiple of the ordinary matrix trace, so the contribution of block $\lambda$ is $\int_{A_\lambda}\rho(\beta_\mathcal{K}) = \chi_\lambda(\beta_\mathcal{K})$ times a block weight, which the statement writes as $\dim_q V_\lambda$ up to a normalisation common to all blocks. Taking the ratio of the alternating and symmetric contributions cancels the common normalisation and gives the first displayed identity, provided the symmetric contribution is nonzero; the next step shows that its character is a unit.

**The extremal character ratio.** The blocks $V_{(n)}$ and $V_{(1^n)}$ are one-dimensional, with $\sigma_i \mapsto q$ and $\sigma_i \mapsto -q^{-1}$ respectively; these are the two roots of the quadratic relation, and hence $\sigma_i^{-1} \mapsto q^{-1}$ and $\sigma_i^{-1} \mapsto -q$. A one-dimensional representation turns a braid word into the product of the scalars of its letters. For $\beta_\mathcal{K} = \sigma_{i_1}^{\epsilon_1}\cdots\sigma_{i_\ell}^{\epsilon_\ell}$ of writhe $w = \sum_j \epsilon_j$ this gives $\chi_{(n)}(\beta_\mathcal{K}) = q^{w}$ and $\chi_{(1^n)}(\beta_\mathcal{K}) = (-q^{-1})^{w}$, independent of which generators occur, so

$$
  \frac{\chi_{(1^n)}(\beta_\mathcal{K})}{\chi_{(n)}(\beta_\mathcal{K})}
  = (-1)^{w} q^{-2w}.
$$

Since $q$ is a unit of $R$, this is a unit depending only on $w$, and in particular it is never zero; a quantity that never vanishes cannot separate bosonic from fermionic braids.

**The case $n = 3$.** The Wedderburn blocks of $H_3(R, q)$ are $V_{(3)}$ and $V_{(1^3)}$, of dimension $1$, and $V_{(2,1)}$, of dimension $2$. When the two extremal block weights agree, the weights cancel and for $\beta_\mathcal{K} \in B_3$

$$
  F_{\mathrm{Pauli}}(\beta_\mathcal{K})
  \;=\;
  \frac{\chi_{(1^3)}(\beta_\mathcal{K})}
       {\chi_{(3)}(\beta_\mathcal{K})}
  \;=\; (-1)^{w} q^{-2w}. \qquad \square
$$
