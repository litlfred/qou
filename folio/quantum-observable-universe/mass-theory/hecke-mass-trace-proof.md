Because $\Delta$ is a map of right $A$-modules, the mass integrand only multiplies by one fixed element. So the mass is the trace form of a product in $A$, and a product in $A$ lifts to the Hecke algebra.

**The integrand is a left multiplication.** For $x, y \in A$ the module property says $\Delta(xy) = \Delta(x)(1 \otimes y)$. Applying $\int_A \otimes \mathrm{id}$ leaves the factor $y$ alone, so $\Psi(xy) = \Psi(x)\,y$. With $x = 1$ this is $\Psi(y) = \Psi(1)\,y$.

**Item 1.** The map $\pi$ is onto, so $\Psi(1)$ has a preimage $u$. Then $\pi(u\beta) = \Psi(1)\,\varrho_\beta = \Psi(\varrho_\beta)$, and since $\mathrm{tr}_M = \int_A \circ\, \pi$,
$$
  \mathrm{tr}_M(u\beta) = \textstyle\int_A \Psi(\varrho_\beta) = \mathfrak{m}(\varrho_\beta) .
$$
Two choices of $u$ differ by an element of $\ker \pi$, which is an ideal on which the trace vanishes. So the value does not depend on the choice.

**Item 2.** This is item 1 and the linearity of $\mathrm{tr}_M$.

**Item 3.** The counit law $(\int_A \otimes \mathrm{id}) \circ \Delta = \mathrm{id}$ says $\Psi = \mathrm{id}$, so $\mathfrak{m}(\varrho_\beta) = \int_A \varrho_\beta = \mathrm{tr}_M(\beta)$. For the existence put $\Delta(x) = \sum_i b_i \otimes b_i' x$. This is a map of right modules, and $\Psi(x) = \sum_i \int_A(b_i)\, b_i' x = x$. If $(b_i)$ and $(b_i')$ are dual bases, that is $\int_A b_i b_j' = \delta_{ij}$, write $1 = \sum_j c_j b_j'$. Multiplying by $b_i$ from the left and applying $\int_A$ gives $\int_A b_i = c_i$, which is the condition. $\square$
