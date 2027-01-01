Write $V_i = \sum_j V(i,j)$ for the potential that the site $i$ sees when all sites are charged. Then $\sum_i V_i = 2\sum_{\{i,j\}} V(i,j)$.

*Pair correlations cancel.* Sum $V_i$ over the sites of $P$. Pairs inside $P$ are counted twice and pairs between $P$ and $S \setminus P$ once. The same holds for $S \setminus P$, with the same mixed pairs. So the mixed pairs drop out of the difference, and
$$
  2\bigl(E_V(S \setminus P) - E_V(P)\bigr) = \sum_{i \notin P} V_i - \sum_{i \in P} V_i .
$$
Averaging over $\mu$ gives $2\Delta_V = \sum_i (1 - 2p_i)\,V_i$.

*The criterion.* Since $A = 2Z + 1$, we have $A(1 - 2p_i) = 1 + 2(Z - A p_i)$. So twice the two sides of the equation differ by
$$
  2A\,\Delta_V - \sum_i V_i = 2\sum_i (Z - A p_i)\,V_i .
$$
Put $e_i = Z - A p_i$. If all $e_i = 0$, the right side is zero and the equation holds, because $2$ can be cancelled.

*The converse.* Let the equation hold for every $V$. Take $V$ equal to $1$ on one pair $\{i,j\}$ and $0$ on all others. Then only $V_i = V_j = 1$ are nonzero, and $e_i + e_j = 0$. There are at least three sites, so for a third site $k$ also $e_i + e_k = 0$ and $e_j + e_k = 0$. Adding the first two and subtracting the third gives $2e_i = 0$, so $e_i = 0$.

*Equal potentials.* If $V$ is constant on pairs, all $V_i$ are equal. Each set $P$ has $Z$ sites, so $\sum_i p_i = Z$ and $\sum_i e_i = AZ - AZ = 0$. The right side vanishes for every $\mu$.
