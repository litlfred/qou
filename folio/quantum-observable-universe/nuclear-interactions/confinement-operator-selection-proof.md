## Topological selection versus operator-space cost

A topological principle selects the Borromean braid $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ as the confinement operator. The model encodes confinement, the requirement that no proper subset of the three quarks can be isolated, as the requirement that the braid closure be a nontrivial three-component Brunnian link. $\mathcal{B}_3$ is a crossing-minimal three-strand braid with this property (shown below).

This selection takes place on braid space, where the Brunnian condition can be stated. A minimum-action functional on the Frobenius Gram matrix selects a different operator. The normal form $\mathrm{NF}(\mathcal{B}_3)$ is $\approx 99.8\%$ the identity $\mathbf{1}$, and the identity is the most costly channel, so in operator space $\mathcal{B}_3$ carries nearly the maximal cost and a cost-minimising program settles on the cheapest mesonic channel $L_\pm$. The Gram and Markov-trace data therefore serve as a consistency check on the operator that the topology selects.

## Candidate operator comparison

Nine candidate confinement operators are compared by applying each to the typed crossings and recording three quantities:

1. **Net constraint**: $|\mathrm{net}(\Phi \cdot \mathrm{crossings}) - \mathrm{net}_{\mathrm{target}}|$
2. **Markov trace**: $\mathrm{tr}_M(\Phi \cdot \mathrm{crossings})$ (categorical action)
3. **Demand channels**: number of negative NF coefficients in the confined state

**Naive ranking.** Minimising demand channels and then $\mathfrak{E}_\times$ selects $L_+$. $L_+$ represents a pairwise binding. An operator-space cost-minimisation settles in this channel. The closure of $L_+ = \sigma_0\sigma_1$ has a single component, because the permutation of $\sigma_0\sigma_1$ is a three-cycle, so the requirement of a three-component Brunnian closure excludes it.

**Topological selection.** The closure of $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ is the Borromean rings: three components, all pairwise linking numbers zero, and every two-component sublink the unlink, so it is a nontrivial Brunnian link \cite{kawauchi1996}. (The braid-level form of this statement is [the Brunnian property of $\mathcal{B}_3$](#prop:brunnian-property-of-borromean).) No three-strand braid with fewer than six crossings closes to a nontrivial three-component Brunnian link. The closure of such a braid is a three-component link of crossing number at most five. In the Rolfsen table every prime link with three components has at least six crossings \cite{rolfsen}, so the closure is split or composite. A Brunnian link has every proper sublink trivial. A split three-component link that is not the unlink has a nontrivial proper sublink: a knotted component, or a split-off linked pair. A composite three-component link of crossing number at most five is the connected sum of two Hopf links, and its two end components form a Hopf link. In neither case is the link nontrivially Brunnian. This selection uses no physical input; the comparison of $\mathrm{net}$ values with physical data lies outside the proof (see the physical-interpretation remark following this proof).
