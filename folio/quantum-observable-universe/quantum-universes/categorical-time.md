Let $(\mathbf{C}, \otimes, \mathbf{1}, \beta, \theta)$ be a balanced braided monoidal category, for instance the category of a [quantum universe](#def:quantum-universe).

1. One **turn** of an object $X$ is its twist $\theta_X \colon X \to X$. The **:defterm[clock]{#categorical-clock}** of $\mathbf{C}$ is the group homomorphism

$$
  \mathbb{Z} \longrightarrow \mathrm{Aut}(\mathrm{id}_{\mathbf{C}}), \qquad n \longmapsto \theta^{n},
$$

  and $\theta_X^{n} \colon X \to X$ is $n$ turns of $X$ \cite{joyal1993}.

2. The **:defterm[meeting time]{#meeting-time}** of two objects $X$ and $Y$ is the double braiding

$$
  T_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} \colon X \otimes Y \longrightarrow X \otimes Y,
$$

  in which $X$ and $Y$ go once around each other. For an integer $n$, $T_{X,Y}^{n}$ is the time of $n$ meetings.

The circle is the classifying space of $\mathbb{Z}$, so a homomorphism from $\mathbb{Z}$ to the automorphisms of the identity functor is the same data as an action of the circle on the category $\mathbf{C}$. Neither part uses duals, a ring or an order. The direction in which time runs is separate data: in a quantum universe it is the well-founded order of the temporal-braiding axiom.
