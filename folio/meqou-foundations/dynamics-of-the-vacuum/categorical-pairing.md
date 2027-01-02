Let $\mathbf{C}$ be an additive ribbon category with biadditive tensor product. Let $P \colon X \to X$ and $Q \colon Y \to Y$ be processes on two objects, and let $D_\beta$ be the [braiding Dirac operator](#prop:braiding-dirac-twist-defect) of the pair, the [odd Dirac operator](#def:odd-dirac-operator) on $(X \otimes Y) \oplus (Y \otimes X)$ with the two braidings as its blocks,

$$
  D_\beta \;=\; \begin{pmatrix} 0 & \beta_{Y,X} \\ \beta_{X,Y} & 0 \end{pmatrix} .
$$

The :defterm[particle pairing]{#categorical-pairing} of $P$ with $Q$ is the morphism

$$
  \langle P \mid Q \rangle \;=\; \mathrm{cap}_Y \circ (P \otimes Q) \circ D_\beta^2 \circ \mathrm{cup}_Y \;\colon\; X \longrightarrow X ,
$$

where $\mathrm{cup}_Y = \mathrm{coev}_Y \colon \mathbf{1} \to Y \otimes Y^{*}$, where $D_\beta^2$ stands for its block on $X \otimes Y$, and where identities on the strands that a factor does not touch are left out. Written in full,

$$
  \langle P \mid Q \rangle \;=\; (\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ \bigl( (P \otimes Q) \circ p_0 \circ D_\beta^2 \circ i_0 \otimes \mathrm{id}_{Y^{*}} \bigr) \circ (\mathrm{id}_X \otimes \mathrm{cup}_Y) ,
$$

with $i_0$ and $p_0$ the inclusion and the projection of the summand $X \otimes Y$. The *reading* of the pairing is $\operatorname{tr} \langle P \mid Q \rangle \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, with $\operatorname{tr}$ the [categorical trace](#def:categorical-trace).
