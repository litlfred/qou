The left-hand side of item 1 pairs $O$ with the primal vector $x$. Stationarity rewrites $x$ through the shadow prices, so the identity only has to move the sum from $x$ onto $u$.

**Item 1.** Every $x_j$ with $j \notin A$ is zero, so the sum over all $j$ equals the sum over $j \in A$. For $j \in A$ substitute stationarity, $x_j = \sum_{i \in A} M_{ji} u_i$:

$$
  \sum_{j \in A} x_j\, p(O, j)
  = \sum_{j \in A} \sum_{i \in A} M_{ji}\, u_i\, p(O, j)
  = \sum_{i \in A} \sum_{j \in A} u_i\, M_{ij}\, p(O, j).
$$

The second step exchanges the two finite sums and uses the symmetry $M_{ji} = M_{ij}$. Symmetry is what lets the shadow price $u_i$ stand on the left of the matrix, as the stated form has it.

**Item 2.** This is the definition of $A$.

**Item 3.** Suppose $A$ were empty. Then every index lies outside $A$, so the support condition makes every $x_j$ zero, contradicting $x \ne 0$.

Nothing in the argument uses linear programming. Stationarity is an assumption of the proposition. It is the first-order condition of a quadratic objective $\tfrac12 x^{\mathsf T} G x$, while an optimum of a linear program is characterised by feasibility and complementary slackness, which do not imply it.
