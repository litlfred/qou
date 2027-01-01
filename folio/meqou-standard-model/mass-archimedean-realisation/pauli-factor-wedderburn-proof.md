The Pauli factor is built from the two one-dimensional blocks of the Hecke algebra, the symmetric block $(n)$ and the alternating block $(1^n)$. On a one-dimensional block a braid acts by a scalar, and that scalar is a product of one factor per crossing; so the ratio of the two blocks depends only on how many crossings there are, counted with sign. This is why $F_{\mathrm{Pauli}}$ sees the writhe and nothing else.

**Block integrals.** The idempotent $e_\lambda$ of a one-dimensional block projects $A$ onto $A_\lambda \cong \mathrm{End}(V_\lambda) = R$, so multiplying by $e_\lambda$ turns any element into its character value: $e_\lambda\, a = \chi_\lambda(a)\, e_\lambda$. Because $\int_A$ is $R$-linear, the block integral is the character value times the block weight, $\int_A e_\lambda\,\rho(\beta_\mathcal{K}) = \chi_\lambda(\beta_\mathcal{K})\, w_\lambda$. Cross-multiplying the two block integrals therefore reduces the first identity to the character ratio: once $\chi_{(1^n)}(\beta_\mathcal{K}) = (-1)^w q^{-2w} \chi_{(n)}(\beta_\mathcal{K})$, both sides equal $(-1)^w q^{-2w} \chi_{(n)}(\beta_\mathcal{K})\, w_{(n)} w_{(1^n)}$.

**The extremal character ratio.** The blocks $V_{(n)}$ and $V_{(1^n)}$ are one-dimensional, with $\sigma_i \mapsto q$ and $\sigma_i \mapsto -q^{-1}$ respectively; these are the two roots of the quadratic relation, and hence $\sigma_i^{-1} \mapsto q^{-1}$ and $\sigma_i^{-1} \mapsto -q$. A one-dimensional representation turns a braid word into the product of the scalars of its letters. For $\beta_\mathcal{K} = \sigma_{i_1}^{\epsilon_1}\cdots\sigma_{i_\ell}^{\epsilon_\ell}$ of writhe $w = \sum_j \epsilon_j$ this gives $\chi_{(n)}(\beta_\mathcal{K}) = q^{w}$ and $\chi_{(1^n)}(\beta_\mathcal{K}) = (-q^{-1})^{w}$, independent of which generators occur, so

$$
  \frac{\chi_{(1^n)}(\beta_\mathcal{K})}{\chi_{(n)}(\beta_\mathcal{K})}
  = (-1)^{w} q^{-2w}.
$$

Since $q$ is a unit of $R$, this is a unit depending only on $w$, and in particular it is never zero; a quantity that never vanishes cannot separate bosonic from fermionic braids. The symmetric character $q^w$ is also a unit, so when $w_{(n)}$ is invertible the denominator of $F_{\mathrm{Pauli}}$ is invertible and dividing the first identity by it gives $F_{\mathrm{Pauli}}(\beta_\mathcal{K}) = (-1)^w q^{-2w} w_{(1^n)}/w_{(n)}$.

**Equal block weights.** When the two extremal weights agree, $w_{(1^n)} = w_{(n)}$, the weights cancel and

$$
  F_{\mathrm{Pauli}}(\beta_\mathcal{K})
  \;=\;
  \frac{\chi_{(1^n)}(\beta_\mathcal{K})}
       {\chi_{(n)}(\beta_\mathcal{K})}
  \;=\; (-1)^{w} q^{-2w}. \qquad \square
$$
