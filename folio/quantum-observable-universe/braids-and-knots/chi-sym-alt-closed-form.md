Let $R$ be a commutative ring and $q \in R$ a unit, and put $H_A = q - q^{-1}$. Let $\mathbf{H}$ be the Iwahori–Hecke algebra over $R$ of a symmetric Coxeter matrix (for example $\mathbf{H}_n(q)$), with Iwahori generators $T_g$, $(T_g - q^2)(T_g + 1) = 0$, and normalised generators $\sigma_g = q^{-1}T_g$, which satisfy $\sigma_g^2 = H_A\sigma_g + 1$. Write $\chi_{\mathrm{sym}}$ and $\chi_{\mathrm{alt}}$ for the characters of the two one-dimensional Wedderburn blocks, the algebra maps $\mathbf{H} \to R$ with $\sigma_g \mapsto q$ and $\sigma_g \mapsto -q^{-1}$ respectively. Let $\beta$ be a word $\prod_k (\sigma_{g_k} + d_k\cdot 1)$ in $\mathbf{H}$.

**Per-factor product.** For a single letter $\sigma + d\cdot 1$,

$$
\chi_{\mathrm{sym}}(\sigma + d)\,\chi_{\mathrm{alt}}(\sigma + d)
  = (q + d)\,(-q^{-1} + d) = d^2 - 1 + d\,H_A =: f(d),
$$

and for the word, $\chi_{\mathrm{sym}}(\beta)\,\chi_{\mathrm{alt}}(\beta) = \prod_k f(d_k)$.

**Stationarity.** Without division,

$$
4\,f(d) = (2d + H_A)^2 - H_A^2 - 4 .
$$

All of the $d$-dependence lies inside a perfect square in the offset $2d + H_A$, which vanishes exactly at the $ud$ value $2d + H_A = 0$. Hence a perturbation of the offset away from the $ud$ value enters the product at second order.

**Closed form.** Sort the letters of $\beta$ into $n_\sigma$ letters with $d = 0$, $n_{\sigma^{-1}}$ with $d = -H_A$, $n_{ud}$ with $2d + H_A = 0$, and a set $P$ of remaining letters. Then

$$
4^{\,n_{ud}}\,\chi_{\mathrm{sym}}(\beta)\,\chi_{\mathrm{alt}}(\beta)
  = (-1)^{\,n_\sigma + n_{\sigma^{-1}} + n_{ud}}
    \left(4 + H_A^2\right)^{\,n_{ud}}
    \prod_{d \in P} f(d),
$$

and, when $2$ is a unit in $R$,

$$
\chi_{\mathrm{sym}}(\beta)\,\chi_{\mathrm{alt}}(\beta) = (-1)^{\,n_\sigma + n_{\sigma^{-1}} + n_{ud}}\left(1 + H_A^2/4\right)^{n_{ud}}\prod_{d \in P} f(d) .
$$

**Colour-blind corollary.** If every letter of $P$ also satisfies $2d + H_A = 0$, then

$$
4^{\,n_{ud} + |P|}\,\chi_{\mathrm{sym}}(\beta)\,\chi_{\mathrm{alt}}(\beta)
  = (-1)^{\#\beta}\left(4 + H_A^2\right)^{\,n_{ud} + |P|} .
$$

The implication runs only in this direction: putting the letters of $P$ at the $ud$ value specialises the general statement, while the specialised one no longer records their offsets.
