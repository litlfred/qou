Let $\mathbf{C}$ be a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} with a [universal frame](#def:universal-frame) $\delta_X \colon X \to A \otimes X$. Then the category leaves no choice in $A$, in its operations, or in how it keeps time.

1. **The aether.** If $\delta'_X \colon X \to A' \otimes X$ is another universal frame, there is exactly one isomorphism $i \colon A \to A'$ with $\delta'_X = (i \otimes \mathrm{id}_X) \circ \delta_X$ for all $X$.
2. **Looking twice, and not looking.** There are exactly one $\Delta \colon A \to A \otimes A$ and one $\varepsilon \colon A \to \emptystrand$ with
$$
  (\mathrm{id}_A \otimes \delta_X) \circ \delta_X = (\Delta \otimes \mathrm{id}_X) \circ \delta_X, \qquad (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X \qquad \text{for all } X,
$$
   and they are coassociative and counital.
3. **Looking at a pair, and at nothing.** There are exactly one $\mu \colon A \otimes A \to A$ and one $\eta \colon \emptystrand \to A$ with
$$
  \delta_{X \otimes Y} = (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y) \quad \text{for all } X, Y, \qquad \delta_{\emptystrand} = \eta .
$$
4. **Time.** Any two :refterm[time operators]{#time-operator} of $\mathbf{C}$ take the same value on $A$.
5. **The integral.** For $f \colon A \to \emptystrand$ let $c^f_X = (f \otimes \mathrm{id}_X) \circ \delta_X \colon X \to X$. With $\Delta$ as in item 2 and any $\eta \colon \emptystrand \to A$,
$$
  (\mathrm{id}_A \otimes f) \circ \Delta = \eta \circ f \quad \Longleftrightarrow \quad \delta_X \circ c^f_X = \eta \otimes c^f_X \ \text{ for all } X .
$$
   So, for the unit $\eta$ of item 3, $f$ is left invariant exactly when every $c^f_X$ lands in the vacuum channels of $X$, the part on which the frame does nothing.
6. **Exchange.** Suppose that $\mathbf{C}$ has a time operator $T$, and that the product of a monoid structure on $A$ is the $\mu$ of item 3. Then for **every** $f \colon A \to \emptystrand$, exchanging the two factors of $f(ab)$ costs one turn of time:
$$
  f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A) \;=\; f \circ \mu .
$$

All six items apply to a [quantum universe](#def:quantum-universe). If a turn can also be moved from one factor of $f(ab)$ to the other, it does not matter which factor pays for the exchange. In the definition it is assumed that $A$ is a :refterm[Hopf object]{#meqou-annexes:hopf-algebra}. That the operations of items 2 and 3 satisfy the remaining laws of a Hopf object is part of the reconstruction theorem of Majid \cite{majid1995}, where the antipode arises from the duals of $\mathbf{C}$.
