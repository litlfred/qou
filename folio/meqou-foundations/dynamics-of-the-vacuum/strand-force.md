Let $\mathbf{C}$ be a preadditive braided monoidal category with biadditive tensor product and braiding $\beta$, and let $Y$ be an object with a dual $Y^*$, evaluation $\mathrm{ev}_Y \colon Y^* \otimes Y \to \emptystrand$ and coevaluation $\emptystrand \to Y \otimes Y^*$. For an object $X$ write
$$
  T_{Y,X} \;=\; \beta_{X,Y} \circ \beta_{Y,X} \colon Y \otimes X \to Y \otimes X
$$
for the double braiding, in which $Y$ goes once around $X$; the two are *transparent* to each other when it is the identity \cite{mueger2012-modular-categories}. Closing $Y$ with its dual gives the *action* of the pair $Y^* \otimes Y$ on $X$,
$$
  a_X \;=\; (\mathrm{ev}_Y \otimes \mathrm{id}_X) \circ (\mathrm{id}_{Y^*} \otimes T_{Y,X}) \colon Y^* \otimes Y \otimes X \to X .
$$

Suppose the vacuum splits off the pair: there are an object $G_Y$ and morphisms
$$
  v \colon \emptystrand \to Y^* \otimes Y, \qquad \iota \colon G_Y \to Y^* \otimes Y, \qquad \pi \colon Y^* \otimes Y \to G_Y
$$
with $\mathrm{ev}_Y \circ v = \mathrm{id}_{\emptystrand}$, $\mathrm{ev}_Y \circ \iota = 0$, $\pi \circ \iota = \mathrm{id}$ and $\iota \circ \pi + v \circ \mathrm{ev}_Y = \mathrm{id}$. This holds, for example, when idempotents split and the loop value of $Y$ is a unit.

1. The object $G_Y$ is the :defterm[carrier]{#force-carrier} of $Y$.
2. The :defterm[phase operator]{#phase-operator} of $Y$ on $X$ is $\varphi^Y_X = a_X \circ (v \otimes \mathrm{id}_X) \colon X \to X$.
3. The :defterm[force]{#strand-force} of $Y$ on $X$ is $F^Y_X = a_X \circ (\iota \otimes \mathrm{id}_X) \colon G_Y \otimes X \to X$.

One says that $Y$ meets $X$ *by a phase* when $T_{Y,X} = \mathrm{id}_Y \otimes \chi$ for some $\chi \colon X \to X$.
