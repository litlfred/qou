Let $\mathbf{C}$ be a balanced braided monoidal category in which every object $Y$ has a dual $Y^{*}$, with cup $\mathrm{coev}_Y \colon \emptystrand \to Y \otimes Y^{*}$ and evaluation $\mathrm{ev}_Y \colon Y^{*} \otimes Y \to \emptystrand$, and in which the time operator is compatible with duals, $T_{Y^{*}} = (T_Y)^{*}$; that is, let $\mathbf{C}$ be a ribbon category \cite{turaev1994}. The cap that closes a strand $Y$ on its right is

$$
  \mathrm{cap}_Y \;=\; \mathrm{ev}_Y \circ \beta_{Y, Y^{*}} \circ (T_Y \otimes \mathrm{id}_{Y^{*}}) \colon Y \otimes Y^{*} \longrightarrow \emptystrand.
$$

Let $P \colon X \to X$ be a process on an object $X$, the *particle*, and let $\varphi \colon Y \to Y$ be a process on an object $Y$, the *probe*. For an integer $n$, the **:defterm[interaction]{#categorical-interaction}** of $P$ with $\varphi$ over $n$ [meetings](#def:categorical-time) is the morphism

$$
  \langle P \mid \varphi \rangle_n \;=\; (\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ \bigl( (P \otimes \varphi) \circ M_{X,Y}^{n} \otimes \mathrm{id}_{Y^{*}} \bigr) \circ (\mathrm{id}_X \otimes \mathrm{coev}_Y) \colon X \longrightarrow X .
$$

A cup opens the probe strand from the vacuum, the probe and the particle go $n$ times around each other, and a cap closes the probe strand. The *reading* of the interaction is the closed diagram $\operatorname{tr} \langle P \mid \varphi \rangle_n \in \mathrm{End}_{\mathbf{C}}(\emptystrand)$, where $\operatorname{tr}$ is the [categorical trace](#def:categorical-trace) that closes a strand with the cap above. The action of the probe alone on $X$ is $\varphi_X^{(n)} = \langle \mathrm{id}_X \mid \varphi \rangle_n$.

A quantum universe does not assume duals. There the definition applies to a full monoidal subcategory of objects that have duals in it and on which the time operator is compatible with them.
