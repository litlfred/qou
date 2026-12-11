Let $\mathfrak{H}_p = [K_1, \ldots, K_n]_p \oplus \mathcal{L}$ be a :refterm[hadron]{#hadron}
with composite knot $K_{\mathfrak{H}} = \hat{\beta}_{\mathfrak{H}}$.  Let $\mathcal{T}(\mathfrak{H}_p)$
be the categorical transfer matrix
([categorical transfer matrix](#def:categorical-transfer-matrix)).
Then:

1. **Constituent-composite agreement.**  Suppose the braid word
   $\beta_{\mathfrak{H}}$ is generator-monotone, or a cyclic rotation of
   a generator-monotone word. Then the composite invariant is
   *derived from* the constituents rather than independent of them:
   the Markov trace computed from the constituent insertion points
   $(z_1, \ldots, z_n)$ is the composite invariant.  Concretely,

   $$
     \prod_{i=0}^{n-2} \hat{V}_i^{\mathrm{const}}(q)
     = 
     \hat{V}^{\mathrm{comp}}(q)
     = 
     \mathrm{tr}_M\bigl(\rho(\beta_{\mathfrak{H}})\bigr)
     = P_{K_{\mathfrak{H}}}(q),
   $$

   the unnormalised Markov-trace polynomial of the closure.

2. **Path independence on $\mathcal{S}_p$ (conditional on
   [vertex operators factor through $\mathcal{S}_p$](#conj:vertex-is-exceptional-divisor)).**
   Assume that conjecture, so that every braiding operation on
   $\mathfrak{H}$ takes place in the :refterm[exceptional divisor]{#exceptional-divisor}
   $\mathcal{S}_p$ and is recorded by the braid word it produces.
   Then two braiding operations
   $T_1, T_2$ on $\mathfrak{H}$ that produce isotopy-equivalent
   configurations
   have the same writhe-normalised categorical transfer matrix:
   $\widehat{\mathcal{T}}(T_1) = \widehat{\mathcal{T}}(T_2)$, where
   $\widehat{\mathcal{T}}$ is computed with the normalised trace
   $\widehat{\mathrm{tr}}_M(\rho(\beta)) = (z\,z_{-})^{-(N-1)/2}\,(z/z_{-})^{-e(\beta)/2}\,\mathrm{tr}_M(\rho(\beta))$
   for $\beta \in B_N$ of exponent sum $e(\beta)$, with $z_{-} = z - (q - q^{-1})$ the value of the trace on $\sigma_i^{-1}$. Braid words related
   by conjugation alone give equal unnormalised traces.  In particular, the
   specific sequence of crossing changes within the exceptional
   divisor $\mathcal{S}_p$ does not affect the result --- only the
   equivalence class of the final configuration matters.

3. **Well-definedness.**  The writhe-normalised categorical transfer matrix
   $\widehat{\mathcal{T}}(\mathfrak{H})$ depends only on the isotopy class of the
   closure $\hat{\beta}_{\mathfrak{H}}$. It is independent of:
   - the braid representative $\beta_{\mathfrak{H}}$,
   - the order of crossings evaluated within $\mathcal{S}_p$.

   Independence of the PawLei embedding $\iota_{j_i}$ of each
   constituent is not asserted.
