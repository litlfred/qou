The Markov trace of the nuclear braid is a link invariant that grows exponentially with $A$ ([Markov trace factorization](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation)). In the ratio of the parent and daughter traces of a beta decay, the growth common to both cancels.

*Let the decay convert nucleon $p$ from :refterm[neutron]{#categorical-neutron} to :refterm[proton]{#categorical-proton}, and let $\hat{V}_i = z \cdot a_i + b_i$ be the Markov-traced generator volume at $\sigma_i$, for parent and daughter. Suppose the daughter volumes are nonzero. Then $\hat{V}_i^{\mathrm{par}} = \hat{V}_i^{\mathrm{dau}}$ for every $i > p$, and the squared ratio of the two traces is a product over the generators $i \leq p$ alone:*

$$
  \left|\frac{\mathrm{tr}(\mathcal{N}(Z, N))}{\mathrm{tr}(\mathcal{N}(Z+1, N-1))}\right|^2
  =
  \prod_{i \leq p}
  \left|
    \frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}
  \right|^2 .
$$
