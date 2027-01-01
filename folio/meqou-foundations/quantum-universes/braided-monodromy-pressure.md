Let $R$ be a ring (not necessarily commutative), define the Reeb pressure operator on an invertible element $u$ with two-sided inverse $u^{-1}$ by $\mathrm{P}(u) := u + u^{-1} - 2$, and let $\sigma, \sigma^{-1}, h \in R$ satisfy $\sigma \sigma^{-1} = \sigma^{-1} \sigma = 1$, $h x = x h$ for all $x \in R$, and the Hecke relation $\sigma^2 = h \sigma + 1$. Then:

1. *(Monodromy square identity.)* Independently of the Hecke relation, $\mathrm{P}(\sigma^2) = (\sigma - \sigma^{-1})^2$.
2. *(Hecke monodromy pressure.)* Under $\sigma^2 = h \sigma + 1$, one has $\sigma - \sigma^{-1} = h$ and hence $\mathrm{P}(\sigma^2) = h^2$ (equivalently $\sigma^2 + \sigma^{-2} = 2 + h^2$).

**Proof.** Expanding $(\sigma - \sigma^{-1})^2 = \sigma^2 - \sigma \sigma^{-1} - \sigma^{-1} \sigma + \sigma^{-2} = \sigma^2 + \sigma^{-2} - 2 = \mathrm{P}(\sigma^2)$ proves item 1. For item 2, multiplying $\sigma^2 = h \sigma + 1$ on the left by $\sigma^{-1}$ and using centrality of $h$ gives $\sigma = h + \sigma^{-1}$, i.e. $\sigma - \sigma^{-1} = h$; substituting into item 1 yields $\mathrm{P}(\sigma^2) = h^2$. $\square$
