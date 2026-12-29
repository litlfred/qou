Let $\mathbf{C}$ be a :refterm[braided monoidal category]{#braided-monoidal-category} with a [universal frame](#def:universal-frame) $\delta_X \colon X \to A \otimes X$. Then the category leaves no choice in $A$, in its operations, or in how it keeps time.

1. **The aether.** If $\delta'_X \colon X \to A' \otimes X$ is another universal frame, there is exactly one isomorphism $i \colon A \to A'$ with $\delta'_X = (i \otimes \mathrm{id}_X) \circ \delta_X$ for all $X$.
2. **Looking twice, and not looking.** There are exactly one $\Delta \colon A \to A \otimes A$ and one $\varepsilon \colon A \to \mathbf{1}$ with
$$
  (\mathrm{id}_A \otimes \delta_X) \circ \delta_X = (\Delta \otimes \mathrm{id}_X) \circ \delta_X, \qquad (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X \qquad \text{for all } X,
$$
   and they are coassociative and counital.
3. **Looking at a pair, and at nothing.** There are exactly one $\mu \colon A \otimes A \to A$ and one $\eta \colon \mathbf{1} \to A$ with
$$
  \delta_{X \otimes Y} = (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y) \quad \text{for all } X, Y, \qquad \delta_{\mathbf{1}} = \eta .
$$
4. **Time.** Any two time operators of $\mathbf{C}$ take the same value on $A$.
5. **The integral.** For $f \colon A \to \mathbf{1}$ let $c^f_X = (f \otimes \mathrm{id}_X) \circ \delta_X \colon X \to X$. With $\Delta$ as in item 2 and any $\eta \colon \mathbf{1} \to A$,
$$
  (\mathrm{id}_A \otimes f) \circ \Delta = \eta \circ f \quad \Longleftrightarrow \quad \delta_X \circ c^f_X = \eta \otimes c^f_X \ \text{ for all } X .
$$
   So, for the unit $\eta$ of item 3, $f$ is left invariant exactly when every $c^f_X$ lands in the vacuum channels of $X$, the part on which the frame does nothing.
6. **Exchange.** Suppose that $\mathbf{C}$ has a time operator $T$ that can be moved across every pairing, $e \circ (T_X \otimes \mathrm{id}_Y) = e \circ (\mathrm{id}_X \otimes T_Y)$ for all $e \colon X \otimes Y \to \mathbf{1}$, and that the product of a monoid structure on $A$ is the $\mu$ of item 3. Then for **every** $f \colon A \to \mathbf{1}$, exchanging the two factors of $f(ab)$ costs one turn of time:
$$
  f \circ \mu \circ \beta_{A,A} \circ (T_A \otimes \mathrm{id}_A) \;=\; f \circ \mu .
$$

Consequently, if time can be moved across every pairing, if $A$ is a Hopf object with the operations of items 2 and 3, and if $\int \colon A \to \mathbf{1}$ is an invariant integral with $\int \circ\, \eta$ invertible, then $(\mathbf{C}, A)$ is a [quantum universe](#def:quantum-universe). The first time condition of axiom Haar is then a theorem, and the second, $\int (Ta)\, b = \int a\, (Tb)$, is a case of the assumption on time. That the operations of items 2 and 3 satisfy the remaining laws of a Hopf object is part of the reconstruction theorem of Majid \cite{majid1995}, where the antipode comes from the duals of $\mathbf{C}$.
