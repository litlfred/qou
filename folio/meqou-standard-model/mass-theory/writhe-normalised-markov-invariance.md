*Let $R$ be a commutative ring, $z, h \in R$, and $\mathrm{tr}_M$ the Markov trace on the Hecke tower $H_\infty$ ($\sigma_m^2 = h\,\sigma_m + 1$) of [the Markov trace functional](#meqou-geometry-and-mass:prop:markov-trace-hecke-functional). Let $a, b$ be units of $R$ with*

$$
  a\,b = z, \qquad b^{-1} a = z - h = z_-,
$$

*so that $z$ and $z_-$ are units, $a^2 = z\,z_-$ and $b^2 = z/z_-$. For $X \in H_m$, read on $m + 1$ strands with exponent sum $e$, put*

$$
  \widehat{\mathrm{tr}}_{m,e}(X) = a^{-m}\, b^{-e}\, \mathrm{tr}_M(X).
$$

*Then $\widehat{\mathrm{tr}}$ is unchanged by each Markov move:*

1. *conjugation: $\widehat{\mathrm{tr}}_{m,e}(u X u^{-1}) = \widehat{\mathrm{tr}}_{m,e}(X)$ for every unit $u$ of $H_\infty$;*
2. *positive stabilisation: $\widehat{\mathrm{tr}}_{m+1,\,e+1}(X\sigma_m) = \widehat{\mathrm{tr}}_{m,e}(X)$ for $X \in H_m$;*
3. *negative stabilisation: $\widehat{\mathrm{tr}}_{m+1,\,e-1}(X\sigma_m^{-1}) = \widehat{\mathrm{tr}}_{m,e}(X)$ for $X \in H_m$.*

*Hence, by [Markov's theorem](#meqou-foundations:prop:markov-theorem), the value of $\widehat{\mathrm{tr}}$ on the image of a braid depends only on the isotopy class of its closure.*

With $N = m + 1$ strands the factor is $(z\,z_-)^{-(N-1)/2}(z/z_-)^{-e/2}$, the writhe normalisation \cite{jones1987} of [level independence of the transfer operator](#prop:transfer-matrix-level-independence). The square roots are not taken: $a$ and $b$ are given with the two relations above, so the statement holds over any commutative ring in which such units exist.
