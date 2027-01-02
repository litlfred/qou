Let $\mathcal{A}$ be an :refterm[aeon]{#aeon} —a connected component of $\mathrm{Bun}^{\circ}(\mathbb{P}(V))$.

The **:defterm[boundary]{#aeon-boundary}** $\partial\mathcal{A}$ of an aeon is the set of objects $\mathcal{Y} \in \mathrm{Bun}(\mathbb{P}(V))$ that are limits of cofiltered diagrams in $\mathcal{A}$ but do not themselves lie in $\mathrm{Bun}^{\circ}$:
$$
  \partial\mathcal{A}
  = 
  \overline{\mathcal{A}} \setminus \mathcal{A}^{\circ}
  \subset
  \bigl\{
    \mathcal{Y} : \Gamma(\mathcal{Y}, A_0) = 0
  \bigr\}.
$$

Each boundary object represents a :refterm[jet horizon]{#meqou-geometry-and-mass:jet-horizon} or a :refterm[big bang state]{#meqou-geometry-and-mass:big-bang-state}.

An **:defterm[approach]{#horizon-approach}** of $\mathcal{A}$ to $\mathcal{Y} \in \partial\mathcal{A}$ is a cofiltered diagram $(\mathcal{X}_j)$ of objects of $\mathcal{A}$ with limit $\mathcal{Y}$. The boundary datum of $\mathcal{A}$ at $\mathcal{Y}$ along the approach is computed inside $\mathcal{A}$ alone, as the colimit of the degree $\geq 1$ data:
$$
  \partial\mathcal{A}\big|_{\mathcal{Y}}
  =
  \bigl(
    \operatorname{colim}_j \Gamma(\mathcal{X}_j, A_1/A_0),\;
    \operatorname{colim}_j \Gamma(\mathcal{X}_j, A_2/A_0)
  \bigr).
$$
When $A_1$ and $A_2$ are continuous along the approach, it does not depend on the approach and equals the value of $(A_1/A_0, A_2/A_0)$ at $\mathcal{Y}$. This value is the :refterm[CMB boundary datum]{#cmb-boundary-datum} $\mathrm{CMB}_{\mathcal{A}}(\mathcal{Y})$.
