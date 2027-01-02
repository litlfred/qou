Let $\mathbf{C}$ be an additive ribbon category with biadditive tensor product, and let $D_\beta$ be the [braiding Dirac operator](#prop:braiding-dirac-twist-defect) on $(X \otimes Y) \oplus (Y \otimes X)$.

1. **One factor changes the order.** The block of $D_\beta$ from $X \otimes Y$ to $X \otimes Y$ is zero, and its block from $X \otimes Y$ to $Y \otimes X$ is $\beta_{X,Y}$.
2. **Equal strands.** If $Y = X$, the second block begins and ends on $X \otimes X$. For all processes $P, Q \colon X \to X$, using this block in place of $D_\beta^2$ in the [pairing](#def:categorical-pairing) gives
   $$
     \mathrm{cap}_X \circ (P \otimes Q) \circ \beta_{X,X} \circ \mathrm{cup}_X \;=\; P \circ \theta_X \circ Q .
   $$
