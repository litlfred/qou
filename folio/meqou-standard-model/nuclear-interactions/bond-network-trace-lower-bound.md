*Let $R$ be an integral domain of characteristic zero. A network consists of $A$ nucleons, each with three strands whose state space is $R^2$, and of $E$ bonds. A bond joins two strands, and every strand has at most one bond. On each nucleon acts the cell $t\,P + 3(1 - t)$, where $P$ is the sum of the six permutations of the three strands and $t \in R$. On the two strands of a bond acts the operator $w w^{\mathsf T}$, $w = e_1 \otimes e_2 - e_2 \otimes e_1$. Let $Z$ be the trace of the product of all cells with all bonds.*

*(a) Let $O = \{\pm e_1, \pm e_2, \pm e_3\}$ be the vertices of the octahedron, with the usual inner product. Then*
$$
  2^E\,Z = 4^A \sum_{x} \prod_{\text{bonds } uv} \bigl(1 - t\,\langle x_u, x_v\rangle\bigr),
$$
*where $x$ runs over all maps from the nucleons to $O$. Without bonds $Z = 24^A$.*

*(b) Let $R$ be ordered, $|t| \le 1$, and suppose that no bond joins a nucleon to itself. Then*
$$
  2^{\lfloor E/3 \rfloor}\,24^A \;\le\; 3^{\lfloor E/3 \rfloor}\,2^E\,Z, \qquad 2E \le 3A .
$$

*(c) For four nucleons with one bond between any two, the sum in (a) is $144\,(9 - 4t^3 + t^4)$. For $t = \tfrac{39}{25}$ in $\mathbb{Q}$ the trace of this network is negative.*

The cell acts by $3(1 + t)$ on the states of spin $\tfrac32$ and by $3(1 - t)$ on those of spin $\tfrac12$. So up to a factor it is any operator with values $\alpha$ and $\beta$ on the two spins, $\alpha + \beta \ne 0$, with $t = (\alpha - \beta)/(\alpha + \beta)$, and $|t| \le 1$ holds when $\alpha$ and $\beta$ are nonnegative and not both zero. For [a tree of bonds](#prop:bonded-tree-trace) $Z = 24^A/2^E$. By (b), if $|t| \le 1$ and no bond joins a nucleon to itself, the bonds of a network reduce the trace by at most the further factor $(2/3)^{\lfloor E/3\rfloor}$. If one reads a binding energy as a positive multiple of $-\log(Z/24^A)$, then (b) bounds it above by a constant times the number of nucleons. By (c) some condition on $t$ is needed, because the logarithm of a negative number does not exist.

This is a model at $q = 1$ with one kind of bond. The energy scale and the network of a real nucleus are not part of it.
