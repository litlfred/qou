The idea is that a sum over all channel configurations of a product of per-nucleon factors is a product of per-nucleon sums. Each nucleon chooses its channel independently of the others, so the $4^A$-term sum collapses to $A$ sums of four terms each, and a $\beta^-$ decay changes exactly one of these factors.

By the [per-nucleon decomposition](#def:per-nucleon-channel-decomposition), the weight of a configuration $(c_1, \ldots, c_A)$ is the product $\prod_{m=1}^{A} G_{n_m}(c_m)$, where $n_m \in \{P, N\}$ is the type of the $m$-th nucleon and $c_m$ ranges over its four channels. Distributivity gives

$$
  \sum_{c_1, \ldots, c_A} \prod_{m=1}^{A} G_{n_m}(c_m)
  = \prod_{m=1}^{A} \Bigl(\sum_{c} G_{n_m}(c)\Bigr),
$$

since expanding the product on the right produces each configuration exactly once. Write $a = \sum_c G_P(c)$ and $b = \sum_c G_N(c)$ for the per-nucleon channel sums. The parent nucleus, with $Z$ protons and $N$ neutrons, then contributes $a^Z b^N$.

In $\beta^-$ decay one neutron becomes a proton and every other nucleon is a spectator, keeping its type. The daughter has $Z+1$ protons and $N-1$ neutrons and contributes $a^{Z+1} b^{N-1}$. The summed difference is

$$
  \sum_{c_1, \ldots, c_A}
  \Bigl(\prod_{m=1}^{A} G_{n'_m}(c_m) - \prod_{m=1}^{A} G_{n_m}(c_m)\Bigr)
  = a^{Z+1} b^{N-1} - a^{Z} b^{N}
  = a^Z\, b^{N-1}\,(a - b),
$$

where $n'_m$ is the daughter type. The common factor $a^Z b^{N-1}$ is the contribution of the $Z$ spectator protons and the $N-1$ spectator neutrons, and $a - b$ is the change at the one nucleon that converts. The identity is exact and holds for any values of the eight per-nucleon channel weights $G_P(c)$ and $G_N(c)$; in the model they are rational functions of $q$. $\square$
