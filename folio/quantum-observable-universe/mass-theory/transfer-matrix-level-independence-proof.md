**Proof.**

**(1) Constituent-composite agreement.**
By
([constituent-composite agreement](#lem:tmli-constituent-composite-agreement)),
which applies under the generator-monotone hypothesis of part (1),
the constituent product $\prod \hat{V}_i^{\mathrm{const}}$ equals the
composite Markov trace
$\mathrm{tr}_M(\rho(\beta_{\mathfrak{H}})) = P_{K_{\mathfrak{H}}}(q)$
as exact elements of the coefficient ring.

**(2) Path independence on $\mathcal{S}_p$.**
All braiding takes place within the :refterm[exceptional divisor]{#exceptional-divisor}
([vertex operators factor through $\mathcal{S}_p$](#conj:vertex-is-exceptional-divisor), a conjecture, so this step is conditional on it).
Two braiding operations $T_1, T_2$ that produce isotopy-equivalent
configurations have braid words $\beta_1, \beta_2$ whose closures
$\hat{\beta}_1, \hat{\beta}_2$ are ambient-isotopic.  By Markov's
theorem $\beta_1$ and $\beta_2$ are related by conjugation and
stabilisation. The trace $\mathrm{tr}_M$ is invariant under conjugation
([Jones--Markov trace](#thm:jones-markov-trace)) and is multiplied by
$z$ or $z_{-}$ under positive or negative stabilisation; the normalising
factor $(z\,z_{-})^{-(N-1)/2}(z/z_{-})^{-e(\beta)/2}$ is unchanged by
conjugation and is multiplied by $z^{-1}$ or $z_{-}^{-1}$ under the two
stabilisations. Hence
$\widehat{\mathrm{tr}}_M(\rho(\beta_1)) = \widehat{\mathrm{tr}}_M(\rho(\beta_2))$
and $\widehat{\mathcal{T}}(T_1) = \widehat{\mathcal{T}}(T_2)$.

The specific sequence of crossings within $\mathcal{S}_p$ does not matter:
all that matters is the isotopy class of the resulting link.  The
blow-down map $\pi$ collapses $\mathcal{S}_p$ to $p$, erasing the
internal history.

**(3) Well-definedness.**
Independence from the braid representative is part (2).  Independence from the order of
crossing evaluation follows from the right-to-left peeling argument
in the Markov trace product
([Markov trace product](#thm:markov-trace-product)): the
generators are peeled in decreasing order, and the result is
independent of the order in which crossings at a fixed generator
were originally applied.  $\square$
