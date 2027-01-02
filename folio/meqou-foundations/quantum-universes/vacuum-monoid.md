Let $(\mathbf{C}, \otimes, \emptystrand)$ be a [monoidal category](#def:rigid-monoidal-category), and write $\mathrm{End}_{\mathbf{C}}(\emptystrand)$ for its :refterm[vacuum monoid]{#meqou-annexes:vacuum-monoid} of closed diagrams $s \colon \emptystrand \to \emptystrand$ under composition. For $s \in \mathrm{End}_{\mathbf{C}}(\emptystrand)$ and $f \colon X \to Y$ put

$$
  s \cdot f \;=\; f \circ \lambda_X \circ (s \otimes \mathrm{id}_X) \circ \lambda_X^{-1}.
$$

Then:

1. $\mathrm{End}_{\mathbf{C}}(\emptystrand)$ is commutative, $s \circ t = t \circ s$, and composition of closed diagrams is their tensor product: $s \circ t = \lambda_{\emptystrand} \circ (s \otimes t) \circ \lambda_{\emptystrand}^{-1}$.
2. The rule $(s, f) \mapsto s \cdot f$ is an action of $\mathrm{End}_{\mathbf{C}}(\emptystrand)$ on every hom-set: $\mathrm{id}_{\emptystrand} \cdot f = f$ and $s \cdot (t \cdot f) = (s \circ t) \cdot f$.
3. Composition is balanced for this action: $g \circ (s \cdot f) = s \cdot (g \circ f) = (s \cdot g) \circ f$ whenever the composites are defined.
4. If $\mathbf{C}$ is braided, acting on the left of a strand agrees with acting on its right: $\rho_X \circ (\mathrm{id}_X \otimes s) \circ \rho_X^{-1} = \lambda_X \circ (s \otimes \mathrm{id}_X) \circ \lambda_X^{-1}$.

Without a braiding the left and right actions on a strand can differ, so item 4 is stated only for braided $\mathbf{C}$.
