Let $R$ be any commutative ring, $s \in R$ any unit and $q = s^2$. Let $\mathbf{C}$ and $A$ be as in the [theorem on the comodule universe](#thm:comodule-universe): all right comodules of $\mathcal{O}_q(\mathrm{SU}(2))$, and its braided form. Then the strands of $\mathbf{C}$ determine $A$.

1. The frame $\delta_X \colon X \to A \otimes X$ is [universal](#def:universal-frame): every family $B \otimes X \to D \otimes X$ of maps of comodules that is natural in $X$ comes from exactly one map of comodules $B \otimes A \to D$.
2. The product of $A$ is the one that the frame determines: $\delta_{X \otimes Y} = (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y)$.
3. Time can be moved across every pairing: $e(Tx \otimes y) = e(x \otimes Ty)$ for all comodules $X$, $Y$ and all maps of comodules $e \colon X \otimes Y \to R$.
4. For every map of comodules $f \colon A \to R$, exchanging the two factors of $f(ab)$ costs one turn of time: $f \circ \mu \circ \beta_{A,A} \circ (T_A \otimes \mathrm{id}_A) = f \circ \mu$.

So the category of comodules alone, with its braiding, fixes $A$, its operations and its time by [the strands determine the aether](#prop:strands-determine-aether). If a two-sided invariant functional $h$ on $\mathcal{O}_q(\mathrm{SU}(2))$ with $h(1) = 1$ exists, it completes $(\mathbf{C}, A)$ to a [quantum universe](#def:quantum-universe).

The time rules for [the Haar pairing](#prop:haar-pairing-time) are the case $f = h$ of items 3 and 4. They hold here without an integral, and for every other functional on $A$ as well.
