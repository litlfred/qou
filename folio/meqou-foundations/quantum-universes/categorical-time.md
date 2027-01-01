Let $(\mathbf{C}, \otimes, \emptystrand, \beta, T)$ be a balanced :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category}, for instance the category of a [quantum universe](#def:quantum-universe).

1. One **turn** of an object $X$ is its :refterm[time operator]{#time-operator} $T_X \colon X \to X$, called the *twist* in the literature. The **:defterm[clock]{#categorical-clock}** of $\mathbf{C}$ is the group homomorphism

$$
  \mathbb{Z} \longrightarrow \mathrm{Aut}(\mathrm{id}_{\mathbf{C}}), \qquad n \longmapsto T^{n},
$$

  so that $T_X^{n} \colon X \to X$ is $n$ turns of $X$ \cite{joyal1993}. When $T_X = \theta_X \cdot \mathrm{id}_X$ for a scalar $\theta_X$, that scalar is the *twist of $X$*.

2. The **:defterm[meeting time]{#meeting-time}** of two objects $X$ and $Y$ is the double braiding

$$
  M_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} \colon X \otimes Y \longrightarrow X \otimes Y,
$$

  in which $X$ and $Y$ pass once around one another. For any integer $n$, $M_{X,Y}^{n}$ is the time of $n$ meetings.

The circle is the classifying space of $\mathbb{Z}$, so a homomorphism from $\mathbb{Z}$ to the automorphisms of the identity functor is equivalent to an action of the circle on $\mathbf{C}$. Neither part requires duals, a scalar ring, or an order. The direction in which time runs is separate data, supplied by the well-founded braiding order on braid words.
