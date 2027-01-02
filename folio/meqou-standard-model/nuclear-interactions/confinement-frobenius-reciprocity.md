*Let $T \in H_n(q)$ be a confined bound-state operator selected by the operator-selection LP with primal optimum $T = \sum_i x_i^* b_i$ and dual optimum $(y_0^*, y^*)$. Here, $\{b_1, \ldots, b_d\}$ is the normal form basis, $G_{ij} = \mathrm{tr}_M(b_i b_j)$ is the Frobenius Gram matrix, and the LP-active set is:*

$$
  A^*(T) \;=\; \{\, i \in \{1, \ldots, d\} \;:\; y_i^* > 0 \,\}.
$$

*For every observable $O \in H_n(q)$, the physical expectation value of $O$ in the bound state $T$ is identified with the Frobenius pairing of $O$ with the primal optimum, $\langle O \rangle_T = \sum_j x_j^* \langle O, b_j \rangle$. When the optimum is stationary, $x^*_j = \sum_{i \in A^*(T)} (G^{-1})_{ji} u^*_i$ on $A^*(T)$ and $x^*_j = 0$ off it, [the stationarity proposition](#meqou-geometry-and-mass:prop:gram-inverse-active-pairing-under-stationarity) turns this into the **Gram-inverse dual pairing weighted by LP-active shadow prices**:*

$$
  \boxed{\;
    \langle O \rangle_T
    \;\equiv\;
    O(T)
    \;=\;
    \sum_{i,\,j \,\in\, A^*(T)}
      u_i^*\,(G^{-1})_{ij}\,\langle O,\, b_j\rangle
  \;}
$$

*where $u_i^* = y_i^*$ are the LP shadow prices on the active channels and $(G^{-1})_{ij}$ is the Frobenius dual-basis matrix on the $|A^*(T)|$-dimensional active subspace. Equivalently:*

$$
  \langle O \rangle_T
  \;=\;
  \langle O,\, G^{-1}\,u^*\rangle_{A^*}
  \;=\;
  \langle O,\, T^\vee\rangle,
$$

*where $T^\vee = \sum_{i,j \in A^*} u_i^* (G^{-1})_{ij}\,b_j$ is the **:refterm[Frobenius dual]{#meqou-geometry-and-mass:frobenius-dual-h3}** of $T$ on the active subspace.*

The equalities after the first are proved, given stationarity. What is identified is the first one: that the physical expectation value is the Frobenius pairing with the primal optimum.

**Stationarity is open.** It does not follow from the linear program. The optimality conditions of a linear program are feasibility and complementary slackness, and $x^* = G^{-1} u^*$ is the stationarity condition of a quadratic program. Strong duality for the linear program itself is addressed separately in the LP-duality analysis.
