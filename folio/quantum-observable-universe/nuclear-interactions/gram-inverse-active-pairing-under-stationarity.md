*Let $d \ge 1$, let $x, u \in \mathbb{R}^d$, and let $A = \{\, i : u_i > 0 \,\}$. Let $M = (M_{ij})$ be a symmetric real $d \times d$ matrix, and for each observable $O$ let $p(O, j) \in \mathbb{R}$, $j = 1, \ldots, d$. Assume stationarity on $A$ and support in $A$:*

$$
  x_j = \sum_{i \in A} M_{ji}\, u_i \quad (j \in A),
  \qquad
  x_j = 0 \quad (j \notin A).
$$

*Then:*

1. *For every observable $O$,*
$$
  \sum_{j=1}^{d} x_j\, p(O, j)
  \;=\;
  \sum_{i,\,j \,\in\, A} u_i\, M_{ij}\, p(O, j).
$$
2. *$i \in A$ if and only if $u_i > 0$.*
3. *If $x \ne 0$, then $A$ is nonempty.*

*In the confinement setting, $x = x^*$ is the primal optimum of the [operator-selection linear program](#prop:confinement-operator-selection) on the normal-form basis $b_1, \ldots, b_d$, $u = y^*$ are its shadow prices, $M = G^{-1}$ is the Frobenius dual-basis matrix on the active subspace, and $p(O, j) = \langle O, b_j \rangle$.*
