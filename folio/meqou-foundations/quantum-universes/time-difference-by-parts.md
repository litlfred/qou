Let $\mathbf{C}$ and $T$ be as in the definition of the [time difference](#def:time-difference). Let $A$ be an object with a pairing $A \otimes A \to \emptystrand$, written $a \otimes b \mapsto \int ab$. For morphisms $a \colon X \to A$ and $b \colon Y \to A$ the symbol $\int ab$ is the pairing composed with $a \otimes b$.

1. ***(Total differences.)*** For every morphism $I \colon A \to \emptystrand$, $I \circ d_T = 0$. Written as an integral, $\int d_T a = 0$.

2. ***(By parts for time.)*** If $\int (Ta)\, b = \int a\, (Tb)$, then

$$
  \int (d_T a)\, b \;=\; \int a\, (d_T b) .
$$

3. ***(By parts for a step that preserves the pairing.)*** Let $\varphi \colon A \to A$ satisfy $\int \varphi(a)\, \varphi(b) = \int ab$, and put $d_\varphi = \varphi - \mathrm{id}_A$. Then

$$
  \int (d_\varphi a)\, \varphi(b) \;=\; - \int a\, (d_\varphi b) .
$$

4. ***(When time is visible.)*** Suppose that the pairing is nondegenerate, so that $f = g \colon A \to A$ whenever $\int f(a)\, b = \int g(a)\, b$. Suppose also that $\int$ does not change when the first factor makes one turn and is then braided past the second. Then $d_T = 0$ on $A$ if and only if the pairing is symmetric for the braiding, that is, does not change when its factors are only braided past each other.

The sign records which property of the step is used. In the familiar rule $\int f'g = -\int fg'$ the minus sign belongs to a first-order operator, and it appears here for a step that preserves the pairing, such as a [Reeb step](#def:categorical-reeb-derivation) $\varphi_u$ with the pairing $\varTheta(ab)$. Under the hypothesis of item 2 time moves across the pairing with a plus sign, as the Laplacian does in $\int (\Delta f)\, g = \int f\, (\Delta g)$.
