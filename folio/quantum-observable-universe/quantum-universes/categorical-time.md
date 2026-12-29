Let $(\mathbf{C}, \otimes, \mathbf{1}, \beta, T)$ be a balanced braided monoidal category, for instance the category of a [quantum universe](#def:quantum-universe).

1. One **turn** of an object $X$ is its time operator $T_X \colon X \to X$, called the *twist* in the literature. The **:defterm[clock]{#categorical-clock}** of $\mathbf{C}$ is the group homomorphism

$$
  \mathbb{Z} \longrightarrow \mathrm{Aut}(\mathrm{id}_{\mathbf{C}}), \qquad n \longmapsto T^{n},
$$

  and $T_X^{n} \colon X \to X$ is $n$ turns of $X$ \cite{joyal1993}. When $T_X = \theta_X \cdot \mathrm{id}_X$ for a scalar $\theta_X$, that scalar is the *twist of $X$*.

2. The **:defterm[meeting time]{#meeting-time}** of two objects $X$ and $Y$ is the double braiding

$$
  M_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} \colon X \otimes Y \longrightarrow X \otimes Y,
$$

  in which $X$ and $Y$ go once around each other. For an integer $n$, $M_{X,Y}^{n}$ is the time of $n$ meetings.

The circle is the classifying space of $\mathbb{Z}$, so a homomorphism from $\mathbb{Z}$ to the automorphisms of the identity functor is the same data as an action of the circle on the category $\mathbf{C}$. Neither part uses duals, a ring or an order. The direction in which time runs is separate data: in a quantum universe it is the well-founded order of the temporal-braiding axiom.
