Let $\mathbf{C}$ be a preadditive monoidal category in which whiskering is additive, and let $A$ be an object with a unit $\eta \colon \emptystrand \to A$ and a counit $\varepsilon \colon A \to \emptystrand$. Suppose each object $X$ under consideration carries a frame coaction $\delta_X \colon X \to A \otimes X$ satisfying the counit axiom $(\varepsilon \otimes 1_X) \circ \delta_X = \lambda_X^{-1}$, the identification of $X$ with $\emptystrand \otimes X$. Let $\varpi \colon A \to L$ be a morphism that kills the unit, $\varpi \circ \eta = 0$. The model case is a bialgebra, so that $\varepsilon \circ \eta = 1$, with $L = \Lambda^1 = A^+/I$ a first-order calculus and $\varpi$ the map $a \mapsto [a - \eta\varepsilon(a)]$ onto it; it kills $\eta$ because $\varepsilon \circ \eta = 1$. The *jet* of the coaction is
$$
  \nabla_X = (\varpi \otimes 1_X) \circ \delta_X \colon X \to L \otimes X .
$$
For morphisms $f \colon X \to Y$ and $g \colon Y \to Z$, with the [coaction defect](#lem:coaction-defect-composition) $\mathrm{Def}(f) = (1_A \otimes f) \circ \delta_X - \delta_Y \circ f$:

1. **Only the first-order part enters.** $\nabla_X = (\varpi \otimes 1_X) \circ (\delta_X - (\eta \otimes 1_X) \circ \lambda_X^{-1})$: the zeroth-order part $\eta \otimes 1_X$ of the coaction does not contribute.
2. **The defect is first order.** $(\varepsilon \otimes 1_Y) \circ \mathrm{Def}(f) = 0$: the counit kills the coaction defect of every morphism. When $\varepsilon \circ \eta = 1$ and kernels exist, this says that the defect lies in $A^+ \otimes Y$, with $A^+ = \ker \varepsilon$.
3. **The connection defect is the jet of the coaction defect.**
$$
  (1_L \otimes f) \circ \nabla_X - \nabla_Y \circ f = (\varpi \otimes 1_Y) \circ \mathrm{Def}(f) .
$$
In particular a colinear morphism commutes with the jets.
4. **Composition rule.** The connection defect $\mathrm{Def}_\nabla(f) = (1_L \otimes f) \circ \nabla_X - \nabla_Y \circ f$ satisfies $\mathrm{Def}_\nabla(g \circ f) = (1_L \otimes g) \circ \mathrm{Def}_\nabla(f) + \mathrm{Def}_\nabla(g) \circ f$.

This makes precise the reading in [where the Dirac operator comes from](#rem:dirac-operator-origin): the connection is the first-order jet of the frame coaction, and how a morphism fails to commute with the connection is the jet of how it fails to be colinear. Woronowicz \cite{woronowicz1989} describes left-covariant first-order calculi as quotients $A^+/I$, and Beggs and Majid \cite{beggs-majid2020} the Maurer–Cartan form of the coproduct; the name $\varpi$ for the jet map follows their notation for that form. Items 1, 3 and 4 do not use the counit axiom, and only item 1 uses additivity of whiskering. The proposition does not claim that $\nabla_X$ satisfies a Leibniz rule; that needs the algebra structure of $A$ and of the module $X$.
