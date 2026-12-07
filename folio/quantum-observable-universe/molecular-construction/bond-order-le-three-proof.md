Mutually perpendicular directions can never conspire to cancel: a vector perpendicular to all the others cannot be built from them. So perpendicular nonzero vectors are linearly independent, and space has room for at most as many independent directions as its dimension.

**Orthogonal implies independent.** Let $v_1, \ldots, v_k \in \mathbb{R}^3$ be nonzero with $v_i \cdot v_j = 0$ for $i \neq j$, and suppose $\sum_i a_i v_i = 0$. Taking the dot product with $v_j$ kills every term except one and leaves $a_j\,(v_j \cdot v_j) = 0$. The squared length $v_j\cdot v_j$ is positive because $v_j \neq 0$, so $a_j = 0$. This holds for every $j$, so the family is linearly independent.

**Independent families are bounded by the dimension.** A linearly independent family in $\mathbb{R}^3$ extends to a basis, and every basis of $\mathbb{R}^3$ has three elements. Hence $k \le 3$.

**Application to bonds.** By the [embeddable knot operator](#def:embeddable-knot-operator) model, each bond channel is embedded with a direction in ambient space, and distinct channels of one bond occupy mutually orthogonal directions. Taking one nonzero vector along each channel, the previous steps give at most three channels. The bound is attained: one axial direction for $\sigma$ and the two transverse directions perpendicular to it and to each other for $\pi_x$ and $\pi_y$. The bond order is the number of occupied channels, so it is at most $3$.

The positivity of $v_j \cdot v_j$ is the step that uses the geometry of real space. The physical input is the modelling hypothesis that distinct channels are mutually orthogonal directions; given it, the bound on the bond order is the dimension count above. $\qquad\blacksquare$
