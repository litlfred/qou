**Idea.** Both conditions are one count of the rank of $A$, done in two ways.

The algebra $A = H_n(R, q)$ is free over $R$ with basis $\{T_w\}_{w \in S_n}$, for every $q$, so its rank is $n!$. On the other side, $\mathrm{End}_R(V_\lambda)$ is free of rank $(\mathrm{rank}\, V_\lambda)^2$, so the product $\prod_\lambda \mathrm{End}_R(V_\lambda)$ is free of rank $\sum_\lambda (\mathrm{rank}\, V_\lambda)^2$. Over a nonzero commutative ring isomorphic free modules have the same rank. Therefore
$$
  \sum_{\lambda} (\mathrm{rank}\, V_\lambda)^2 = n! .
$$
Dividing by $n!$ proves (2). Each term $(\mathrm{rank}\, V_\lambda)^2$ is a natural number, and it is at most the sum of all of them, which is $n!$. Dividing by $n!$ proves (1). The divisions take place in $\mathbb{Q}$, not in $R$, so $n!$ need not be a unit of $R$.

The count uses the splitting and nothing else about $q$. When the quantum integers $[1]_q, \dots, [n]_q$ are units the blocks are labelled by the partitions $\lambda \vdash n$, and $\mathrm{rank}\, V_\lambda = f^\lambda$ does not depend on $q$.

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
