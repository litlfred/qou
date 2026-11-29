*Proof.*
A separable algebra has $\mathrm{HH}^k(A, M) = 0$ for $k \geq 1$ and
every bimodule $M$ (Hochschild 1945; this is the associative analogue
of Whitehead's lemma, not Whitehead's lemma itself).  A semisimple
algebra over a field of characteristic zero is separable.  The
spectral sequence $E_r^{p, q} \Rightarrow \mathrm{HH}^{p+q}$ then has
$E_\infty^{p,q} = 0$ for $p + q \geq 1$, and $E_\infty^{0, 0} =
\mathrm{HH}^0 = Z(A)$. Nothing here forces the differentials $d_r$ to
vanish.

**Corollary (mass functional is a q-deformed Wedderburn-weighted centre projection).**
*The categorical mass functional pairs the Frobenius integral
$\int_A : A \to R$ with the centre via the Wedderburn decomposition
([categorical mass, Markov](#prop:categorical-mass-markov)):*

$$
  \mathfrak{m}_{q,\mathcal{K}}
  \;=\; \sum_{\lambda \,\vdash\, n} w_\lambda(q) \cdot \frac{\chi_\lambda(\rho(\beta_\mathcal{K}))}{\dim_q V_\lambda},
  \qquad w_\lambda(q) = \frac{\dim_q^2 V_\lambda}{[n]_q!},
$$

*The $q$-deformed Wedderburn weights $w_\lambda(q)$ are bounded, but
$\sum w_\lambda(q) \neq 1$ at $q \neq 1$ in general (cf.
[Plancherel weights define a probability distribution: $\sum_\lambda w_\lambda = 1$, $0 \leq w_\lambda \leq 1$](#prop:plancherel-weight-boundedness)
for the classical Plancherel measure $w_\lambda(1) = (\dim V_\lambda)^2/n!$
that does sum to $1$).  Binning by GB-depth
([curvature-rank stratification](#conj:curvature-rank-gb-stratification))
gives the :refterm[curvature-rank]{#curvature-rank} decomposition
$\mathfrak{m}_{q,\mathcal{K}} = \sum_k \alpha_k \cdot
\mathfrak{m}^{(k)}_{q,\mathcal{K}}(1)$
([unified mass formula](#conj:unified-curvature-rank-mass-formula)).*

**Frobenius duality of strata.**
*The :refterm[Frobenius pairing]{#frobenius-pairing} $\langle a, b \rangle = \int_A a \cdot b$ gives
a self-duality $A \cong A^{\vee}$
([Yekutieli rigidity](#prop:vol-through-tau)).
Under this duality the GB filtration
$J^0 \supset J^1 \supset \cdots \supset J^N$ maps to its annihilator
filtration*

$$
  (J^\ell)^\perp \;=\; \{a : {\textstyle\int_A}\, a \cdot J^\ell = 0\} \;=\; J^{N - \ell}.
$$

*This is **Poincaré duality of curvature-rank strata**: rank-$\ell$
contributions pair with rank-$(N - \ell)$ contributions under the
Frobenius integral.  The chirality stratum (S-anti-invariant rank
$\geq 2$) is self-dual under combined S-reversal and rank inversion.*

The duality of strata fails on the centre; see [the remark on strata duality](#rem:spectral-sequence-collapse-strata).

**Practical consequence.**
*categorical derivation steps need only enumerate central idempotents $e_\lambda$,
compute their GB-depth, evaluate $\chi_\lambda$ via Hoefsmit seminormal
form ([Hoefsmit pipeline](#conj:hoefsmit-scattering-pipeline)), and
sum $\sum_\lambda w_\lambda \cdot \chi_\lambda(\beta) / \dim_q V_\lambda$
binning by $\mathrm{depth}(\lambda)$.  This uses only the centre
$Z(A) = E_\infty^{0,0}$, so no page of the spectral sequence is
needed. That is not because the differentials $d_r$ vanish, which
is not shown.*

The grading of the centre by partition depth used in this step is not established; see [the remark on strata duality](#rem:spectral-sequence-collapse-strata).

$\square$
