*Let $R$ be a commutative ring, $h \in R$, and let $\sigma_0, \sigma_1$ in an $R$-algebra satisfy $\sigma_i^2 = h\,\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. Put $V = \sigma_0\sigma_1^{-1} = \sigma_0(\sigma_1 - h)$ and $W = \operatorname{span}\{\sigma_0, \sigma_1, V\}$, the directions of the [photon](#def:photon). Then*

$$
  [\,\sigma_0 + \sigma_1,\; V - h\,\sigma_1\,] = \sigma_1 - \sigma_0 ,
$$

*and $\sigma_1 - \sigma_0 \neq 0$ in $H_3(q)$ over any nontrivial $R$. So a commutator of two non-commuting elements of $W$ can lie in $W$ again.*

**Proof.** Write $V - h\sigma_1 = \sigma_0\sigma_1 - h\sigma_0 - h\sigma_1$. Expand both products and reduce $\sigma_i^2$ with the quadratic relation. The two products then differ by $\sigma_1 - \sigma_0 + \sigma_1\sigma_0\sigma_1 - \sigma_0\sigma_1\sigma_0$, and the braid relation removes the last two terms. In the regular representation of $H_3(q)$, $\sigma_1 - \sigma_0$ sends $T_e$ to $T_1 - T_0 \neq 0$. $\square$

The space $W$ is not closed under the commutator: $[\sigma_0, \sigma_1] \notin \operatorname{span}\{1\} + W$ (Lean `QOU.HeckeH3Model.commutator_not_mem_F1`). An exact computation over $\mathbb{Q}(q)$ shows that its Lie closure is

$$
  \mathfrak{g}_W = W \oplus \operatorname{span}\{[\sigma_0, \sigma_1],\; \sigma_0\sigma_1\sigma_0\},
$$

of dimension $5$, and that it does not contain $1$. One bracket of photon directions therefore reaches the electron word $\sigma_0\sigma_1\sigma_0$. The identity above also shows that the Baker–Campbell–Hausdorff series gives no selection rule on $W$: its second-order term can stay inside $W$.
