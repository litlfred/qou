The categorical Lichnerowicz identity reduces to two identities, as follows.

Let $\nabla$ be a :refterm[categorical connection]{#meqou-foundations:categorical-connection} on an adjoint bundle over the :refterm[contact affine chart]{#meqou-foundations:contact-affine-chart} with Reeb derivation $\xi$ and $q$-Hodge star $\star_q$. Let $\mathfrak{D}_\nabla = q^{-1}\nabla + \hbar_q \, \iota_\xi \nabla$ be the :refterm[categorical Dirac operator]{#meqou-foundations:categorical-dirac-operator}, and $\Delta_\nabla^q$ the categorical $q$-Laplacian. Assume:

1. (*$q$-Weitzenböck identity*) $\Delta_\nabla^q = \mathfrak{D}_\nabla^2 + C_\nabla$ for a curvature term $C_\nabla$ of order zero;
2. (*curvature identification*) on the categorical-instanton saddle $\star_q F_\nabla = F_\nabla$, the curvature term is $C_\nabla = -c(R^q_\nabla)$, where $c(R^q_\nabla)$ is the Clifford image of the spinor curvature, an endomorphism of the spinor module.

Then on that saddle

$$
  \Delta_\nabla^q  =  \mathfrak{D}_\nabla^2  -  c\bigl(R^q_\nabla\bigr),
$$

and on any background where in addition $c(R^q_\nabla) = 0$, the identity simplifies to $\Delta_\nabla^q = \mathfrak{D}_\nabla^2$.

For the operator $\mathfrak{D}_\nabla$ as written, with the Reeb term $\iota_\xi\nabla$, the first assumption fails for $q \neq 1$ already on flat spinors ([item 3](#prop:reeb-clifford-weitzenbock)). When the Reeb term carries the Clifford factor of the contact form, both assumptions are proved for connections whose coefficients in a frame commute with the Clifford elements, with $c(R^q_\nabla)$ defined from the connection alone ([proposition](#prop:reeb-clifford-weitzenbock)). There the condition $\star_q F_\nabla = F_\nabla$ is not needed. The general case is the [categorical Lichnerowicz conjecture](#conj:categorical-lichnerowicz).

The Dolbeault reading of $\mathfrak{D}_\nabla$ on the hyperbolic metric of :refterm[Bring's surface]{#meqou-foundations:brings-surface} is described in [a remark](#rem:categorical-lichnerowicz-dolbeault).
