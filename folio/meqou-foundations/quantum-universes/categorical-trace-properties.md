Let $\mathbf{C}$ be a [rigid monoidal category](#def:rigid-monoidal-category) with a pivotal structure $a$, and let $\operatorname{tr}$ and $d_X$ be the [categorical trace and dimension](#def:categorical-trace). Then:

1. **Independence of the dual.** If $W$ is any other right dual of $X$, with $\mathrm{coev}'_X \colon \emptystrand \to X \otimes W$ satisfying the snake identities, and $\varphi \colon X^{*} \xrightarrow{\sim} W$ is the unique isomorphism of right duals carrying $\mathrm{coev}_X$ to $\mathrm{coev}'_X$, then closing the loop through $W$ gives the same trace:
$$
  \mathrm{ev}_{X^{*}} \circ (\mathrm{id}_{X^{**}} \otimes \varphi^{-1}) \circ \bigl((a_X \circ f) \otimes \mathrm{id}_{W}\bigr) \circ \mathrm{coev}'_X \;=\; \operatorname{tr}(f).
$$
2. **Cyclicity.** For $f \colon X \to Y$ and $g \colon Y \to X$, $\operatorname{tr}(g \circ f) = \operatorname{tr}(f \circ g)$.
3. **Linearity over the vacuum monoid.** For $s \in \mathrm{End}_{\mathbf{C}}(\emptystrand)$ and $f \colon X \to X$, $\operatorname{tr}(s \cdot f) = s \circ \operatorname{tr}(f)$, where $s \cdot f := f \circ \lambda_X \circ (s \otimes \mathrm{id}_X) \circ \lambda_X^{-1}$ is the left action through the left unitor $\lambda_X \colon \emptystrand \otimes X \to X$. (For the right action the identity can fail, for example for bimodules over $k \times k$.)
4. **The unit.** On $\mathrm{End}_{\mathbf{C}}(\emptystrand)$ the trace is the identity, $\operatorname{tr}(s) = s$; in particular $d_{\emptystrand} = \mathrm{id}_{\emptystrand}$.
5. **Isomorphism invariance.** If $X \cong Y$ then $d_X = d_Y$.
6. **Multiplicativity.** If $\mathbf{C}$ is braided, then $\operatorname{tr}(f \otimes g) = \operatorname{tr}(f) \circ \operatorname{tr}(g)$ for $f \in \mathrm{End}(X)$, $g \in \mathrm{End}(Y)$; in particular $d_{X \otimes Y} = d_X\, d_Y$.

Item 6 needs a hypothesis: in a monoidal category whose vacuum monoid acts differently on the two sides of $X$ (for example bimodules over a product of two fields), $d_X d_Y = 0$ can occur with $d_{X \otimes Y} \neq 0$. A braiding identifies the two actions ([vacuum monoid](#prop:vacuum-monoid), item 4), and that is all the proof uses; no compatibility between braiding and pivotal structure is needed.
