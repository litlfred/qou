<!-- Extracted verbatim from content/quantum-observable-universe/mass-theory/spectral-sequence-collapse-proof.md at commit 9732086f7d0 (lines 10-30 and 49-55; the Frobenius-duality-of-strata paragraph, lines 32-47, is omitted). -->

**Corollary (mass functional is a q-deformed Wedderburn-weighted centre projection).**
*The categorical mass functional pairs the Frobenius integral
$\int_A : A \to R$ with the centre via the Wedderburn decomposition
([categorical mass, Markov](#prop:categorical-mass-markov)):*

$$
  \mathfrak{m}_{q,\mathcal{K}}
  \;=\; \sum_{\lambda \,\vdash\, n} \tilde w_\lambda \cdot \frac{\chi_\lambda(\rho(\beta_\mathcal{K}))}{\dim_q V_\lambda},
  \qquad \tilde w_\lambda = \frac{\dim_q^2 V_\lambda}{[n]_q!},
$$

*q-deformed Wedderburn weights $\tilde w_\lambda$, bounded but
$\sum \tilde w_\lambda \neq 1$ at $q \neq 1$ in general (cf.
[`prop:plancherel-weight-boundedness`](#prop:plancherel-weight-boundedness)
for the classical Plancherel measure $w_\lambda = (\dim V_\lambda)^2/n!$
that does sum to $1$).  Binning by GB-depth
([curvature-rank stratification](#prop:curvature-rank-gb-stratification))
gives the curvature-rank decomposition
$\mathfrak{m}_{q,\mathcal{K}} = \sum_k \alpha_k \cdot
\mathfrak{m}^{(k)}_{q,\mathcal{K}}(1)$
([unified mass formula](#prop:unified-curvature-rank-mass-formula)).*

**Practical consequence.**
*Numerical pipelines need only enumerate central idempotents $e_\lambda$,
compute their GB-depth, evaluate $\chi_\lambda$ via Hoefsmit seminormal
form ([Hoefsmit pipeline](#conj:hoefsmit-scattering-pipeline)), and
sum $\sum_\lambda w_\lambda \cdot \chi_\lambda(\beta) / \dim_q V_\lambda$
binning by $\mathrm{depth}(\lambda)$.  No higher-page differentials
$d_r$ ($r \geq 1$) need ever be computed — they all vanish.*
