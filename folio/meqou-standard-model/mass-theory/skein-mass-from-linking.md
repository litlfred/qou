*Let $H$ be a :refterm[hadron]{#hadron} with constituent knots
$K_1, \dots, K_n$, and assume:*

- *(T) the Skein resolution of $H$ terminates in Hopf-linked pairs, with total
  coefficient $Q(q)$, and the disjoint union of the constituents
  $K_1, \dots, K_n$, with coefficient $1$: for the real parameter $q$, in a real vector space $M$
  containing all these terms, $H = Q(q)\,\mathcal{L}_{\mathrm{Hopf}} + \sum_i K_i$;*
- *(L) the mass functional $\mathfrak{m}$ is linear on $M$ (for instance, $M$ the
  span of the terminal pieces of the resolution, with the constituents $K_i$ left
  unresolved);*
- *(V) $\mathfrak{m}$ takes the value $\mathrm{Vol}(K_i)/\hbar_q^{2}$ on
  the constituent $K_i$.*

*Then evaluating $\mathfrak{m}$ on the terminal Skein resolution of $H$
gives*

$$
  \mathfrak{m}(H)
  = 
  Q(q) \cdot \mathfrak{m}(\mathcal{L}_{\mathrm{Hopf}})
  +
  \sum_{i=1}^{n}
  \frac{\mathrm{Vol}(K_i)}{\hbar_q^{2}},
$$

*where the first term is the binding energy from linking, the second is the
constituent mass, and $\hbar_q = 1 - q^{-1}$. The coefficient $Q(q)$ is discussed in
[the linking coefficient](#rem:skein-mass-linking-coefficient).*
