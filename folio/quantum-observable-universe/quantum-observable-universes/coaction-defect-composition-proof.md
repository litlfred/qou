**Proof.** Insert and remove the middle term $(1_A \otimes g) \circ \delta_Y \circ f$. Whiskering is functorial, $1_A \otimes (g \circ f) = (1_A \otimes g) \circ (1_A \otimes f)$, so
$$
  \mathrm{Def}(g \circ f) = (1_A \otimes g) \circ (1_A \otimes f) \circ \delta_X - (1_A \otimes g) \circ \delta_Y \circ f + (1_A \otimes g) \circ \delta_Y \circ f - \delta_Z \circ g \circ f .
$$
Composition is bilinear, so the first two terms are $(1_A \otimes g) \circ \mathrm{Def}(f)$ and the last two are $\mathrm{Def}(g) \circ f$. That is item 1; it uses only functoriality of $1_A \otimes -$ and additivity of composition.

For item 2, $1_A \otimes 1_X$ is the identity, so the two terms of $\mathrm{Def}(1_X)$ are both $\delta_X$. The statements about colinear factors are item 1 with one of the two defects equal to $0$, and the last follows from either of them. For item 3, apply item 1 to $(h \circ g) \circ f$ and then to $h \circ g$, and distribute the composition with $f$ over the sum. $\square$
