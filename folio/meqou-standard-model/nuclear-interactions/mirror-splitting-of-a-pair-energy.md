*Let $R$ be a commutative ring and $W \colon R^A \to R^A$ a linear map with $\langle x, Wy\rangle = \langle y, Wx\rangle$ for all $x, y$, where $\langle x, y\rangle = \sum_i x_iy_i$. Put $E(Q) = \langle Q, WQ\rangle$ and $\mathbf 1 = (1, \dots, 1)$.*

*(a) For all $s \in R$ and $\mu \in R^A$*
$$
  E(s\mathbf 1 + \mu) - E(s\mathbf 1 - \mu) = 4s\,\langle \mathbf 1, W\mu\rangle .
$$

*(b) If $W\mathbf 1 = 0$, then $E(\mathbf 1 - Q) = E(Q)$ for all $Q \in R^A$.*

*(c) Let $f$ be a function on the subsets of an $A$-element set with $f(S^{c}) = f(S)$ for all $S$, with values in a commutative monoid. For $0 \le Z \le A$, the sum of $f$ over the subsets with $Z$ elements equals the sum of $f$ over the subsets with $A - Z$ elements. If the values are in a linearly ordered set, the two maxima are equal.*

*Reading.* Let $Q_i = 1$ if there is a proton at the site $i$ and $Q_i = 0$ if there is a neutron. The mirror nucleus has the charges $\mathbf 1 - Q$. If $2$ is a unit in $R$, take $s = \tfrac12$ and $\mu = Q - \tfrac12\mathbf 1$, and let $w_i = \sum_j W_{ij}$ be the sum of the row $i$ of the matrix of $W$. Then (a) says
$$
  E(Q) - E(\mathbf 1 - Q) \;=\; \sum_{i \text{ proton}} w_i \;-\; \sum_{i \text{ neutron}} w_i .
$$
$E$ counts each pair twice. If $W_{ij} = \varepsilon$ for all $i \ne j$ and $W_{ii} = 0$, then $w_i = (A-1)\varepsilon$ and the difference is $(A-1)(Z-N)\,\varepsilon$, twice the value $\varepsilon(A-1)T_z$ found from [the sum over the quark charges](#prop:quark-charge-pairs-isobaric-line).

So a mirror difference sees only the $A$ row sums of the interaction, and not the separate pairs. By (b) it is zero if every row sum is zero. This is the case for the Laplacian of a finite graph and for its pseudo-inverse, that is, for the energy of a closed network, where only the deviation of the charges from their mean counts. A model of the Coulomb energy of this kind gives no difference between mirror nuclei, on any graph. If $2$ is not a zero divisor in $R$, the converse also holds: when $E(\mathbf 1 - Q) = E(Q)$ for all $Q$, the choice $Q = 0$ gives $\langle\mathbf 1, W\mathbf 1\rangle = 0$, then $2\langle Q, W\mathbf 1\rangle = 0$ for all $Q$, and so $W\mathbf 1 = 0$.

Part (c) is for the energy of a nucleus that is a sum or a maximum over all placements of the protons. If each placement has the same energy as its mirror, so has the nucleus.
