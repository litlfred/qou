The [proposition](#prop:confinement-operator-selection) is a statement about braid words. This remark records how the model uses it and how it relates to the link-theoretic statement and to the operator-space data.

**The selection principle.** The model encodes confinement, the requirement that no proper subset of the three quarks can be isolated, as the requirement that the braid closure be a nontrivial three-component Brunnian link. Among three-strand braid closures, the Borromean braid $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ is selected as the confinement operator by crossing-minimal Brunnian nontriviality. This is a modelling choice, not a theorem.

**The link-theoretic form.** The proposition certifies nontriviality by the Jones polynomial, which is sufficient but not known to be complete for links. The stronger statement, that no three-strand braid with fewer than six crossings closes to a nontrivial three-component Brunnian link, needs no link invariant and is proved below. The closure of $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$ is the Borromean rings: three components, all pairwise linking numbers zero, and every two-component sublink the unlink, so it is a nontrivial Brunnian link \cite{kawauchi1996}. (The braid-level form of this statement is [the Brunnian property of $\mathcal{B}_3$](#prop:brunnian-property-of-borromean).)

Now let a word with fewer than six letters close to a Brunnian link with three components. Then the braid is pure, and any two components form an unlink, so their linking number is $0$. Hence the signs of the crossings between any two strands add up to $0$. Such a word cancels to the empty word, so its closure is the unlink. To see this, note that removing a neighbouring pair $\sigma_i^{\pm1}\sigma_i^{\mp1}$ changes neither property, and suppose that a nonempty word remains in which no neighbours cancel. The signs of all its crossings add up to $0$, so it has two or four letters. Let $i \neq j$.

- If it is $\sigma_i^m$, all crossings are between the same two strands, so $m = 0$.
- If it is $\sigma_i^m\sigma_j^n$, then $m$ and $n$ are even, because the strands return to their places. So the first $m$ crossings are the only ones between their two strands, and $m = 0$.
- If it is $\sigma_i^k\sigma_j^m\sigma_i^l$, then $m$ is even: otherwise the transposition of $\sigma_j$ would be a power of the transposition of $\sigma_i$. So $m = \pm2$ and $k, l = \pm1$. The two middle crossings are the only ones between their two strands, and their signs add up to $m \neq 0$.
- If it has four alternating letters, it permutes the strands by the square of a three-cycle, which is not the identity.

Every case contradicts one of the two properties. This is proved in Lean as `mk_eq_one_of_length_lt_six`. This selection uses no physical input.

**Operator space.** This selection takes place on braid space, where the Brunnian condition can be stated. A minimum-action functional on the Frobenius Gram matrix selects a different operator. The normal form $\mathrm{NF}(\mathcal{B}_3)$ is $\approx 99.8\%$ the identity $\mathbf{1}$, and the identity is the most costly channel, so in operator space $\mathcal{B}_3$ carries nearly the maximal cost and a cost-minimising program settles on the cheapest mesonic channel $L_\pm$. The Gram and Markov-trace data therefore serve as a consistency check on the operator that the topology selects.

**Candidate operator comparison.** Nine candidate confinement operators are compared by applying each to the typed crossings and recording three quantities:

1. **Character channels**: $\chi_\lambda(\Phi \cdot \mathrm{crossings})$ for $\lambda = (3), (2,1), (1,1,1)$, evaluated on the irreducible representations of $H_3(q)$
2. **Markov trace**: $\mathrm{tr}_M(\Phi \cdot \mathrm{crossings})$ (categorical action)
3. **Demand channels**: number of negative NF coefficients in the confined state

**Naive ranking.** Minimising demand channels and then $\mathfrak{E}_\times$ selects $L_+$. $L_+$ represents a pairwise binding. An operator-space cost-minimisation settles in this channel. The closure of $L_+ = \sigma_0\sigma_1$ has a single component, because the permutation of $\sigma_0\sigma_1$ is a three-cycle, so the requirement of a three-component Brunnian closure excludes it.
