**:refterm[Exact pairing]{#meqou-foundations:exact-pairing}.** Given objects $X$ and $Y$ in a :refterm[monoidal category]{#monoidal-category}, an exact pairing consists of morphisms $\varepsilon \colon X \otimes Y \to \emptystrand$ (evaluation) and $\eta \colon \emptystrand \to Y \otimes X$ (coevaluation) satisfying the snake identities:

$(\varepsilon \otimes \mathrm{id}_X) \circ (\mathrm{id}_X \otimes \eta) = \mathrm{id}_X, \qquad (\mathrm{id}_Y \otimes \varepsilon) \circ (\eta \otimes \mathrm{id}_Y) = \mathrm{id}_Y.$

When an exact pairing exists, $Y$ is a :refterm[right dual]{#right-dual} of $X$, and $X$ a :refterm[left dual]{#left-dual} of $Y$.
