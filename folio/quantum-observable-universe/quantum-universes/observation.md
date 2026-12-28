Let $\mathbf{C}$ be a ribbon category, with cup $\mathrm{coev}_Y$ and cap $\mathrm{cap}_Y$ as in the definition of [interaction](#def:categorical-interaction), and let $T_{X,Y}$ be the [meeting](#def:categorical-time) of two objects.

An **:defterm[intention]{#intention}** is a triple $I = (Y, \varphi, n)$: an object $Y$, the *probe*; a process $\varphi \colon Y \to Y$; and an integer $n$, the number of meetings. For a particle $X$ it gives three morphisms, one after the other:

1. the *intention* opens the probe, $\mathrm{id}_X \otimes \mathrm{coev}_Y \colon X \to X \otimes Y \otimes Y^{*}$;
2. the *wrapping* takes it round the particle, $\Phi_I = (\mathrm{id}_X \otimes \varphi) \circ T_{X,Y}^{n} \colon X \otimes Y \to X \otimes Y$;
3. the *observation* closes it, $\mathrm{id}_X \otimes \mathrm{cap}_Y \colon X \otimes Y \otimes Y^{*} \to X$.

The $n$ meetings are the *flow of the pair* $X \otimes Y$, run for $n$ steps. The twist $\theta_X$ is the flow in the sector of $X$, and $T_{X,Y} = \theta_{X \otimes Y} \circ (\theta_X \otimes \theta_Y)^{-1}$ is what the flow of the pair adds to the two separate flows.

The **:defterm[observation]{#observation}** of a process $P \colon X \to X$ with the intention $I$ is

$$
  \mathcal{O}_I(P) \;=\; (\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ (\Phi_I \otimes \mathrm{id}_{Y^{*}}) \circ (\mathrm{id}_X \otimes \mathrm{coev}_Y) \circ P \colon X \longrightarrow X .
$$

Its *reading* is $\operatorname{tr} \mathcal{O}_I(P) \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, where $\operatorname{tr}$ is the [categorical trace](#def:categorical-trace). The intention is everything that is chosen before the closing. The cap adds no further choice.

An observation can also be made *at a part*. If $X = A \otimes X' \otimes B$, the intention acts on $X$ at $X'$ by $\mathrm{id}_A \otimes \varphi^{(n)}_{X'} \otimes \mathrm{id}_B$, where $\varphi^{(n)}_{X'} = \mathcal{O}_I(\mathrm{id}_{X'})$.
