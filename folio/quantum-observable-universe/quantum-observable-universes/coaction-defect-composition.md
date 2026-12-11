Let $\mathbf{C}$ be a preadditive monoidal category and $A$ an object of $\mathbf{C}$. Suppose each object $X$ under consideration carries a morphism $\delta_X \colon X \to A \otimes X$, for instance the frame coaction of a [quantum universe](#def:quantum-universe). The *coaction defect* of a morphism $f \colon X \to Y$ is
$$
  \mathrm{Def}(f) = (1_A \otimes f) \circ \delta_X - \delta_Y \circ f \colon X \to A \otimes Y ,
$$
so that $f$ is colinear exactly when $\mathrm{Def}(f) = 0$. For $f \colon X \to Y$ and $g \colon Y \to Z$:

1. **Composition rule.** $\mathrm{Def}(g \circ f) = (1_A \otimes g) \circ \mathrm{Def}(f) + \mathrm{Def}(g) \circ f$.
2. **Identities and colinear factors.** $\mathrm{Def}(1_X) = 0$. If $f$ is colinear then $\mathrm{Def}(g \circ f) = \mathrm{Def}(g) \circ f$; if $g$ is colinear then $\mathrm{Def}(g \circ f) = (1_A \otimes g) \circ \mathrm{Def}(f)$; if both are, so is $g \circ f$.
3. **Telescoping.** For a third morphism $h \colon Z \to W$,
$$
  \mathrm{Def}(h \circ g \circ f) = (1_A \otimes (h \circ g)) \circ \mathrm{Def}(f) + (1_A \otimes h) \circ \mathrm{Def}(g) \circ f + \mathrm{Def}(h) \circ g \circ f ,
$$
and in a longer chain each factor contributes its own defect, with the factors after it whiskered by $1_A$ and the factors before it unchanged.

Item 1 is the Leibniz rule of the map $f \mapsto \mathrm{Def}(f)$: the defect behaves like a derivation on morphisms, with the comodule structure in the role of the commutator. No axiom of the coactions is used, neither counit nor coassociativity, and no braiding. This is the bookkeeping behind the varying parameter in [where the Dirac operator comes from](#rem:dirac-operator-origin): an operator built by composing colinear maps with one non-colinear multiplication has as its defect the defect of that one factor, carried through the rest of the composite.
