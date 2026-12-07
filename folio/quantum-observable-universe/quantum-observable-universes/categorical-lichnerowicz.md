Let $\nabla$ be a :refterm[categorical connection]{#categorical-connection} on an adjoint bundle over the :refterm[contact affine chart]{#contact-affine-chart} with Reeb derivation $\xi$ and $q$-Hodge star $\star_q$. Let $\mathfrak{D}_\nabla = q^{-1}\nabla + \hbar_q \, \iota_\xi \nabla$ be the :refterm[categorical Dirac operator]{#categorical-dirac-operator}, and $\Delta_\nabla^q$ the categorical $q$-Laplacian. Assume:

1. (*$q$-Weitzenböck identity*) $\Delta_\nabla^q = \mathfrak{D}_\nabla^2 + C_\nabla$ for a curvature term $C_\nabla$ of order zero;
2. (*cross-term identification*) on the categorical-instanton saddle $\star_q F_\nabla = F_\nabla$, the curvature term is $C_\nabla = \tfrac{1}{4}\,\mathrm{Sc}_q$, where $\mathrm{Sc}_q$ is the $q$-scalar curvature.

Then on that saddle

$$
  \Delta_\nabla^q  =  \mathfrak{D}_\nabla^2  +  \tfrac{1}{4}\,\mathrm{Sc}_q,
$$

and on any background where in addition $\mathrm{Sc}_q = 0$, the identity simplifies to $\Delta_\nabla^q = \mathfrak{D}_\nabla^2$.

That the two assumptions hold for every categorical connection, with $\mathrm{Sc}_q$ defined independently of them, and that $\mathrm{Sc}_q = 0$ on the Bring background, is the [categorical Lichnerowicz conjecture](#conj:categorical-lichnerowicz).

The clause $\mathrm{Sc}_q = 0$ does not hold near $q = 1$ on the hyperbolic metric of :refterm[Bring's surface]{#brings-surface}: there the Gaussian curvature is $-1$, so $R = -2$, and $\mathrm{Sc}_q = R + O(\hbar_q)$. On that metric the scalar Laplacian is recovered through the Dolbeault reading of $\mathfrak{D}_\nabla$ instead. At $q \to 1$, with the canonical spin$^c$ Clifford action $c(v) = \sqrt2\,(v^{0,1}\wedge{} - \iota_{v^{1,0}})$ on $\Lambda^{0,0} \oplus \Lambda^{0,1}$, which the metric and the complex structure determine, $c \circ \nabla$ is $\sqrt2\,(\bar\partial + \bar\partial^*)$. Its square is block-diagonal, and its degree-$0$ block is $2\,\bar\partial^*\bar\partial = \Delta_d$, the Laplace–Beltrami operator, by the Kähler identity in complex dimension one \cite{huybrechts2005-complex-geometry}. Two inputs are hypotheses here: that $\nabla$ at $q \to 1$ is the Chern connection of the hyperbolic metric, and that $\bar\partial^*$ is the adjoint for integration over the surface. Integration is a trace on the algebra of functions; whether a QOU trace extends it at $q \to 1$, and is killed by the coordinate derivations, is not established, so the adjoint is taken from classical integration by parts.
