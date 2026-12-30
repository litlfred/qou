Let $R$ be any commutative ring, $s \in R$ any unit and $q = s^2$. Let $\mathbf{C}$ and $A$ be as in the [theorem on the comodule universe](#thm:comodule-universe): all right comodules of $\mathcal{O}_q(\mathrm{SU}(2))$, and its braided form. Then the strands of $\mathbf{C}$ determine $A$.

1. The frame $\delta_X \colon X \to A \otimes X$ is [universal](#def:universal-frame): every family $B \otimes X \to D \otimes X$ of maps of comodules that is natural in $X$ comes from exactly one map of comodules $B \otimes A \to D$.
2. The coproduct, the counit and the product of $A$ are the ones that the frame determines: $(\mathrm{id}_A \otimes \delta_X) \circ \delta_X = (\Delta \otimes \mathrm{id}_X) \circ \delta_X$, $(\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X$ and $\delta_{X \otimes Y} = (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y)$.
3. Time can be moved across every pairing: $e(Tx \otimes y) = e(x \otimes Ty)$ for all comodules $X$, $Y$ and all maps of comodules $e \colon X \otimes Y \to R$.
4. For every map of comodules $f \colon A \to R$, exchanging the two factors of $f(ab)$ costs one turn of time: $f \circ \mu \circ \beta_{A,A} \circ (T_A \otimes \mathrm{id}_A) = f \circ \mu$.

So the category of comodules alone, with its braiding, fixes $A$ up to exactly one isomorphism, and with it the operations and the time of $A$: [the strands determine the aether](#prop:strands-determine-aether). So $(\mathbf{C}, A)$ is a [quantum universe](#def:quantum-universe), over every commutative ring and for every unit $s$. A two-sided invariant functional on $\mathcal{O}_q(\mathrm{SU}(2))$, if there is one, is an invariant integral on its aether.

The rules for time of [the Haar pairing](#prop:haar-pairing-time) are item 3 for the pairing $e = h \circ \mu$ and item 4 for $f = h$. They hold here without an integral, for every map of comodules $A \to R$.
