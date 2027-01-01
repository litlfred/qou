Let $(\mathbf{C}, A)$ be a [quantum universe with a chosen frame](#def:quantum-universe) $\delta$, with coproduct $\Delta$ and counit $\varepsilon$ on $A$. The **:defterm[coframe]{#coframe}** of an object $X$ is the pair $(X, \delta_X)$: the object together with the component $\delta_X \colon X \to A \otimes X$ of the frame at $X$. It is a comodule of $A$, that is,
$$
  (\mathrm{id}_A \otimes \delta_X) \circ \delta_X = (\Delta \otimes \mathrm{id}_X) \circ \delta_X,
  \qquad
  (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X ,
$$
up to the associator and the unitor of $\mathbf{C}$. The first law is *coassociativity*. Every morphism $f \colon X \to Y$ is a map of coframes, $\delta_Y \circ f = (\mathrm{id}_A \otimes f) \circ \delta_X$, because the frame is natural. The [frame](#def:universal-frame) is the family $(A, \delta)$; a coframe is what it gives at one object.

The coframe of gravity, the one-forms $e^a$ of the [frame connection](#meqou-annexes:def:frame-connection) in named choice N28 ([named choices](#sec:introduction-named-choices)), is a different object, and it is not identified with this one here.
