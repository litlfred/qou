The point is that a closure is itself a morphism of $\mathbf{C}$. The frame coaction must commute with it, which moves the coaction from $X$ onto the unit object, where the second hypothesis fixes it.

Naturality of $\delta$ at the morphism $f \colon X \to \emptystrand$ is the square
$$(\mathrm{id}_A \otimes f) \circ \delta_X = \delta_{\emptystrand} \circ f.$$
Substituting the unit coaction gives $(\eta_A \otimes \mathrm{id}_{\emptystrand}) \circ \lambda_{\emptystrand}^{-1} \circ f$. Naturality of the left unitor turns $\lambda_{\emptystrand}^{-1} \circ f$ into $(\mathrm{id}_{\emptystrand} \otimes f) \circ \lambda_X^{-1}$, and the interchange law combines $\eta_A \otimes \mathrm{id}_{\emptystrand}$ with $\mathrm{id}_{\emptystrand} \otimes f$ into $\eta_A \otimes f$. Nothing about the Hopf structure of $A$, its Haar integral or a ground ring is used: only the two hypotheses and monoidal coherence enter, so the argument holds in any monoidal category. $\blacksquare$
