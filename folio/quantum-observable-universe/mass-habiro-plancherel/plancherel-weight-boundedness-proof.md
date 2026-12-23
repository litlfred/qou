**Idea.** Both conditions are one count of the dimension of $A$, done in two ways.

The algebra $A = H_n(R, q)$ has the basis $\{T_w\}_{w \in S_n}$ for every $q$, so $\dim A = n!$. On the other side, $A \cong \bigoplus_\lambda \mathrm{End}(V_\lambda)$ has dimension $\sum_\lambda (\dim V_\lambda)^2$. Therefore
$$
  \sum_{\lambda} (\dim V_\lambda)^2 = n! .
$$
Dividing by $n!$ proves (2). Each term $(\dim V_\lambda)^2$ is a natural number, and it is at most the sum of all of them, which is $n!$. Dividing by $n!$ proves (1).

The count uses the splitting and nothing else about $q$. When $q$ is not a root of unity the blocks are labelled by the partitions $\lambda \vdash n$, and $\dim V_\lambda = f^\lambda$ does not depend on $q$.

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
