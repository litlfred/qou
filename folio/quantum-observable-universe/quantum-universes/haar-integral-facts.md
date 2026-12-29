Only one half of the invariance of the Haar integral has to be asked for. The other half, and the invariance under the antipode, follow.

Let $A$ be a Hopf object in a :refterm[braided monoidal category]{#braided-monoidal-category} $\mathbf{C}$, with coproduct $\Delta$, unit $\eta$ and antipode $S$. Let $\int \colon A \to \mathbf{1}$ satisfy $(\mathrm{id}_A \otimes \int) \circ \Delta = \eta \circ \int$, with $\int \circ\, \eta$ invertible. Then:

1. $\int \circ\, S = \int$;
2. $(\int \otimes\, \mathrm{id}_A) \circ \Delta = \eta \circ \int$;
3. if $J \colon A \to \mathbf{1}$ also satisfies $(\mathrm{id}_A \otimes J) \circ \Delta = \eta \circ J$, and $J \circ \eta = \int \circ\, \eta$, then $J = \int$.

In particular all three hold for the integral of a [quantum universe](#def:quantum-universe), and that integral is fixed by its value on the unit. The antipode is not assumed invertible.
