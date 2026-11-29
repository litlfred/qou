**Proof sketch.** By the Bogomolny decomposition in the dagger category,

$$
  \int_A(F_\nabla^* \cdot F_\nabla)
  =  2\int_A({F_\nabla^-}^* \cdot F_\nabla^-)
        + \int_A(F_\nabla \wedge_q F_\nabla),
$$

where the second term is topological (determined by the class
$[F_\nabla] \in \Omega^2(A)/\mathrm{exact}$).  Within a fixed topological class the second term is constant and the first is non-negative, so $S[\nabla]$ is bounded below by the topological term, with equality exactly when $F_\nabla^- = 0$. Hence a connection that attains this bound is self-dual.

This covers minimisers that attain the topological bound, not arbitrary critical points: a critical point of $S$ need only satisfy the Yang--Mills equation $d_\nabla \star_q F_\nabla = 0$, and the argument above gives no reason for such a connection to have $F_\nabla^- = 0$.
