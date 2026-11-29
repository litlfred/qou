*Proof.*
The classical Plancherel identity for the symmetric-group regular
representation, lifted to the Hecke algebra via the Wedderburn--Artin
decomposition
([Wedderburn trace](#prop:wedderburn-trace-identity)):

$$
  \dim_\mathbb{Q} A \;=\; n!
  \;=\; \sum_{\lambda \,\vdash\, n} (\dim V_\lambda)^2.
$$

(The Hecke irrep dimensions $\dim V_\lambda$ are $q$-independent for
generic $q$ — they coincide with the symmetric-group irrep
dimensions $f_\lambda$.)  Dividing by $n!$ proves (2).  Each summand
is a non-negative ratio bounded by the total sum, proving (1).

**Conditional on the [unified mass formula](#conj:unified-curvature-rank-mass-formula).** The bound below concerns the defined strata sum only; it does not use, and does not establish, the conjectured decomposition of the mass into those strata.

**Consequence for the :refterm[curvature-rank]{#curvature-rank} functionals.**
*The strata-sum
$\mathfrak{m}^{(k)}_{q,\mathcal{K}}(\mathcal{T})
= \sum_{\lambda \in \Lambda_k}
   w_\lambda \cdot \log\bigl|\!\int_{A_\lambda}\!\rho(\beta_\mathcal{K})
   \cdot \mathcal{T}\bigr|$
of the unified mass formula
([unified mass formula](#conj:unified-curvature-rank-mass-formula))
is bounded by $\sup_{\lambda \in \Lambda_k} \bigl|\log
\bigl|\!\int_{A_\lambda}\!\cdot\bigr|\bigr| \cdot \sum_{\lambda
\in \Lambda_k} w_\lambda \leq \sup |\log|\!\int|\!|$, since
$\sum_{\lambda \in \Lambda_k} w_\lambda \leq \sum_\lambda w_\lambda
= 1$.*

*The total mass functional
$\mathfrak{m}_{q,\mathcal{K}}(\mathcal{T}) = \sum_k \alpha_k
\mathfrak{m}^{(k)}_{q,\mathcal{K}}(\mathcal{T})$ is therefore
absolutely convergent for any bounded $|\alpha_k|$, with no
super-exponential divergence at large $n$.* $\square$
