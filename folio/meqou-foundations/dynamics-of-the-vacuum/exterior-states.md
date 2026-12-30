Let $Y$ be a strand with a dual whose exterior powers $\Lambda^i Y$ exist for a scalar $c$. Its :defterm[exterior states]{#exterior-states} are the objects $\Lambda^0 Y = \emptystrand$, $\Lambda^1 Y = Y$, $\Lambda^2 Y, \dots$, and $i$ is the *level* of $\Lambda^i Y$. The :defterm[raising map]{#raising-map} at level $i$ is the morphism
$$
  m_i \colon Y \otimes \Lambda^i Y \to \Lambda^{i+1} Y, \qquad m_i \circ (\mathrm{id}_Y \otimes \pi_i) = \pi_{i+1} ,
$$
that adds one strand. [It exists and is unique](#prop:raising-maps).

For a strand of degree $k$ the exterior states stop at level $k$ with the determinant. When $Y$ is the three-dimensional vector space over a field of characteristic not $2$, with the ordinary exchange as crossing and $c = -1$, there are $1, 3, 3, 1$ independent states at the levels $0, 1, 2, 3$, and the raising maps are the anticommuting raising operators of Furey's ladder \cite{furey2016}. The definition uses neither octonions nor vectors. Exterior algebras of a braiding were introduced by Woronowicz for the calculus on quantum groups \cite{woronowicz1989}.
