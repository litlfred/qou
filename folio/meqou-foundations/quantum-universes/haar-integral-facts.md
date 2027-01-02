For an integral whose value on the unit is invertible, only one half of the invariance has to be checked. The other half, and the invariance under the antipode, follow.

Let $A$ be a :refterm[Hopf object]{#meqou-annexes:hopf-algebra} in a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} $\mathbf{C}$, with coproduct $\Delta$, unit $\eta$ and antipode $S$. Let $\int \colon A \to \emptystrand$ satisfy $(\mathrm{id}_A \otimes \int) \circ \Delta = \eta \circ \int$, with $\int \circ\, \eta$ invertible. Then:

1. $\int \circ\, S = \int$;
2. $(\int \otimes\, \mathrm{id}_A) \circ \Delta = \eta \circ \int$;
3. if $J \colon A \to \emptystrand$ also satisfies $(\mathrm{id}_A \otimes J) \circ \Delta = \eta \circ J$, and $J \circ \eta = \int \circ\, \eta$, then $J = \int$.

Thus such an $\int$ is an :refterm[invariant integral]{#invariant-integral} ([definition](#def:quantum-universe)), uniquely determined by its value on the unit. The antipode is not assumed invertible.
