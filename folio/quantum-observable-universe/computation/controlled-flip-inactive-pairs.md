Strands have types $0$ and $1$, and the crossings act on them as in item 4 of [the proposition on the flip amplitude](#prop:flip-amplitude-and-part), with $q \neq 0$ and $\hbar_\times = q - q^{-1}$. Take two control strands, one target strand, and $m \geq 0$ extra strands to their right. The extra strands may exchange types with the first three, so only the total number of strands of type $1$ is conserved.

An *inactive pair* is the two-strand state $|01\rangle - q\,|10\rangle$. A crossing multiplies it by $-q^{-1}$, and at $q = 1$ it is the antisymmetric state of the two strands.

Let $X$ be a sum of products of crossings of neighbouring strands, with any coefficients. This includes the inverse crossings, since $\sigma_i^{-1} = \sigma_i - \hbar_\times$. Call $X$ a *controlled flip* for a state $a$ of the extra strands if, for a target of type $0$ and each choice of types on the controls,

- the controls are returned unchanged,
- the target ends with type $1$ exactly when both controls have type $1$, and
- the final state for two controls of type $1$ is not zero.

The extra strands may end in any state, and that state may depend on the controls.

**Statement.** If the extra strands start as inactive pairs and strands of type $0$, side by side in any order, then no such $X$ is a controlled flip. This holds for every $q \neq 0$, including $q = 1$, and for every number of extra strands.
