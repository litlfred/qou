Let $Y$ be a strand with a [dual](#def:rigid-monoidal-category) whose [exterior powers](#def:strand-degree) $\Lambda^i Y$ exist for a scalar $c \in R$. Its :defterm[exterior states]{#exterior-states} are the objects $\Lambda^0 Y = \emptystrand$, $\Lambda^1 Y = Y$, $\Lambda^2 Y, \dots$, and $i$ is the *level* of $\Lambda^i Y$. The :defterm[raising map]{#raising-map} at level $i$ is the morphism
$$
  m_i \colon Y \otimes \Lambda^i Y \to \Lambda^{i+1} Y, \qquad m_i \circ (\mathrm{id}_Y \otimes \pi_i) = \pi_{i+1} ,
$$
that adjoins one strand. Existence and uniqueness of $m_i$ are established in the proposition immediately following.

For a strand of :refterm[degree]{#strand-degree} $k$, the exterior states terminate at level $k$ with the :refterm[determinant]{#strand-determinant} $\det Y = \Lambda^k Y$. When $Y$ is a free $R$-module of rank three over a commutative ring $R$ in which $2$ is invertible, with the symmetric swap as crossing and $c = -1$, the exterior powers $\Lambda^0 Y, \Lambda^1 Y, \Lambda^2 Y, \Lambda^3 Y$ are free of ranks $1, 3, 3, 1$, and the raising maps recover the anticommuting creation operators of Furey's ladder \cite{furey2016}. The categorical definition requires neither octonions nor division. Braided exterior algebras of this form were introduced by Woronowicz for the differential calculus on quantum groups \cite{woronowicz1989}.
