Let $\mathbf{C}$ be a preadditive :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} with biadditive tensor product and braiding $\beta$, and let $Y$ be an object with a [dual](#def:rigid-monoidal-category) $Y^*$, evaluation $\mathrm{ev}_Y \colon Y^* \otimes Y \to \emptystrand$ and coevaluation $\emptystrand \to Y \otimes Y^*$ satisfying the [snake identities](#def:snake-identity). For any object $X$, write
$$
  M_{Y,X} \;=\; \beta_{X,Y} \circ \beta_{Y,X} \colon Y \otimes X \to Y \otimes X
$$
for the [*double braiding*](#def:categorical-time), in which $Y$ passes once around $X$; the objects $Y$ and $X$ are *transparent* to each other when $M_{Y,X} = \mathrm{id}_{Y \otimes X}$ \cite{mueger2012-modular-categories}. Closing $Y$ against its dual defines the *action* of the pair $Y^* \otimes Y$ on $X$:
$$
  a_X \;=\; (\mathrm{ev}_Y \otimes \mathrm{id}_X) \circ (\mathrm{id}_{Y^*} \otimes M_{Y,X}) \colon Y^* \otimes Y \otimes X \to X .
$$

Suppose the vacuum splits off $Y^* \otimes Y$: there exist an object $G_Y$ and morphisms
$$
  v \colon \emptystrand \to Y^* \otimes Y, \qquad \iota \colon G_Y \to Y^* \otimes Y, \qquad \pi \colon Y^* \otimes Y \to G_Y
$$
such that $\mathrm{ev}_Y \circ v = \mathrm{id}_{\emptystrand}$, $\mathrm{ev}_Y \circ \iota = 0$, $\pi \circ \iota = \mathrm{id}_{G_Y}$, and $\iota \circ \pi + v \circ \mathrm{ev}_Y = \mathrm{id}_{Y^* \otimes Y}$. Such a splitting exists, for example, whenever idempotents split and the [closed-loop value](#def:categorical-trace) of $Y$ is a unit.

1. The object $G_Y$ is the :defterm[carrier]{#force-carrier} of $Y$.
2. The :defterm[phase operator]{#phase-operator} of $Y$ on $X$ is $\varphi^Y_X = a_X \circ (v \otimes \mathrm{id}_X) \colon X \to X$.
3. The :defterm[force]{#strand-force} of $Y$ on $X$ is $F^Y_X = a_X \circ (\iota \otimes \mathrm{id}_X) \colon G_Y \otimes X \to X$.

One says that $Y$ meets $X$ *by a phase* when $M_{Y,X} = \mathrm{id}_Y \otimes \chi$ for some endomorphism $\chi \colon X \to X$.
