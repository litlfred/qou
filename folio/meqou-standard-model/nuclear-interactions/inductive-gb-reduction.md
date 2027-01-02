Compute the nuclear normal form inductively by reducing intermediate words after each multiplication.

*Let the product lie in the Hecke algebra $H_n(q)$, with $n = 3A$ for the nuclear core $\mathcal{B}_K \in H_{3A}(q)$, with standard basis $\{T_w\}_{w \in S_n}$. Start from the first nucleon normal form $\mathcal{N}_{\le 1} = \mathfrak{N}_1$ on three strands, and at each step set $\mathcal{N}_{\le k+1} = r(\mathcal{N}_{\le k} \cdot C \cdot \mathfrak{N}_{k+1}, G)$, where $\mathfrak{N}_{k+1}$ is the normal form of the new nucleon on its own three strands, $C$ is a typed crossing on the joining generator $\sigma_g$, and $r(\cdot, G)$ is the Gröbner–Shirshov reduction. Assume that at every step the products of basis words do not split: every basis word $T_w$ in the support of $\mathcal{N}_{\le k+1}$ is the single word $T_{u c v}$ obtained from some basis word $T_u$ of $\mathcal{N}_{\le k}$, some term $c \in \{1, \sigma_g\}$ of $C$ and some basis word $T_v$ of $\mathfrak{N}_{k+1}$. This holds when the supports are separated, by [the separated-support count](#prop:separated-support-count). Then after the $k$-th inductive step the reduced normal form $\mathcal{N}_{\leq k}$ is a linear combination of at most*

$$
  \min\bigl(6 \cdot 12^{\,k-1},\; n!\bigr)
$$

*basis words.*

The no-splitting hypothesis holds when the supports are separated, that is, when the generators used by $\mathcal{N}_{\le k}$, the generator $\sigma_g$ and the generators used by $\mathfrak{N}_{k+1}$ form three disjoint sets and $\sigma_g$ separates the other two; see [Separated supports do not split](#rem:inductive-gb-reduction-separation). Then the count is exact over a ring with no zero divisors, by [the separated-support count](#prop:separated-support-count).
